# Sightport demo: Ping CRM with a multi-agent team's AI files

This repository is a demo for [Sightport](https://sightport.dev), which shows which
instruction files your AI coding agents load and catches the ones they silently ignore.

It's [Ping CRM](https://github.com/inertiajs/pingcrm) (Laravel 11, Inertia.js, Vue 3)
with the instruction and config files a small team using Claude Code, Codex, GitHub
Copilot, Gemini CLI and Cursor might build up over a few months. **The AI files contain
deliberate mistakes.** They are ours, not the Ping CRM authors'.

Ping CRM is by Jonathan Reinink and contributors, MIT licensed (see [LICENSE.md](LICENSE.md)).
It was imported from upstream commit `59c77d0`; its original README is
[PINGCRM-README.md](PINGCRM-README.md). Upstream's CI workflows and funding file were
removed so only the Sightport workflow runs. This repo is not affiliated with Inertia.js.

## Try it

```sh
git clone https://github.com/sightport/demo && cd demo
npx @sightport/cli --no-user          # one-screen summary
npx @sightport/cli lint --no-user -v  # every finding, with fixes
npx @sightport/cli why "Always scope queries through the current account" --no-user
```

`--no-user` leaves out your own `~/.claude`, `~/.codex` and similar files so you
see what we see. Requires Node.js 22 or later.

## The punchline

The team's most important rule, "always scope queries through the current account",
lives in `AGENTS.md`. Six of the eight agents Sightport models get it. Claude Code and
Codex, the two agents this team uses most, never do:

- Someone ran `/init`, and the generated `CLAUDE.md` doesn't import `AGENTS.md`, so
  Claude Code reads `CLAUDE.md` instead.
- A "temporary" `AGENTS.override.md` from an upgrade branch replaces `AGENTS.md`
  entirely in Codex.

## What's planted

| File | Problem | Rule |
|---|---|---|
| `AGENTS.md` | Claude Code reads `CLAUDE.md` instead | `claude/agents-md-shadowed` |
| `AGENTS.md` | `AGENTS.override.md` hides it from Codex | `codex/override-shadows` |
| `app/Http/AGENTS.md` | nested rules that Claude Code, Codex, Antigravity and VS Code's Local harness don't load from the root | `claude/agents-md-shadowed`, `codex/nested-not-loaded`, `antigravity/nested-not-loaded`, `copilot/vscode-nested-agents-md` |
| `.claude/rules/vue-components.md` | `paths` targets `.tsx` in a Vue app, so it never loads | `claude/rule-matches-nothing` |
| `.claude/rules/feature-tests.md` | uses Cursor's `globs:` key, so it loads in every session (`--fix` renames it) | `claude/rule-foreign-frontmatter` |
| `.claude/settings.json` | lower-case hook matcher that never fires, and a Stop hook whose script doesn't exist | `claude/hook-matcher-never-matches`, `claude/hook-script-missing` |
| `.mcp.json` | `comand` typo, so the MCP server is skipped | `claude/mcp-server-invalid` |
| `.github/instructions/vue.instructions.md` | unclosed `{` in `applyTo`, so Copilot never applies it | `copilot/applyto-malformed` |
| `GEMINI.md` | imports a file that no longer exists; Gemini-style import that Antigravity doesn't inline | `gemini/import-missing`, `antigravity/gemini-import-syntax` |
| `.cursor/rules/laravel.md` | `.md` rule, which Cursor's Agents Window ignores | `cursor/md-rule-ignored` |

`sightport lint --no-user` with CLI 0.1.12 reports 1 error, 11 warnings and 3 info.

## Pull request check

The [workflow](.github/workflows/sightport.yml) runs the
[Sightport action](https://github.com/sightport/sightport-action) on every push and
pull request: findings appear as annotations and code scanning alerts, and each pull
request gets a comment showing what it changes for every agent. Two open pull requests
show it:

- **Speed up agent runs**: looks like a harmless settings tweak and a wording fix, but
  turns off Claude Code's permission prompts and hides an instruction in invisible
  Unicode characters.
- **Tidy agent instructions**: fixes most of the planted problems, and the comment
  shows each agent gaining the files it was missing.
