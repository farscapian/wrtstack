#!/usr/bin/env bash
set -euo pipefail
ROOT="$(git rev-parse --show-toplevel 2>/dev/null || echo "/home/derek/.claude/worktrees/wrtstack/1789526825")"
exec "${ROOT}/.agentstack/scripts/install-stop-autocommit-hook.sh" "$@"
