#!/usr/bin/env nu

const begin_marker = '<!-- BEGIN MANAGED: RogerNavelsaker/skills -->'
const end_marker = '<!-- END MANAGED: RogerNavelsaker/skills -->'

def fetch-list [repo: string, branch: string, directory: string] {
    let endpoint = $'https://api.github.com/repos/($repo)/contents/($directory)?ref=($branch)'
    let result = (try { ^gh api $'repos/($repo)/contents/($directory)?ref=($branch)' | from json } catch { null })
    if $result != null {
        return ($result | where type == 'file' | each {|item| {path: $item.path, url: $item.download_url}})
    }
    let listing = (http get --raw $endpoint | from json)
    $listing | where type == 'file' | each {|item| {path: $item.path, url: $item.download_url}}
}

def load-files [repo: string, branch: string, source: string, directory: string] {
    if $source != '' {
        let root = [$source $directory] | path join
        return (glob ($root | path join '*') | where {|path| ($path | path type) == 'file'} | each {|path|
            {path: $'($directory)/($path | path basename)', content: (open --raw $path)}
        })
    }
    fetch-list $repo $branch $directory | each {|item|
        let url = if (which gh | is-empty) { $'https://raw.githubusercontent.com/($repo)/($branch)/($item.path)' } else { $item.url }
        {path: $item.path, content: (http get --raw $url)}
    }
}

def upsert-managed [existing: string, rule_files: list] {
    let sorted = ($rule_files | sort-by path)
    for item in $sorted {
        for marker in [$begin_marker $end_marker] {
            if ($item.content | str contains $marker) { error make {msg: $"($item.path) contains managed marker ($marker); refusing to write"} }
        }
    }
    let body = ($sorted | each {|item| $item.content | str trim --right --char "\n"} | str join "\n\n")
    let block = $"($begin_marker)\n($body)\n($end_marker)"
    if ($existing | str contains $begin_marker) and ($existing | str contains $end_marker) {
        let before = ($existing | split row $begin_marker | get 0)
        let after = ($existing | split row $end_marker | skip 1 | str join $end_marker)
        $'($before)($block)($after)'
    } else {
        let prefix = if ($existing | is-empty) { '' } else if ($existing | str ends-with "\n") { "\n" } else { "\n\n" }
        $"($existing)($prefix)($block)\n"
    }
}

def cache-file [] { '~/.cache/sync-llm-config/rules.json' | path expand }

def fetch-rules-quick [repo: string, branch: string] {
    try {
        let listing = (http get --max-time 5sec $'https://api.github.com/repos/($repo)/contents/rules?ref=($branch)')
        $listing | where {|item| $item.type == 'file' and ($item.path ends-with '.md')} | each {|item| {path: $item.path, content: (http get --raw --max-time 5sec $item.download_url)} }
    } catch { null }
}

def read-cache [repo: string, branch: string, max_age: duration] {
    let file = (cache-file)
    if not ($file | path exists) { return null }
    let cached = (try { open $file } catch { return null })
    let fresh = ((date now | into int) - $cached.fetched_ns) < ($max_age | into int)
    if $cached.repo == $repo and $cached.branch == $branch and $fresh { $cached.files } else { null }
}

def write-cache [repo: string, branch: string, files: list] {
    let file = (cache-file)
    mkdir ($file | path dirname)
    {repo: $repo, branch: $branch, fetched_ns: (date now | into int), files: $files} | to json | save --force $file
}

