#!/bin/bash
# Compatible with the Bash shipped with macOS.
set -euo pipefail
unset CDPATH

usage() {
    cat <<'HELP'
Usage: bash link-skills.sh --agent codex|claude|both [options] [skill ...]

Link all skills by default, or list individual folder names after the options.
  --project DIR   Use an existing project directory instead of your home directory
  --dry-run       Preview changes without writing anything
  --unlink        Remove only symbolic links pointing to this checkout
  -h, --help      Show this help

Examples:
  bash link-skills.sh --agent both
  bash link-skills.sh --agent codex --dry-run socratic-tutor tdd
  bash link-skills.sh --agent claude --project ~/work/api --unlink tdd
HELP
}

fail() {
    printf '%s\n' "$*" >&2
    exit 1
}

agent=''
root=${HOME:-}
dry_run=false
action=link
while (( $# )); do
    case "$1" in
        --agent|--project)
            [[ -n ${2:-} && $2 != --* ]] || fail "Missing value for $1"
            if [[ $1 == --agent ]]; then agent=$2; else root=$2; fi
            shift 2 ;;
        --dry-run) dry_run=true; shift ;;
        --unlink) action=unlink; shift ;;
        -h|--help) usage; exit 0 ;;
        -*) fail "Unknown option $1. See --help." ;;
        *) break ;;
    esac
done

case "$agent" in
    codex) clients=(.agents) ;;
    claude) clients=(.claude) ;;
    both) clients=(.agents .claude) ;;
    *) fail 'Specify --agent codex, --agent claude or --agent both.' ;;
esac

[[ -d $root ]] || fail "Choose an existing directory. Cannot find '$root'."
root=$(cd -P -- "$root" && pwd)
checkout=$(cd -P -- "$(dirname "${BASH_SOURCE[0]}")" && pwd)

if (( $# == 0 )); then
    for dir in "$checkout"/skills/*; do
        if [[ -d $dir && ! -L $dir && -f $dir/SKILL.md ]]; then
            set -- "$@" "${dir##*/}"
        fi
    done
fi
(( $# )) || fail "No skills found in $checkout/skills."
for name in "$@"; do
    source_dir=$checkout/skills/$name
    [[ $name =~ ^[a-z0-9][a-z0-9-]*$ && ! -L $source_dir && -f $source_dir/SKILL.md ]] ||
        fail "Unknown skill '$name'. Choose a folder in $checkout/skills."
done

# Check both clients and every requested skill before changing anything.
# Check again during the second pass so an existing directory is never a link target.
changes=0
for pass in check apply; do
    for client in "${clients[@]}"; do
        folder=$root/$client/skills
        for parent in "$root/$client" "$folder"; do
            if [[ ( -e $parent || -L $parent ) && ! -d $parent ]]; then
                fail "Expected a directory at $parent."
            fi
        done
        for name in "$@"; do
            source_dir=$checkout/skills/$name
            path=$folder/$name
            if [[ -L $path || -e $path ]]; then
                [[ -L $path && $(readlink "$path") == "$source_dir" ]] ||
                    fail "Conflict at $path. Leaving the existing entry alone."
                [[ $action == unlink ]] || continue
            else
                [[ $action == link ]] || continue
            fi
            [[ $pass == apply ]] || continue
            if [[ $dry_run == true ]]; then
                printf 'Would %s %s -> %s\n' "$action" "$path" "$source_dir"
            elif [[ $action == unlink ]]; then
                unlink "$path"
                printf 'Unlinked %s\n' "$path"
            else
                mkdir -p "$folder"
                ln -s "$source_dir" "$path"
                printf 'Linked %s -> %s\n' "$path" "$source_dir"
            fi
            changes=$((changes + 1))
        done
    done
done
if (( changes == 0 )); then
    printf 'No changes needed.\n'
fi
