#!/usr/bin/env nu

const link_target = '../.agents/skills'
const tool_dirs = ['.claude' '.codex' '.gemini']

def real-path [path: string] { ^readlink -f $path | str trim }
def inside-source [path: string, src_real: string] { ($path == $src_real) or ($path | str starts-with $"($src_real)/") }

def classify [dest: string, src_real: string] {
    match ($dest | path type) {
        'symlink' => {
            let target = (^readlink $dest | str trim)
            if $target == $link_target { {state: 'ok', reason: ''} } else if (try { inside-source (real-path $dest) $src_real } catch { false }) { {state: 'fix', reason: $"links to ($target)"} } else { {state: 'conflict', reason: $"link points elsewhere or is broken: ($target)"} }
        }
        'dir' => {
            let foreign = (ls -a $dest | get name | where {|entry|
                not (try { ($entry | path type) == 'symlink' and (inside-source (real-path $entry) $src_real) } catch { false })
            })
            if ($foreign | is-empty) { {state: 'replace', reason: 'directory holds only links into .agents/skills'} } else { {state: 'conflict', reason: $"directory holds non-link or foreign entries: ($foreign | first)"} }
        }
        'file' => { {state: 'conflict', reason: 'regular file in the way'} }
        _ => { {state: 'missing', reason: ''} }
    }
}

def init-link [dest: string, target: string, dry_run: bool, check: bool] {
    mut failed = false
    let kind = (try { $dest | path type } catch { 'missing' } | default 'missing')
    if $kind == 'symlink' {
        let actual = (^readlink $dest | str trim)
        if $actual == $target { print $"ok: ($dest) already links to ($target)" } else { print -e $"conflict: ($dest): existing symlink points to ($actual); left unchanged"; $failed = true }
    } else if $kind != 'missing' {
        print -e $"conflict: ($dest): existing ($kind) blocks initialization; left unchanged"
        $failed = true
    } else if $check {
        print -e $"needs link: ($dest) -> ($target)"
        $failed = true
    } else if $dry_run { print $"would link: ($dest) -> ($target)" } else { ^ln -sT -- $target $dest; print $"linked: ($dest) -> ($target)" }
    $failed
}

