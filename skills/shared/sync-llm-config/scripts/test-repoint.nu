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
    let agents = [$home '.agents'] | path join
    mkdir ([$legacy 'rules'] | path join)
    mkdir ([$legacy 'prompts'] | path join)
    mkdir ([$legacy 'personas'] | path join)
    mkdir ([$legacy 'backups' 'preexisting'] | path join)
    mkdir ([$legacy 'debloat-2026-12-01'] | path join)
    mkdir ([$legacy 'skills.bak.20261230-234823'] | path join)
    mkdir ([$legacy 'skills-disabled'] | path join)
    mkdir ([$agents 'skills' 'local-skill'] | path join)
    mkdir ([$agents 'rules'] | path join)
    mkdir ([$agents 'prompts'] | path join)
    mkdir ([$home '.claude'] | path join)
    mkdir ([$home '.codex'] | path join)
    mkdir ([$home '.gemini'] | path join)
    mkdir ([$home '.pi' 'agent'] | path join)
    'legacy unmanaged block' | save ([$legacy 'AGENTS.md'] | path join)
    'legacy local rule' | save ([$legacy 'rules' 'local.md'] | path join)
    'legacy rule conflict' | save ([$legacy 'rules' 'local-only.md'] | path join)
    'legacy-only rule' | save ([$legacy 'rules' 'legacy-only.md'] | path join)
    'legacy prompt conflict' | save ([$legacy 'prompts' 'local-only.md'] | path join)
    'legacy-only prompt' | save ([$legacy 'prompts' 'legacy-only.md'] | path join)
    'legacy persona' | save ([$legacy 'personas' 'custom.md'] | path join)
    'old backup content' | save ([$legacy 'backups' 'preexisting' 'keep.txt'] | path join)
    'legacy archive' | save ([$legacy 'debloat-2026-12-01' 'archive.md'] | path join)
    'legacy backup skills' | save ([$legacy 'skills.bak.20261230-234823' 'skill.md'] | path join)
    'disabled legacy skill' | save ([$legacy 'skills-disabled' 'skill.md'] | path join)
    'local skill tree bytes' | save ([$agents 'skills' 'local-skill' 'SKILL.md'] | path join)
    'lock file bytes' | save ([$agents '.skill-lock.json'] | path join)
    'local rule wins over conflicting legacy rule' | save ([$agents 'rules' 'local-only.md'] | path join)
    'stale managed rule' | save ([$agents 'rules' 'behavior.md'] | path join)
    'local prompt wins over conflicting legacy prompt' | save ([$agents 'prompts' 'local-only.md'] | path join)
    ln -s ([$agents 'skills'] | path join) ([$legacy 'skills'] | path join)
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
if (glob ([$home '.llm' 'backups' 'migration-*'] | path join) | length) != 0 { fail 'dry-run wrote a legacy backup' }
if ([$home '.llm' 'backups' '.sync-llm-config-migration-complete'] | path join | path exists) { fail 'dry-run wrote migration marker' }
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
if (glob ([$mixed_home '.llm' 'backups' 'migration-*'] | path join) | length) != 0 { fail 'failed preflight created a backup' }
if ([$mixed_home '.llm' 'backups' '.sync-llm-config-migration-complete'] | path join | path exists) { fail 'failed preflight wrote migration marker' }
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
if (glob ([$foreign_home '.llm' 'backups' 'migration-*'] | path join) | length) != 0 { fail 'foreign symlink preflight created a backup' }

