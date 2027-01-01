#!/usr/bin/env nu

const link_target = '../.agents/skills'
const tool_dirs = ['.claude' '.codex' '.gemini']

def real-path [path: string] {
    ^readlink -f $path | str trim
}

def inside-source [path: string, src_real: string] {
    ($path == $src_real) or ($path | str starts-with $"($src_real)/")
}

# Returns {state, reason}: state is one of missing, ok, replace, fix, conflict.
def classify [dest: string, src_real: string] {
    match ($dest | path type) {
        'symlink' => {
            if (^readlink $dest | str trim) == $link_target {
                {state: 'ok', reason: ''}
            } else if (inside-source (real-path $dest) $src_real) {
                {state: 'fix', reason: $"links to (^readlink $dest | str trim)"}
            } else {
                {state: 'conflict', reason: $"link points elsewhere: (^readlink $dest | str trim)"}
            }
        }
        'dir' => {
            let foreign = (ls -a $dest | get name | where {|entry|
                not (($entry | path type) == 'symlink' and (inside-source (real-path $entry) $src_real))
            })
            if ($foreign | is-empty) {
                {state: 'replace', reason: 'directory holds only links into .agents/skills'}
            } else {
                {state: 'conflict', reason: $"directory holds non-link or foreign entries: ($foreign | first)"}
            }
        }
        'file' => {
            {state: 'conflict', reason: 'regular file in the way'}
        }
        _ => {
            {state: 'missing', reason: ''}
        }
    }
}

def main [
    repo: string = '.'  # Repository root; defaults to the current directory
    --dry-run           # Print actions without writing
    --check             # Write nothing; exit 1 if any link is missing, wrong, or conflicting
] {
    let root = ($repo | path expand)
    let src = [$root '.agents' 'skills'] | path join
    if not ($src | path exists) {
        print $"No .agents/skills in ($root); nothing to link."
        return
    }
    let src_real = (real-path $src)
    mut failed = false
    for tool in $tool_dirs {
        let parent = [$root $tool] | path join
        let dest = [$parent 'skills'] | path join
        let result = (classify $dest $src_real)
        match $result.state {
            'ok' => { print $"ok: ($dest) already links to ($link_target)" }
            'conflict' => {
                print -e $"conflict: ($dest): ($result.reason); left unchanged"
                $failed = true
            }
            _ => {
                let action = if $result.state == 'missing' { 'link' } else { 'replace' }
                if $check {
                    print -e $"needs ($action): ($dest) ($result.reason)"
                    $failed = true
                } else if $dry_run {
                    print $"would ($action): ($dest) ($result.reason)"
                } else {
                    if $result.state == 'replace' { ^rm -r -- $dest }
                    if $result.state == 'fix' { ^rm -- $dest }
                    mkdir $parent
                    ^ln -s $link_target $dest
                    let verb = if $result.state == 'missing' { 'linked' } else { 'replaced' }
                    print $"($verb): ($dest) -> ($link_target)"
                }
            }
        }
    }
    if $failed { exit 1 }
}