def main [repo: string = '.' --init --dry-run --check --no-instruction-links] {
    let root = ($repo | path expand)
    let root_real = (real-path $root)
    if not ($root | path type) == 'dir' { print -e $"conflict: repository root is not a directory: ($root)"; exit 1 }
    if $init {
        let agents = [$root '.agents'] | path join
        let src = [$agents 'skills'] | path join
        mut failed = false
        for path in [$agents $src] {
            let kind = (try { $path | path type } catch { 'missing' } | default 'missing')
            let agents_kind = (try { $agents | path type } catch { 'missing' } | default 'missing')
            let agents_safe = ($agents_kind == 'missing' or ($agents_kind == 'dir' and (inside-source (real-path $agents) $root_real)))
            if $path == $src and not $agents_safe { print -e $"conflict: ($src): parent .agents is blocking or escapes repository; left unchanged"; $failed = true; continue }
            if $kind == 'missing' {
                if $check { print -e $"needs directory: ($path)"; $failed = true } else if $dry_run { print $"would create directory: ($path)" } else { mkdir $path; print $"created directory: ($path)" }
            } else if $kind != 'dir' { print -e $"conflict: ($path): expected directory, found ($kind); left unchanged"; $failed = true } else if not (inside-source (real-path $path) $root_real) { print -e $"conflict: ($path) escapes repository; left unchanged"; $failed = true }
        }
        let src_kind = (try { $src | path type } catch { 'missing' } | default 'missing')
        let agents_kind = (try { $agents | path type } catch { 'missing' } | default 'missing')
        let agents_safe = ($agents_kind == 'missing' or ($agents_kind == 'dir' and (inside-source (real-path $agents) $root_real)))
        let src_safe = (($src_kind == 'dir' and (inside-source (real-path $src) $root_real)) or ($src_kind == 'missing' and $agents_safe))
        let gitkeep = [$src '.gitkeep'] | path join
        let gkind = (try { $gitkeep | path type } catch { 'missing' } | default 'missing')
        if not $src_safe { print -e $"conflict: ($src): skills directory is unavailable or escapes repository; agent skill links skipped"; $failed = true } else if $gkind == 'missing' {
            if $check { print -e $"needs file: ($gitkeep)"; $failed = true } else if $dry_run { print $"would create file: ($gitkeep)" } else { '' | save $gitkeep; print $"created file: ($gitkeep)" }
        } else if $gkind != 'file' { print -e $"conflict: ($gitkeep): existing ($gkind) path; left unchanged"; $failed = true }
        for tool in $tool_dirs {
            if not $src_safe { break }
            let parent = [$root $tool] | path join
            let dest = [$parent 'skills'] | path join
            let pkind = (try { $parent | path type } catch { 'missing' } | default 'missing')
            if $pkind == 'missing' {
                if $check { print -e $"needs directory: ($parent)"; $failed = true } else if $dry_run { print $"would create directory: ($parent)" } else { mkdir $parent; print $"created directory: ($parent)" }
            } else if $pkind != 'dir' or not (inside-source (real-path $parent) $root_real) {
                print -e $"conflict: ($parent): blocking or escaping path; left unchanged"; $failed = true; continue
            }
            let link_failed = (init-link $dest $link_target $dry_run $check)
            if $link_failed { $failed = true }
        }
        let agents_file = [$root 'AGENTS.md'] | path join
        if not $no_instruction_links {
            let agents_kind = (try { $agents_file | path type } catch { 'missing' } | default 'missing')
            let agents_real_kind = if $agents_kind == 'missing' { 'missing' } else { try { (real-path $agents_file) | path type } catch { 'missing' } | default 'missing' }
            if $agents_kind != 'missing' and $agents_real_kind != 'file' {
                print -e $"invalid AGENTS.md: expected a file, found ($agents_real_kind); instruction links skipped"
                $failed = true
            }
            for name in ['CLAUDE.md' 'GEMINI.md'] {
                let dest = [$root $name] | path join
                let kind = (try { $dest | path type } catch { 'missing' } | default 'missing')
                if $kind == 'missing' {
                    if $agents_kind == 'missing' { print $"skipped: ($dest), AGENTS.md is absent" } else if $agents_real_kind != 'file' { } else if $check { print -e $"needs link: ($dest) -> AGENTS.md"; $failed = true } else if $dry_run { print $"would link: ($dest) -> AGENTS.md" } else { ^ln -sT -- 'AGENTS.md' $dest; print $"linked: ($dest) -> AGENTS.md" }
                } else if $kind == 'symlink' and (^readlink $dest | str trim) == 'AGENTS.md' { print $"ok: ($dest) already links to AGENTS.md" } else { print -e $"conflict: ($dest): existing ($kind) path; left unchanged"; $failed = true }
            }
        }
        if $failed { exit 1 }; return
    }
    let src = [$root '.agents' 'skills'] | path join
    if not ($src | path exists) { print $"No .agents/skills in ($root); nothing to link."; return }
    let src_real = (real-path $src)
    mut failed = false
    for tool in $tool_dirs {
        let parent = [$root $tool] | path join
        let dest = [$parent 'skills'] | path join
        let result = (classify $dest $src_real)
        match $result.state {
            'ok' => { print $"ok: ($dest) already links to ($link_target)" }
            'conflict' => { print -e $"conflict: ($dest): ($result.reason); left unchanged"; $failed = true }
            _ => {
                let action = if $result.state == 'missing' { 'link' } else { 'replace' }
                if $check { print -e $"needs ($action): ($dest) ($result.reason)"; $failed = true } else if $dry_run { print $"would ($action): ($dest) ($result.reason)" } else {
                    if $result.state == 'replace' { ^rm -r -- $dest }
                    if $result.state == 'fix' { ^rm -- $dest }
                    mkdir $parent; ^ln -s $link_target $dest
                    let verb = if $result.state == 'missing' { 'linked' } else { 'replaced' }
                    print $"($verb): ($dest) -> ($link_target)"
                }
            }
        }
    }
    if $failed { exit 1 }
}