let custom_home = [$scratch 'custom'] | path join
setup-home $custom_home false
let custom_link = [$custom_home '.claude' 'CLAUDE.md'] | path join
rm $custom_link
'custom harness instructions' | save $custom_link
let custom_result = (run-sync $custom_home $script $source [--repoint-agents --link-agents])
if $custom_result.exit_code == 0 { fail 'customized harness file passed preflight' }
if (open --raw $custom_link) != 'custom harness instructions' { fail 'customized harness file changed' }
if (glob ([$custom_home '.llm' 'backups' 'migration-*'] | path join) | length) != 0 { fail 'custom-file preflight created a backup' }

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
if (open --raw ([$home '.llm' 'rules' 'local-only.md'] | path join)) != 'legacy rule conflict' { fail 'conflicting legacy rule changed' }
if (open --raw ([$home '.llm' 'prompts' 'local-only.md'] | path join)) != 'legacy prompt conflict' { fail 'conflicting legacy prompt changed' }
if (open --raw ([$home '.llm' 'prompts' 'legacy-only.md'] | path join)) != 'legacy-only prompt' { fail 'legacy prompt changed' }
if (open --raw ([$home '.llm' 'personas' 'custom.md'] | path join)) != 'legacy persona' { fail 'legacy persona changed' }
if (open --raw ([$home '.llm' 'debloat-2026-12-01' 'archive.md'] | path join)) != 'legacy archive' { fail 'legacy archive changed' }
if (open --raw ([$home '.llm' 'skills.bak.20261230-234823' 'skill.md'] | path join)) != 'legacy backup skills' { fail 'legacy skill backup changed' }
if (open --raw ([$home '.llm' 'skills-disabled' 'skill.md'] | path join)) != 'disabled legacy skill' { fail 'disabled legacy skill changed' }
if (open --raw ([$home '.agents' 'rules' 'behavior.md'] | path join)) != (open --raw ([$source 'rules' 'behavior.md'] | path join)) { fail 'source-managed rule was not refreshed' }
if (open --raw ([$home '.agents' 'rules' 'local-only.md'] | path join)) != 'local rule wins over conflicting legacy rule' { fail 'local-only rule was not preserved' }
if (open --raw ([$home '.agents' 'rules' 'legacy-only.md'] | path join)) != 'legacy-only rule' { fail 'non-conflicting legacy rule was not migrated' }
if (open --raw ([$home '.agents' 'prompts' 'local-only.md'] | path join)) != 'local prompt wins over conflicting legacy prompt' { fail 'local-only prompt was not preserved' }
if (open --raw ([$home '.agents' 'prompts' 'legacy-only.md'] | path join)) != 'legacy-only prompt' { fail 'non-conflicting legacy prompt was not migrated' }
if (open --raw ([$home '.agents' 'personas' 'custom.md'] | path join)) != 'legacy persona' { fail 'legacy persona was not migrated' }
if (open --raw ([$home '.agents' 'skills' 'local-skill' 'SKILL.md'] | path join)) != 'local skill tree bytes' { fail 'existing skill tree changed' }
if (open --raw ([$home '.agents' '.skill-lock.json'] | path join)) != 'lock file bytes' { fail 'skill lock changed' }
for path in [([$home '.agents' 'backups'] | path join) ([$home '.agents' 'debloat-2026-12-01'] | path join) ([$home '.agents' 'skills.bak.20261230-234823'] | path join) ([$home '.agents' 'skills-disabled'] | path join)] {
    if ($path | path exists) { fail $'legacy archive or skill directory was copied: ($path)' }
}
if (ls --long $legacy_agents | get 0.name) != $legacy_agents { fail 'legacy AGENTS path changed' }
let legacy_skills = ([$home '.llm' 'skills'] | path join)
if ((ls --long ($legacy_skills | path dirname) | where name == $legacy_skills | get 0.target) != ([$home '.agents' 'skills'] | path join)) { fail 'legacy skills symlink changed' }
if (open --raw ([$home '.llm' 'backups' 'preexisting' 'keep.txt'] | path join)) != 'old backup content' { fail 'preexisting legacy backup changed' }
let backup = (glob ([$home '.llm' 'backups' 'migration-*' 'AGENTS.md'] | path join) | get 0)
if (open --raw $backup) != 'legacy unmanaged block' { fail 'legacy target backup is missing or different' }
let backup_root = ($backup | path dirname)
let backup_names = (ls --all $backup_root | get name | each {|path| $path | path basename} | sort)
if $backup_names != ['AGENTS.md' 'personas' 'prompts' 'rules'] { fail $'migration backup contains non-allowlisted paths: ($backup_names | str join ", ")' }

let clean_drift = (run-sync $home $script $source [--check])
if $clean_drift.exit_code != 0 { fail 'post-migration clean drift check failed' }

let claude_link = ([$home '.claude' 'CLAUDE.md'] | path join)
rm $claude_link
ln -s $legacy_agents $claude_link
if (open --raw $claude_link) != 'legacy unmanaged block' { fail 'rollback to legacy AGENTS.md failed' }

'drift marker' | save --force ([$home '.agents' 'rules' 'behavior.md'] | path join)
let stale_drift = (run-sync $home $script $source [--check])
if $stale_drift.exit_code == 0 { fail 'stale drift check passed unexpectedly' }

let again = (run-sync $home $script $source [--repoint-agents --link-agents])
if $again.exit_code != 0 { fail $'idempotent rerun failed: ($again.stderr)' }
if (open --raw ([$home '.agents' 'rules' 'behavior.md'] | path join)) != (open --raw ([$source 'rules' 'behavior.md'] | path join)) { fail 'rerun did not restore source-managed rule' }
if ((glob ([$home '.llm' 'backups' 'migration-*'] | path join) | length) != 1) { fail 'rerun created a duplicate migration backup' }

print 'legacy link repoint regression checks passed'
rm -r $scratch
