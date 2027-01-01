#!/usr/bin/env nu

const link_target = '../.agents/skills'

def real-path [path: string] { ^readlink -f $path | str trim }
def path-kind [path: string] { try { $path | path type } catch { 'missing' } | default 'missing' }
def inside-root [path: string, root_real: string] { ($path == $root_real) or ($path | str starts-with $"($root_real)/") }

def ensure-dir [path: string, root_real: string, dry_run: bool, check: bool] {
    let kind = (path-kind $path)
    if $kind == 'missing' {
        if $check {
            print -e $"needs directory: ($path)"
            {safe: true, failed: true}
        } else if $dry_run {
            print $"would create directory: ($path)"
            {safe: true, failed: false}
        } else {
            mkdir $path
            print $"created directory: ($path)"
            {safe: true, failed: false}
        }
    } else {
        let resolved = (try { real-path $path } catch { '' })
        let resolved_kind = if $resolved == '' { 'missing' } else { path-kind $resolved }
        if $resolved_kind == 'dir' and (inside-root $resolved $root_real) {
            {safe: true, failed: false}
        } else {
            print -e $"conflict: ($path): expected an in-repository directory; left unchanged"
            {safe: false, failed: true}
        }
    }
}

def classify [dest: string, src_real: string] {
    match (path-kind $dest) {
        'symlink' => {
            let target = (^readlink $dest | str trim)
            if $target == $link_target { {state: 'ok', reason: ''} } else if (try { inside-root (real-path $dest) $src_real } catch { false }) { {state: 'fix', reason: $"links to ($target)"} } else { {state: 'conflict', reason: $"link points elsewhere or is broken: ($target)"} }
        }
        'dir' => {
            let foreign = (ls -a $dest | get name | where {|entry|
                not (try { ($entry | path type) == 'symlink' and (inside-root (real-path $entry) $src_real) } catch { false })
            })
            if ($foreign | is-empty) { {state: 'replace', reason: 'directory holds only links into .agents/skills'} } else { {state: 'conflict', reason: $"directory holds non-link or foreign entries: ($foreign | first)"} }
        }
        'file' => { {state: 'conflict', reason: 'regular file in the way'} }
        _ => { {state: 'missing', reason: ''} }
    }
}

def init-link [dest: string, dry_run: bool, check: bool] {
    let kind = (path-kind $dest)
    if $kind == 'missing' {
        if $check {
            print -e $"needs link: ($dest) -> ($link_target)"
            true
        } else if $dry_run {
            print $"would link: ($dest) -> ($link_target)"
            false
        } else {
            ^ln -sT -- $link_target $dest
            print $"linked: ($dest) -> ($link_target)"
            false
        }
    } else if $kind == 'symlink' and (^readlink $dest | str trim) == $link_target {
        print $"ok: ($dest) already links to ($link_target)"
        false
    } else {
        print -e $"conflict: ($dest): existing ($kind) path; left unchanged"
        true
    }
}

def main [repo: string = '.' --init --dry-run --check] {
    let root = ($repo | path expand)
    if (path-kind $root) != 'dir' {
        print -e $"conflict: repository root is not a directory: ($root)"
        exit 1
    }
    let root_real = (real-path $root)
    let agents = [$root '.agents'] | path join
    let src = [$agents 'skills'] | path join
    let claude = [$root '.claude'] | path join
    let dest = [$claude 'skills'] | path join

    if $init {
        mut failed = false
        let agents_result = (ensure-dir $agents $root_real $dry_run $check)
        if $agents_result.failed { $failed = true }
        mut skills_safe = false
        if $agents_result.safe {
            let skills_result = (ensure-dir $src $root_real $dry_run $check)
            $skills_safe = $skills_result.safe
            if $skills_result.failed { $failed = true }
        }
        if $skills_safe {
            let gitkeep = [$src '.gitkeep'] | path join
            if (path-kind $gitkeep) == 'missing' {
                if $check {
                    print -e $"needs file: ($gitkeep)"
                    $failed = true
                } else if $dry_run {
                    print $"would create file: ($gitkeep)"
                } else {
                    '' | save $gitkeep
                    print $"created file: ($gitkeep)"
                }
            } else {
                print $"ok: ($gitkeep) already exists; left unchanged"
            }
            let claude_result = (ensure-dir $claude $root_real $dry_run $check)
            if $claude_result.failed { $failed = true }
            if $claude_result.safe {
                let link_failed = (init-link $dest $dry_run $check)
                if $link_failed { $failed = true }
            }
        } else {
            print -e $"conflict: ($src): unavailable; Claude skill link skipped"
            $failed = true
        }
        if $failed { exit 1 }
        return
    }

    let src_kind = (path-kind $src)
    if $src_kind == 'missing' {
        print $"No .agents/skills in ($root); nothing to link."
        return
    }
    let src_real = (real-path $src)
    if (path-kind $src_real) != 'dir' or not (inside-root $src_real $root_real) {
        print -e $"conflict: ($src): expected an in-repository skills directory; left unchanged"
        exit 1
    }
    let claude_kind = (path-kind $claude)
    if $claude_kind != 'missing' {
        let claude_real = (real-path $claude)
        if (path-kind $claude_real) != 'dir' or not (inside-root $claude_real $root_real) {
            print -e $"conflict: ($claude): expected an in-repository directory; left unchanged"
            exit 1
        }
    }
    let result = (classify $dest $src_real)
    match $result.state {
        'ok' => { print $"ok: ($dest) already links to ($link_target)" }
        'conflict' => { print -e $"conflict: ($dest): ($result.reason); left unchanged"; exit 1 }
        _ => {
            let action = if $result.state == 'missing' { 'link' } else { 'replace' }
            if $check {
                print -e $"needs ($action): ($dest) ($result.reason)"
                exit 1
            } else if $dry_run {
                print $"would ($action): ($dest) ($result.reason)"
            } else {
                if $claude_kind == 'missing' { mkdir $claude }
                if $result.state == 'replace' { ^rm -r -- $dest }
                if $result.state == 'fix' { ^rm -- $dest }
                ^ln -sT -- $link_target $dest
                let verb = if $result.state == 'missing' { 'linked' } else { 'replaced' }
                print $"($verb): ($dest) -> ($link_target)"
            }
        }
    }
}
