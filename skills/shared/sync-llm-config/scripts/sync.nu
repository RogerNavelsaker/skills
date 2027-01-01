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
            if ($item.content | str contains $marker) {
                error make {msg: $"($item.path) contains managed marker ($marker); refusing to write"}
            }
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

def main [
    --repo: string = 'RogerNavelsaker/skills'
    --branch: string = 'main'
    --source: string = ''
    --dry-run
    --link-agents
] {
    let rules = (load-files $repo $branch $source 'rules' | where {|item| $item.path ends-with '.md'})
    let prompts = (load-files $repo $branch $source 'prompts' | where {|item| ($item.path | path basename) != 'README.md'})
    let home = ('~' | path expand)
    let llm = [$home '.llm'] | path join
    let agents = [$llm 'AGENTS.md'] | path join
    let targets = [([$llm 'rules'] | path join) ([$llm 'prompts'] | path join)]
    let old_agents = if ($agents | path exists) { open --raw $agents } else { '' }
    let new_agents = upsert-managed $old_agents $rules
    let backup_root = [$llm 'backups' (date now | format date '%Y%m%d-%H%M%S')] | path join
    let existing = ([$agents] | append (glob ([$llm 'rules' '*'] | path join)) | append (glob ([$llm 'prompts' '*'] | path join)) | where {|path| ($path | path exists) and ((ls $path | length) > 0)})
    let backup_marker = [$llm 'backups' '.sync-llm-config-backed-up'] | path join
    if ($existing | is-not-empty) and not ($backup_marker | path exists) {
        print $'Would back up existing configuration to ($backup_root)'
        if not $dry_run {
            mkdir $backup_root
            for path in $existing { cp -r $path $backup_root }
            mkdir ([$llm 'backups'] | path join)
            touch $backup_marker
        }
    }
    for directory in $targets { if not $dry_run { mkdir $directory } }
    for item in ($rules | append $prompts) {
        let destination = [$llm $item.path] | path join
        print $'Sync ($item.path) -> ($destination)'
        if not $dry_run { mkdir ($destination | path dirname); $item.content | save --force $destination }
    }
    print $'Update ($agents) managed rule includes'
    if not $dry_run { mkdir $llm; $new_agents | save --force $agents }
    if $link_agents {
        for entry in [[ '.claude' 'CLAUDE.md'] [ '.codex' 'AGENTS.md'] [ '.gemini' 'GEMINI.md']] {
            let destination = [$home $entry.0 $entry.1] | path join
            print $'Link ($destination) -> ($agents)'
            if not $dry_run { mkdir ($destination | path dirname); if ($destination | path exists) { rm $destination }; ln -s $agents $destination }
        }
    }
}
