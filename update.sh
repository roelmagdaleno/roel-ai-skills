#!/usr/bin/env bash
# Pulls the latest skills, agents and CLAUDE.md.global, then runs install.sh to
# link anything new and sync ~/.claude/CLAUDE.md.

set -euo pipefail

# Wrapped in main so bash reads the whole script before git pull can rewrite it.
main() {
    local repo
    repo="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

    git -C "$repo" pull --ff-only
    "$repo/install.sh"
}

main "$@"
