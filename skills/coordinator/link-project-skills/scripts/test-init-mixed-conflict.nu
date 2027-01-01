#!/usr/bin/env nu

let helper = [$env.FILE_PWD 'link.nu'] | path join
let fixture_root = (^mktemp -d '/workspace/link-init-mixed-conflict.XXXXXX' | str trim)
let repo = [$fixture_root 'repo'] | path join
mkdir $repo
mkdir ([$repo '.claude'] | path join)
'keep this file' | save ([$repo '.claude' 'skills'] | path join)

let result = (^nu $helper --init $repo | complete)
let blocked = [$repo '.claude' 'skills'] | path join
let codex = [$repo '.codex' 'skills'] | path join
let gemini = [$repo '.gemini' 'skills'] | path join
if $result.exit_code != 1 { error make {msg: $"expected initializer exit 1, got ($result.exit_code)"} }
if ((open $blocked | str trim) != "keep this file") { error make {msg: 'initializer changed the conflicting file'} }
if not (($codex | path type) == 'symlink') { error make {msg: 'initializer did not create the Codex sibling link'} }
if not (($gemini | path type) == 'symlink') { error make {msg: 'initializer did not create the Gemini sibling link'} }
print 'mixed-conflict regression passed'
^rm -r -- $fixture_root
