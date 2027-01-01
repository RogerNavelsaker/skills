#!/usr/bin/env nu

def assert [condition: bool, message: string] {
    if not $condition { error make {msg: $message} }
}

def new-repo [base: string, name: string] {
    let repo = [$base $name] | path join
    mkdir $repo
    $repo
}

let helper = [$env.FILE_PWD 'link.nu'] | path join
let fixture_root = (^mktemp -d '/workspace/link-init-check.XXXXXX' | str trim)

let missing_repo = (new-repo $fixture_root 'missing-agents')
let missing = (^nu $helper --init $missing_repo | complete)
assert ($missing.exit_code == 0) 'fresh init without AGENTS.md failed'
assert (([$missing_repo '.agents' 'skills' '.gitkeep'] | path join | path type) == 'file') 'fresh init did not create .gitkeep'
assert (([$missing_repo '.claude' 'skills'] | path join | path type) == 'symlink') 'fresh init did not create Claude link'
assert (not (([$missing_repo 'CLAUDE.md'] | path join | path exists))) 'initializer created CLAUDE.md'
assert (not (([$missing_repo 'GEMINI.md'] | path join | path exists))) 'initializer created GEMINI.md'
assert (not (([$missing_repo 'CLAUDE.local.md'] | path join | path exists))) 'initializer created CLAUDE.local.md'
assert (not (([$missing_repo 'AGENTS.override.md'] | path join | path exists))) 'initializer created AGENTS.override.md'
let repeated = (^nu $helper --init --check $missing_repo | complete)
assert ($repeated.exit_code == 0) 'repeat/check was not idempotent'

let guided_repo = (new-repo $fixture_root 'with-agents')
'# Repo instructions' | save ([$guided_repo 'AGENTS.md'] | path join)
let guided = (^nu $helper --init $guided_repo | complete)
assert ($guided.exit_code == 0) 'fresh init with AGENTS.md failed'
assert (([$guided_repo '.claude' 'skills'] | path join | path type) == 'symlink') 'guided init did not create Claude link'
assert (not (([$guided_repo 'CLAUDE.md'] | path join | path exists))) 'guided init created CLAUDE.md'
assert (not (([$guided_repo 'GEMINI.md'] | path join | path exists))) 'guided init created GEMINI.md'
assert (not (([$guided_repo 'CLAUDE.local.md'] | path join | path exists))) 'guided init created CLAUDE.local.md'
assert (not (([$guided_repo 'AGENTS.override.md'] | path join | path exists))) 'guided init created AGENTS.override.md'

let preview_repo = (new-repo $fixture_root 'dry-run')
let preview = (^nu $helper --init --dry-run $preview_repo | complete)
assert ($preview.exit_code == 0) 'init dry-run failed'
assert (not (([$preview_repo '.agents'] | path join | path exists))) 'init dry-run wrote files'
let preview_default_repo = (new-repo $fixture_root 'default-dry-run')
mkdir ([$preview_default_repo '.agents' 'skills'] | path join)
let default_preview = (^nu $helper --dry-run $preview_default_repo | complete)
assert ($default_preview.exit_code == 0) 'default dry-run failed'
assert (not (([$preview_default_repo '.claude'] | path join | path exists))) 'default dry-run wrote files'

let check_repo = (new-repo $fixture_root 'check-only')
mkdir ([$check_repo '.agents' 'skills'] | path join)
let missing_check = (^nu $helper --check $check_repo | complete)
assert ($missing_check.exit_code == 1) 'default --check did not require Claude link'
assert (not (([$check_repo '.claude'] | path join | path exists))) 'default --check wrote files'
assert (not (([$check_repo '.agents' 'skills' '.gitkeep'] | path join | path exists))) 'default --check created .gitkeep'