def check-drift [repo: string, branch: string, source: string, max_age] {
    let rules = if $source != '' { load-files $repo $branch $source 'rules' | where {|item| $item.path ends-with '.md'} } else {
        let cached = if $max_age != null { read-cache $repo $branch $max_age } else { null }
        if $cached != null { $cached } else {
            let fetched = (fetch-rules-quick $repo $branch)
            if $fetched == null { return }
            write-cache $repo $branch $fetched
            $fetched
        }
    }
    let root = ('~/.agents' | path expand)
    let agents = [$root 'AGENTS.md'] | path join
    let old_agents = if ($agents | path exists) { open --raw $agents } else { '' }
    let new_agents = upsert-managed $old_agents $rules
    let rules_stale = ($rules | any {|item| let dest = [$root $item.path] | path join; (not ($dest | path exists)) or ((open --raw $dest) != $item.content) })
    if ($old_agents != $new_agents) or $rules_stale {
        print -e 'sync-llm-config: ~/.agents is out of date; run nu ~/.agents/skills/sync-llm-config/scripts/sync.nu'
        exit 1
    }
}

def target-state [path: string, expected: string, legacy: string, allow_legacy: bool] {
    let listing = (try { ls --long --all ($path | path dirname) | where name == $path } catch { null })
    if $listing == null or ($listing | is-empty) { return 'missing' }
    let kind = $listing | get 0.type
    if $kind == 'symlink' {
        let target = (try { $listing | get 0.target } catch { '' })
        let target_path = if ($target | str starts-with '/') { $target } else { [($path | path dirname) $target] | path join }
        let resolved = (try { $target_path | path expand --strict } catch { '' })
        let canonical = (try { $expected | path expand --strict } catch { $expected | path expand --no-symlink })
        let old = if $allow_legacy { try { $legacy | path expand --strict } catch { $legacy | path expand --no-symlink } } else { '' }
        if $resolved == $canonical { 'owned' } else if $allow_legacy and $resolved == $old { 'legacy' } else { 'collision' }
    } else if $kind == 'file' and (open --raw $path) == $expected { 'owned' } else { 'collision' }
}

def tree-entries [directory: string] {
    let entries = (try { ls --all --long $directory } catch { [] })
    let nested = ($entries | where type == 'dir' | each {|item| tree-entries $item.name } | flatten)
    ($entries | get name) | append $nested
}

def migration-entries [legacy: string] {
    let roots = [([$legacy 'AGENTS.md'] | path join) ([$legacy 'rules'] | path join) ([$legacy 'prompts'] | path join) ([$legacy 'personas'] | path join)]
    $roots | where {|path| $path | path exists} | each {|path|
        if ($path | path type) == 'dir' { [$path] | append (tree-entries $path) } else { [$path] }
    } | flatten
}

def preserved-managed-conflict [relative: string] {
    ($relative starts-with 'rules/') or ($relative starts-with 'prompts/')
}

def entry-exists [path: string] {
    let entries = (try { ls --all --long ($path | path dirname) | where name == $path } catch { [] })
    ($entries | is-not-empty)
}

