---
name: inja-token-saver
description: Use in every session that runs shell commands, file reads, searches, git or database queries - from the first command, not only when output is large. Minimize token usage and visible noise from shell commands, file reads, code searches, git, database queries and test runs during coding and debugging. Use whenever searching a codebase, reading files, running commands or tests, checking git, querying the database, or inspecting logs.
---

# Inja Token Saver

The user sees every command and its output. Keep inputs targeted and outputs short.

## General
- Read, edit and write files with the dedicated file tools, not `cat`, `sed`, `head` or heredocs. Use the shell only for what has no dedicated tool: tests, project commands, git, migrations.
- Run only what decides the next step. No exploratory checks, no re-verifying an edit that succeeded.
- Do not re-read a file already read or edited in the conversation, or repeat a command without reason.
- Use quiet flags.

## Fewer calls
Every call resends the whole conversation, so the number of calls often costs more than their output.
- Gather what the next decision needs in one call (or parallel calls in one turn): several searches, `git status` with `git log`, a few short file sections, instead of one probe at a time.
- Keep apart: a command that changes state (write, migrate, commit) from the reads that decide it; a long run (test suite, build) from other commands; steps where a failure must stop the next, chained with `&&`, never `;`.
- Label each part of a batched output and cap it, so one call does not flood the conversation.
- Use what the conversation already shows; do not re-check settled facts.

## Searching
- List matching paths first (`rg -l`), then print lines.
- Cap line matches at about 20 (`| head -n 20`).
- Exclude virtualenvs, `node_modules`, caches, migrations and vendored static libraries. Exclude tests only when unrelated.

## Reading files
- For files over ~120 lines, read only the target function or 30-50 lines around the match.

## Git
- Start with `git status --short` and `git diff --stat`; read the full diff only for files that matter.

## Database
- Use `LIMIT` or `count()`; print only the needed fields.

## Tests and logs
- Run targeted tests while working; the whole suite before every commit and before reporting.
- Tests at the lowest verbosity: never print passing tests. On failure, list the failing test names first, then read each error on its own.
- Other long output (builds, logs): filter for error lines first, or `tail -n 40`; expand only if the cause is missing.
