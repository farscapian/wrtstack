# wrtstack -- AI Development Notes (index)

OpenWRT 25.12 image builder for Banana Pi BPI-R4. **Load topic files on demand -- do not read this entire index repeatedly.**

## Quick rules

- Branding: always lowercase `wrtstack`
- Text: ASCII-only in docs, logs, help, and code comments
- Agents work in session worktrees, NOT in the canonical local repo: `~/.claude/worktrees/wrtstack/<session-id>/` (Claude Code) or `~/.grok/worktrees/wrtstack/<session-id>/` (Grok). The CLI runs from the canonical repo, `/home/derek/git/wrtstack`
- Claude Code: NEVER edit files under `/home/derek/git/wrtstack` -- use absolute paths to your session worktree only
- ask does not create worktrees: the agent creates one, then `ask adopt <path>` makes it ask-aware and aligns it (this runs `scripts/init_claude_session.sh` / `scripts/init_grok_session.sh`). See [.agentstack/docs/workflow.md](.agentstack/docs/workflow.md)
- After changes: commit in the session worktree; the human runs `ask sync` then `git push origin main` (or `ask up`). NEVER `git push origin` from agents (see [.agentstack/docs/ask.md](.agentstack/docs/ask.md))
- Never `ask sync` or `git pull` on the canonical repo while `wrtstack build` or `wrtstack flash` is running (guard: `pgrep -af 'wrtstack (build|flash)'`)
- Do not modify `openwrt-bpi-r4/` -- upstream OpenWRT submodule only

## Generic guidance (.agentstack submodule)

| File | Load when |
|------|-----------|
| [.agentstack/docs/workflow.md](.agentstack/docs/workflow.md) | Repos, session worktrees, git sync, commit policy |
| [.agentstack/docs/ask.md](.agentstack/docs/ask.md) | `ask` / `ask up` handoff CLI |
| [.agentstack/docs/cli-conventions.md](.agentstack/docs/cli-conventions.md) | How a project CLI must behave (authoritative) |
| [.agentstack/docs/cli-preamble.md](.agentstack/docs/cli-preamble.md) | Per-invocation CLI preamble (working-tree hygiene, GIT HEAD provenance) |
| [.agentstack/docs/cli-help.md](.agentstack/docs/cli-help.md) | Help-file layout (`docs/help/*.txt`) |
| [.agentstack/docs/conventions.md](.agentstack/docs/conventions.md) | Naming, ASCII-only, output tags |
| [.agentstack/docs/terminal.md](.agentstack/docs/terminal.md) | Cursor/Codium copy-paste |
| [.agentstack/docs/security.md](.agentstack/docs/security.md) | Secrets, backups |
| [.agentstack/docs/code-quality.md](.agentstack/docs/code-quality.md) | shellcheck, git hooks |
| [.agentstack/docs/testing.md](.agentstack/docs/testing.md) | Pre-handoff checks |

## Project guidance

| File | Load when |
|------|-----------|
| [docs/architecture.md](docs/architecture.md) | Layout, design rules, BE14 WiFi fix, submodules |
| [docs/cli.md](docs/cli.md) | `wrtstack` commands, router modes, new router setup |
| [docs/configuration.md](docs/configuration.md) | `env/*.env` format and variables |

Full catalog: [docs/README.md](docs/README.md).

Origin: `git@github.com:farscapian/wrtstack.git`