def main [
    --repo: string = 'RogerNavelsaker/skills'
    --branch: string = 'main'
    --source: string = ''
    --dry-run
    --link-agents
    --repoint-agents
    --check
    --max-age: duration
] {
    if $max_age != null and not $check { error make {msg: '--max-age requires --check'} }
    let home = ('~' | path expand)
    let root = [$home '.agents'] | path join
    let agents = [$root 'AGENTS.md'] | path join
    if $check { check-drift $repo $branch $source $max_age; return }

    let rules = (load-files $repo $branch $source 'rules' | where {|item| $item.path ends-with '.md'})
    let prompts = (load-files $repo $branch $source 'prompts' | where {|item| ($item.path | path basename) != 'README.md'})
    let legacy = [$home '.llm'] | path join
    let legacy_entries = if $repoint_agents and ($legacy | path exists) { migration-entries $legacy } else { [] }
    let migrate_entries = if $repoint_agents and ($legacy | path exists) { $legacy_entries } else { [] }
    let migration_marker = [$legacy 'backups' '.sync-llm-config-migration-complete'] | path join
    let create_backup = $repoint_agents and not ($migration_marker | path exists)
    if $repoint_agents and not ($legacy | path exists) { error make {msg: '--repoint-agents requires an existing ~/.llm to preserve'} }
    let old_agents = if ($agents | path exists) { open --raw $agents } else if $repoint_agents and ([$legacy 'AGENTS.md'] | path join | path exists) { open --raw ([$legacy 'AGENTS.md'] | path join) } else { '' }
    let new_agents = upsert-managed $old_agents $rules
    if $repoint_agents and ($root | path exists) {
        for path in $migrate_entries {
            let rel = ($path | str replace $'($legacy)/' '')
            let dest = [$root $rel] | path join
            if (entry-exists $dest) {
                let source_type = ($path | path type)
                let dest_type = ($dest | path type)
                if $source_type == 'dir' and $dest_type == 'dir' { continue }
                if (preserved-managed-conflict $rel) { continue }
                if $rel == 'AGENTS.md' and $source_type == 'file' and $dest_type == 'file' and ((open --raw $dest | str contains $begin_marker)) and ((open --raw $dest | str contains (open --raw $path | str trim))) { continue }
                if $source_type != 'file' or $dest_type != 'file' or ((open --raw $dest) != (open --raw $path)) { error make {msg: $"migration conflict at ($dest); resolve manually before retry"} }
            }
        }
    }

    let links = [([$home '.claude' 'CLAUDE.md'] | path join) ([$home '.codex' 'AGENTS.md'] | path join) ([$home '.gemini' 'GEMINI.md'] | path join) ([$home '.pi' 'agent' 'AGENTS.md'] | path join)]
    let legacy_agents = [$legacy 'AGENTS.md'] | path join
    let link_plan = if $link_agents { $links | each {|dest| {path: $dest, state: (target-state $dest $agents $legacy_agents $repoint_agents)} } } else { [] }
    let collisions = ($link_plan | where state == 'collision')
    if ($collisions | is-not-empty) { error make {msg: $"agent target collision; leaving existing content unchanged: ($collisions.path | str join ', ')"} }

    print $'Sync rules and prompts -> ($root)'
    if $repoint_agents { print $'Preserve legacy files and repoint compatible targets from ($legacy) -> ($root)' }
    for path in $migrate_entries { print $'Migrate allowed legacy entry ($path) -> ([$root ($path | str replace $'($legacy)/' '')] | path join)' }
    for item in ($rules | append $prompts) { print $'Sync ($item.path) -> ([$root $item.path] | path join)' }
    print $'Update ($agents) managed rule block'
    for item in $link_plan { print $'Link ($item.path) -> ($agents) [($item.state)]' }
    if $dry_run { return }

    if $repoint_agents {
        if $create_backup {
            let backup = [$legacy 'backups' $'migration-($"(date now | format date '%Y%m%d-%H%M%S')")'] | path join
            mkdir $backup
            for path in $migrate_entries {
                let rel = ($path | str replace $'($legacy)/' '')
                let backup_dest = [$backup $rel] | path join
                mkdir ($backup_dest | path dirname)
                if ($path | path type) == 'dir' { mkdir $backup_dest } else { cp --no-dereference $path $backup_dest }
            }
        }
        for path in $migrate_entries {
            let rel = ($path | str replace $'($legacy)/' '')
            let dest = [$root $rel] | path join
            if not (entry-exists $dest) {
                if ($path | path type) == 'dir' { mkdir $dest } else { mkdir ($dest | path dirname); cp --no-dereference $path $dest }
            }
        }
    }
    mkdir $root
    for item in ($rules | append $prompts) { let dest = [$root $item.path] | path join; mkdir ($dest | path dirname); $item.content | save --force $dest }
    $new_agents | save --force $agents
    for item in $link_plan {
        if $item.state == 'missing' or $item.state == 'legacy' {
            mkdir ($item.path | path dirname)
            if $item.state == 'legacy' { rm $item.path }
            ln -s $agents $item.path
        }
    }
    if $repoint_agents and $create_backup { mkdir ([$legacy 'backups'] | path join); touch $migration_marker }
}
