#!/usr/bin/env bash
#
# Puts the guidelines in the session, in this order:
#
# 1. the guidelines in this repository
# 2. every layer passed as a name and a directory, each one on top of the last:
#    session-start.sh volbyte /path/to/.ai/guidelines
#
# Of every layer, only the index is printed into the session. The files in always/
# are copied into the project's .claude/rules/guidelines/<layer>/always/ without
# paths, so Claude Code loads them in full at session start. Every file the index
# names is copied into .claude/rules/guidelines/<layer>/, with the index's globs as
# its paths, so Claude Code loads it as soon as a matching file is read or edited.
# Run from the project's directory by the session-start hook that projects commit
# in .claude/settings.json.

set -u

guidelines="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/.ai/guidelines"
rules_directory="${PWD}/.claude/rules/guidelines"
work_directory="$(mktemp -d)"
trap 'rm -rf "${work_directory}"' EXIT

backticked() {
    printf '%s' "$1" | grep -o '`[^`]*`' | tr -d '`'
}

# Claude Code matches `src/**/*`, not `src/**`.
rule_glob() {
    case "$1" in
        *'/**') printf '%s/*' "$1" ;;
        *) printf '%s' "$1" ;;
    esac
}

exclude_from_git() {
    local exclude_file
    local pattern

    exclude_file="$(git rev-parse --git-path info/exclude 2>/dev/null)" || return
    pattern="/$(git rev-parse --show-prefix 2>/dev/null).claude/rules/guidelines/"

    mkdir -p "$(dirname "${exclude_file}")"
    grep -qxF "${pattern}" "${exclude_file}" 2>/dev/null || printf '%s\n' "${pattern}" >> "${exclude_file}"
}

write_rules() {
    local layer="$1"
    local target="$2"
    local globs_directory="${work_directory}/$(basename "${target}")"
    local globs
    local files
    local glob
    local file
    local globs_file

    mkdir -p "${globs_directory}" "${target}"

    while IFS='|' read -r _ globs files _; do
        while IFS= read -r file; do
            while IFS= read -r glob; do
                rule_glob "${glob}" >> "${globs_directory}/${file}"
                printf '\n' >> "${globs_directory}/${file}"
            done < <(backticked "${globs}")
        done < <(backticked "${files}")
    done < <(grep '^| `' "${layer}/index.md")

    for globs_file in "${globs_directory}"/*; do
        [ -f "${globs_file}" ] || continue
        file="$(basename "${globs_file}")"
        [ -f "${layer}/${file}" ] || continue

        {
            printf -- '---\npaths:\n'
            sort -u "${globs_file}" | while IFS= read -r glob; do
                printf '  - "%s"\n' "${glob}"
            done
            printf -- '---\n\n'
            cat "${layer}/${file}"
        } > "${target}/${file}"
    done
}

write_always_rules() {
    local layer="$1"
    local target="$2"
    local file

    mkdir -p "${target}"

    for file in "${layer}"/always/*.md; do
        [ -f "${file}" ] || continue
        cp "${file}" "${target}/"
    done
}

print_layer() {
    local name="$1"
    local layer="$2"
    local target="${rules_directory}/$(printf '%s' "${name}" | tr 'A-Z' 'a-z' | tr -c 'a-z0-9._-' '-')"

    write_always_rules "${layer}" "${target}/always"

    [ -f "${layer}/index.md" ] || return

    printf '# %s index\n\n' "${name}"
    cat "${layer}/index.md"
    printf '\n'

    write_rules "${layer}" "${target}"
}

first_install=true
[ -d "${rules_directory}" ] && first_install=false
rm -rf "${rules_directory}"
exclude_from_git

printf '# Guidelines\n\n'
printf 'Every file in the indexes below is a Claude Code rule in\n'
printf '`.claude/rules/guidelines/`, loaded as soon as a file matching its globs is read\n'
printf 'or edited. The files in each layer'"'"'s `always/` are rules without globs, loaded\n'
printf 'in full at every session start. Each layer after the first is on top of the ones\n'
printf 'before it.\n\n'

if [ "${first_install}" = true ]; then
    printf 'The guideline rules were installed in this session, so they may not load until\n'
    printf 'the next one. Tell the user to restart the session before starting the task.\n\n'
fi

print_layer "Base" "${guidelines}"

while [ "$#" -ge 2 ]; do
    print_layer "$1" "$2"
    shift 2
done
