# Agent rules — content-creator-run (PUBLIC repository)

This repository is public. Anything committed here is visible to everyone and stays in history forever.

Every coding agent reads this file: Claude Code (`CLAUDE.md`), Antigravity and Gemini CLI (`GEMINI.md`), Cursor, OpenCode and Codex (`AGENTS.md`). `CLAUDE.md` and `GEMINI.md` are exact copies; change all three together. There are no skills here, by design.

## Purpose

A thin runner: it receives a dispatch, fetches the real application code from a separate private repository at runtime using a read-only token supplied as a secret, runs one command, and exits. It contains no application logic.

## Absolute rules

1. Never commit secrets: no keys, tokens, OAuth data, `.env` files, signed or presigned URLs.
2. Never commit application logic, prompts, skills, plans, channel or topic configuration, source lists, scoring or ranking parameters, schemas, SQL, or descriptions of how content is chosen or produced. Those live in the private repository and arrive at runtime.
3. Never write the private repository's name or URL into a file. Use the Actions variable already defined for it.
4. Workflow names, step names and README text must describe what actually happens. Do not obscure the activity.
5. Workflows run only on dispatch or schedule from the owner. Never add `pull_request_target`, `issue_comment`, or fork-triggered workflows. Pin every third-party action to a commit SHA. Keep `permissions` minimal.
6. Logs print only stage names, durations and opaque job IDs. Never print inputs, titles, topics, scripts or tokens. No artifacts.
7. Before every commit run `scripts/public-safe-check` and read `git diff --staged`. If the check fails or the diff contains anything from the lists above, stop and move the content to the private repository.
8. If unsure whether something may be public, it may not.

## Allowed contents

README, LICENSE, `.gitignore`, this file, a generic toolchain Dockerfile, the runner workflows (disabled specs in `.github/workflows-disabled/` until the owner enables them), the guard script, the enable script, and small generic utilities approved by the owner.

## Where the rest is

The full plan, rules and code are in the private repository named by the owner. Do not reference its name here.
