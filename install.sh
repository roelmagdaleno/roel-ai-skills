#!/usr/bin/env bash
# Links every skill and agent in this repository into ~/.claude, so Claude Code
# loads them in every project, and keeps the CLAUDE.md.global lines in
# ~/.claude/CLAUDE.md up to date. Safe to run again at any time.

set -euo pipefail

repo="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
claude_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
start_marker='<!-- roel-ai-skills:start -->'
end_marker='<!-- roel-ai-skills:end -->'

link() {
    local source="$1"
    local target="$2"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo "skip: $target exists and is not a link" >&2
        return
    fi

    ln -sfn "$source" "$target"
    echo "linked: $target -> $source"
}

link_all() {
    mkdir -p "$claude_dir/skills" "$claude_dir/agents"

    for skill in "$repo"/skills/*/; do
        skill="${skill%/}"
        link "$skill" "$claude_dir/skills/$( basename "$skill" )"
    done

    for agent in "$repo"/agents/*.md; do
        link "$agent" "$claude_dir/agents/$( basename "$agent" )"
    done
}

# Prints CLAUDE.md.global wrapped in the markers that delimit it in CLAUDE.md.
print_block() {
    echo "$start_marker"
    cat "$repo/CLAUDE.md.global"
    echo "$end_marker"
}

# Prints the target with the lines between the markers replaced by the block.
# The block goes through the environment, since awk -v would unescape backslashes.
print_replaced() {
    local target="$1"

    BLOCK="$( print_block )" awk -v start="$start_marker" -v end="$end_marker" '
        $0 == start { print ENVIRON["BLOCK"]; skipping = 1; next }
        $0 == end   { skipping = 0; next }
        !skipping   { print }
    ' "$target"
}

# Writes the CLAUDE.md.global lines into CLAUDE.md between the markers, keeping
# every other line of the file. Writes through a symlinked CLAUDE.md.
sync_claude_md() {
    local target="$claude_dir/CLAUDE.md"
    local updated

    if [ "$target" -ef "$repo/CLAUDE.md.global" ]; then
        echo "skip: $target is a link to CLAUDE.md.global; replace it with a real file" >&2
        return
    fi

    if [ ! -s "$target" ] || cmp -s "$repo/CLAUDE.md.global" "$target"; then
        updated="$( print_block )"
    elif ! grep -qxF "$start_marker" "$target"; then
        printf '\n%s\n' "$( print_block )" >> "$target"
        echo "appended: $target (remove any older copy of these lines above the block)" >&2
        return
    elif ! grep -qxF "$end_marker" "$target"; then
        echo "skip: $target has the start marker but no end marker" >&2
        return
    else
        updated="$( print_replaced "$target" )"
    fi

    if [ -s "$target" ] && [ "$updated" = "$( cat "$target" )" ]; then
        echo "up to date: $target"
        return
    fi

    printf '%s\n' "$updated" > "$target"
    echo "synced: $target"
}

main() {
    link_all
    sync_claude_md
}

main "$@"