let init_check_repo = (new-repo $fixture_root 'init-check-only')
let init_check = (^nu $helper --init --check $init_check_repo | complete)
assert ($init_check.exit_code == 1) 'init --check did not report missing setup'
assert (not (([$init_check_repo '.agents'] | path join | path exists))) 'init --check wrote .agents'
assert (not (([$init_check_repo '.claude'] | path join | path exists))) 'init --check wrote .claude'

let conflict_repo = (new-repo $fixture_root 'conflicts')
mkdir ([$conflict_repo '.claude'] | path join)
'preserve me' | save ([$conflict_repo '.claude' 'skills'] | path join)
mkdir ([$conflict_repo '.codex'] | path join)
mkdir ([$conflict_repo '.gemini'] | path join)
mkdir ([$conflict_repo 'codex-target'] | path join)
^ln -s ../codex-target ([$conflict_repo '.codex' 'skills'] | path join)
mkdir ([$conflict_repo '.gemini' 'skills'] | path join)
'keep' | save ([$conflict_repo '.gemini' 'skills' 'marker'] | path join)
let conflict = (^nu $helper --init $conflict_repo | complete)
assert ($conflict.exit_code == 1) 'conflicting Claude path did not fail'
assert ((open ([$conflict_repo '.claude' 'skills'] | path join) | str trim) == 'preserve me') 'conflicting Claude file changed'
assert ((^readlink ([$conflict_repo '.codex' 'skills'] | path join) | str trim) == '../codex-target') 'Codex link changed'
assert ((open ([$conflict_repo '.gemini' 'skills' 'marker'] | path join) | str trim) == 'keep') 'Gemini directory changed'

let parent_escape = (new-repo $fixture_root 'escaping-parent')
let outside = [$fixture_root 'outside'] | path join
mkdir $outside
^ln -s ../outside ([$parent_escape '.claude'] | path join)
let escaping = (^nu $helper --init $parent_escape | complete)
assert ($escaping.exit_code == 1) 'escaping Claude parent did not fail'
assert (not (([$outside 'skills'] | path join | path exists))) 'initializer wrote through an escaping parent link'

let source_escape_repo = (new-repo $fixture_root 'escaping-source')
let outside_skills = [$fixture_root 'outside-skills'] | path join
mkdir $outside_skills
^ln -s ../outside-skills ([$source_escape_repo '.agents'] | path join)
let source_escape = (^nu $helper --init $source_escape_repo | complete)
assert ($source_escape.exit_code == 1) 'escaping .agents source did not fail'
assert (not (([$outside_skills 'skills'] | path join | path exists))) 'initializer wrote through an escaping source link'
assert (not (([$source_escape_repo '.claude'] | path join | path exists))) 'initializer created Claude path for an escaping source'

let legacy_repo = (new-repo $fixture_root 'legacy')
mkdir ([$legacy_repo '.agents' 'skills'] | path join)
mkdir ([$legacy_repo '.claude' 'skills'] | path join)
^ln -s ../../.agents/skills/item ([$legacy_repo '.claude' 'skills' 'item'] | path join)
mkdir ([$legacy_repo '.codex'] | path join)
mkdir ([$legacy_repo '.gemini'] | path join)
'keep codex' | save ([$legacy_repo '.codex' 'skills'] | path join)
mkdir ([$legacy_repo '.gemini' 'skills'] | path join)
let legacy = (^nu $helper $legacy_repo | complete)
assert ($legacy.exit_code == 0) 'default safe migration failed'
assert (([$legacy_repo '.claude' 'skills'] | path join | path type) == 'symlink') 'default mode did not migrate Claude link'
assert ((open ([$legacy_repo '.codex' 'skills'] | path join) | str trim) == 'keep codex') 'default mode changed Codex path'
assert (([$legacy_repo '.gemini' 'skills'] | path join | path type) == 'dir') 'default mode changed Gemini path'
let only_check = (^nu $helper --check $legacy_repo | complete)
assert ($only_check.exit_code == 0) 'check considered Codex or Gemini paths'

print 'initializer fixtures passed'
^rm -r -- $fixture_root
