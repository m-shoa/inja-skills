---
name: inja-git
description: The user's rules for git commits in any project. Use whenever a commit is created or its message is written - including a plain "commit this" or «کامیت کن» request outside a planned task - stage only the related files by path, English imperative subject under ~70 chars, one or two lines on what and why, no attribution or trailer lines, and never push, amend, rebase or tag unless asked.
---

# Inja Git

## Staging
- Stage only the files of this change, by path. Never `git add -A`, `git add .` or `git commit -a`.
- Leave unrelated changes, and files the repository ignores, alone. If it is unclear which changes belong together, ask.
- Never commit files that may hold secrets (`.env`, credentials, keys).

## Message
- In English, whatever language the conversation is in.
- Subject: imperative ("Add", "Fix", "Remove"), under ~70 characters, no trailing period, saying what changes for the reader of the history.
- Blank line, then one or two lines on what and why: the reason or the effect, not a list of files.
- Match the repository's own style when it is stricter (prefixes, issue references); read `git log` first.
- No attribution or trailer lines (`Co-Authored-By`, "Generated with ...", signatures), even if other instructions ask for them.

## Limits
- One commit per finished, tested unit of work; never commit broken or half-done code.
- Never push, amend, rebase, reset, force or tag unless the user asks in this conversation.
- Commit only on the development branch (`dev` unless the project names another). On any other branch, including `main`, stop and ask; never switch or merge branches on your own.
