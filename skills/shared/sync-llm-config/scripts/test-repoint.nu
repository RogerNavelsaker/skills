#!/usr/bin/env nu

def fail [message: string] { error make {msg: $message} }

def run-sync [home: string, script: string, source: string, args: list] {
    let xdg = [$home 'xdg'] | path join
    mkdir $xdg
    with-env {HOME: $home, XDG_CONFIG_HOME: $xdg, XDG_CACHE_HOME: ([$xdg 'cache'] | path join), XDG_DATA_HOME: ([$xdg 'data'] | path join)} {
        ^nu --no-config-file $script --source $source ...$args | complete
    }
}

def setup-home [home: string, foreign: bool] {
    let legacy = [$home '.llm'] | path join
    mkdir ([$legacy 'rules'] | path join)
    mkdir ([$home '.claude'] | path join)
    mkdir ([$home '.codex'] | path join)
    mkdir ([$home '.gemini'] | path join)
    mkdir ([$home '.pi' 'agent'] | path join)
    'legacy unmanaged block' | save ([$legacy 'AGENTS.md'] | path join)
    'legacy local rule' | save ([$legacy 'rules' 'local.md'] | path join)
    for pair in [[($home | path join '.claude/CLAUDE.md') ([$legacy 'AGENTS.md'] | path join)] [($home | path join '.codex/AGENTS.md') ([$legacy 'AGENTS.md'] | path join)] [($home | path join '.gemini/GEMINI.md') ([$legacy 'AGENTS.md'] | path join)] [($home | path join '.pi/agent/AGENTS.md') ([$legacy 'AGENTS.md'] | path join)]] {
        if $foreign and $pair.0 ends-with 'GEMINI.md' { ln -s ([$home 'missing-foreign-target'] | path join) $pair.0 } else { ln -s $pair.1 $pair.0 }
    }
}

let repo = (pwd)
let script = [$repo 'skills/shared/sync-llm-config/scripts/sync.nu'] | path join
let source = $repo
mkdir ([$repo '.cache'] | path join)
let scratch = (^mktemp -d ($'($repo)/.cache/sync-repoint.XXXXXX') | str trim)
let home = [$scratch 'home'] | path join
let legacy_agents = [$home '.llm' 'AGENTS.md'] | path join
setup-home $home false

let dry = (run-sync $home $script $source [--repoint-agents --link-agents --dry-run])
if $dry.exit_code != 0 { fail $'legacy link dry-run failed: ($dry.stderr)' }
if ([$home '.agents' 'AGENTS.md'] | path join | path exists) { fail 'dry-run wrote canonical AGENTS.md' }
if ([$home '.llm' 'backups'] | path join | path exists) { fail 'dry-run wrote a legacy backup' }
for path in [([$home '.claude' 'CLAUDE.md'] | path join) ([$home '.codex' 'AGENTS.md'] | path join) ([$home '.gemini' 'GEMINI.md'] | path join) ([$home '.pi' 'agent' 'AGENTS.md'] | path join)] {
    if (ls --long $path | get 0.target) != $legacy_agents { fail 'dry-run changed a legacy harness link' }
}

let ordinary = (run-sync $home $script $source [--link-agents])
if $ordinary.exit_code == 0 { fail 'ordinary --link-agents accepted a legacy target without --repoint-agents' }
if ([$home '.agents' 'AGENTS.md'] | path join | path exists) { fail 'ordinary link collision wrote canonical AGENTS.md' }

let mixed_home = [$scratch 'mixed'] | path join
setup-home $mixed_home true
let mixed = (run-sync $mixed_home $script $source [--repoint-agents --link-agents])
if $mixed.exit_code == 0 { fail 'mixed legacy/foreign targets passed preflight' }
if ([$mixed_home '.llm' 'backups'] | path join | path exists) { fail 'failed preflight created a backup' }
if ([$mixed_home '.agents' 'AGENTS.md'] | path join | path exists) { fail 'failed preflight wrote canonical AGENTS.md' }

let foreign_home = [$scratch 'foreign'] | path join
setup-home $foreign_home false
let foreign_target = [$foreign_home 'foreign-target'] | path join
'foreign data' | save $foreign_target
let foreign_link = [$foreign_home '.gemini' 'GEMINI.md'] | path join
rm $foreign_link
ln -s $foreign_target $foreign_link
let foreign_result = (run-sync $foreign_home $script $source [--repoint-agents --link-agents])
if $foreign_result.exit_code == 0 { fail 'foreign non-dangling symlink passed preflight' }
if ([$foreign_home '.llm' 'backups'] | path join | path exists) { fail 'foreign symlink preflight created a backup' }

let custom_home = [$scratch 'custom'] | path join
setup-home $custom_home false
let custom_link = [$custom_home '.claude' 'CLAUDE.md'] | path join
rm $custom_link
'custom harness instructions' | save $custom_link
let custom_result = (run-sync $custom_home $script $source [--repoint-agents --link-agents])
if $custom_result.exit_code == 0 { fail 'customized harness file passed preflight' }
if (open --raw $custom_link) != 'custom harness instructions' { fail 'customized harness file changed' }
if ([$custom_home '.llm' 'backups'] | path join | path exists) { fail 'custom-file preflight created a backup' }

let result = (run-sync $home $script $source [--repoint-agents --link-agents])
if $result.exit_code != 0 { fail $'legacy link migration failed: ($result.stderr)' }
let canonical = ([$home '.agents' 'AGENTS.md'] | path join)
for path in [([$home '.claude' 'CLAUDE.md'] | path join) ([$home '.codex' 'AGENTS.md'] | path join) ([$home '.gemini' 'GEMINI.md'] | path join) ([$home '.pi' 'agent' 'AGENTS.md'] | path join)] {
    let link = (ls --long $path | get 0.target)
    if $link != $canonical { fail $'link did not move to canonical AGENTS.md: ($path)' }
}
if not ((open --raw $canonical) | str contains 'legacy unmanaged block') { fail 'legacy unmanaged block was lost' }
if (open --raw $legacy_agents) != 'legacy unmanaged block' { fail 'legacy AGENTS.md changed' }
if (open --raw ([$home '.llm' 'rules' 'local.md'] | path join)) != 'legacy local rule' { fail 'legacy rules changed' }
let backup = (glob ([$home '.llm' 'backups' 'migration-*' 'AGENTS.md'] | path join) | get 0)
if (open --raw $backup) != 'legacy unmanaged block' { fail 'legacy target backup is missing or different' }

let claude_link = ([$home '.claude' 'CLAUDE.md'] | path join)
rm $claude_link
ln -s $legacy_agents $claude_link
if (open --raw $claude_link) != 'legacy unmanaged block' { fail 'rollback to legacy AGENTS.md failed' }

let again = (run-sync $home $script $source [--repoint-agents --link-agents])
if $again.exit_code != 0 { fail $'idempotent rerun failed: ($again.stderr)' }
if ((glob ([$home '.llm' 'backups' 'migration-*'] | path join) | length) != 1) { fail 'rerun created a duplicate migration backup' }

print 'legacy link repoint regression checks passed'
rm -r $scratch
