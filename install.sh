#!/usr/bin/env bash
# Links every skill and agent in this repository into ~/.claude, so Claude Code
# loads them in every project. Safe to run again after adding a skill or agent.

set -euo pipefail

repo="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
claude_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"

mkdir -p "$claude_dir/skills" "$claude_dir/agents"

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

for skill in "$repo"/skills/*/; do
    skill="${skill%/}"
    link "$skill" "$claude_dir/skills/$( basename "$skill" )"
done

for agent in "$repo"/agents/*.md; do
    link "$agent" "$claude_dir/agents/$( basename "$agent" )"
done
