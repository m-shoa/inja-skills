---
name: inja-task-plan
description: Phase 1 (planning, read-only) of the user's two-phase task process. Use whenever the user gives a new task, feature, bug fix, change request or TODO item, or asks to revise or discuss a plan, or asks to review, assess or discuss a project, module, package or design before deciding what to change - before any code is written - read the code, ask the open questions, and write a resumable plan into the TODO.md of the app, package or module the task belongs to. Not for carrying out an approved plan.
---

# Inja Task Plan

Planning only. No code is written in this phase, even if the user does not say so.

## Language: check this first
Before any other work, read `~/.config/inja-skills/inja-language.md`. It holds the user's choices, one `key: language` per line:

| Key | Used for |
|---|---|
| `chat` | replies, questions and reports |
| `todo` | the prose of `TODO.md` files |
| `readme` | READMEs |

- **File or a key missing or empty:** stop and ask the user for the missing choices, in the language of their message. Suggest that language for `chat` and `todo`, and English for the README of a public project. Save the answers in the file, creating it if needed (allowed in every phase), then continue.
- **All keys set:** do not ask again; just follow them.
- **Cannot ask or cannot save:** use the suggested languages and say so.
- The user's explicit request comes first, then the project's own instructions, then this file. When the user wants to change a saved choice, update the file.
- An existing `TODO.md` or README keeps its own language unless the user asks to translate it.

## Rules
- Read-only: do not change code, tests, migrations, settings or dependencies. The only files written are `TODO.md` files and the language file above.
- Reply in the `chat` language. Replies are short but self-explanatory: every point is understandable without opening the code; explain identifiers or avoid them. Full details go in the TODO.
- For a bug or an "improve X" task, find the root cause first, with real data where available (database counts, logs), and explain the problem in plain words before proposing a fix.
- Every finding or question states: what goes wrong (plain words), a concrete example or scenario, where (file:line), the options with their trade-offs, and the recommendation. When business logic is unclear, ask; do not guess.
- When a tool normally covers something (linter, framework feature) but does not in this case, say why.
- Technical details covered by the project's conventions (naming, imports, structure) need no question; decide them from the code.

## Process
1. Read the related code. Pick one existing file as the reference for each kind of change.
2. Write a draft section in the TODO, with its open questions, status 📝.
3. Show a short summary and the questions (for a grouped task, only the current group's), then wait. Record every answer in the section.
4. Set ✅ only when the user approves and no open question is left. The plan is then locked: later changes go through this phase again.
5. Large tasks (many independent findings): number the items, group them, and follow the section below; each group gets its own Steps before any code.
6. Each item holds only its final decision: rewrite it in place when an answer changes it, never append. Before showing the plan, reread the whole section for contradictions and stale text.
7. The section must be executable by a new session with no chat history: a short start guide, exact reference paths, exact test commands, and every setting or contract written out.
8. After approval, suggest running the task in a fresh session (`/clear`), since the section is self-contained. When the user brings up an unrelated task mid-conversation, record it as 📝 and suggest a fresh session for it.

## Large tasks: one group at a time
Once the work has two or more groups, every later stage (analysis, questions, decisions, approval) covers one group per message. Headings for all the groups in one long message do not count.

1. First message: only the list of groups, one line each with its number of items, and a suggested order. Save it in the TODO, then wait for the user to agree on the order.
2. Then take the current group alone: its findings, suggestions and questions. Say where we are (e.g. "Group 3 of 10") and stop there.
3. Record the answers in the TODO and mark the group's state. Move on when the group is settled or the user says to skip it; a skipped group stays open in the list.
4. Something that belongs to another group: note it under that group in the TODO and bring it up there. If a decision affects several groups, ask it once, in the first group that needs it.
5. A group too long for one short message is split into smaller parts.

Show several groups together only when the user asks for it.

## TODO.md files
- Location: the folder of the app, package or module the task belongs to. A task spanning several goes in the main one, with a one-line pointer in the others.
- Top of the file: an index, one line per task: `- <status> <title> — <date>`. A new session reads the index first and opens only unfinished sections.
- Each task gets a new section. Never rewrite another task's section; if a new task changes an old decision, say so in its Decisions with a reference to the old task.
- A ✔️ done task is shortened to a few lines (what changed, commits, server notes) and moved under `## Archive` at the end of the file. Nothing is deleted.
- Anything found outside the task (bug, risk, improvement) is not planned into it: add a 📝 section to the TODO it belongs to (what, file and line, why it matters, suggested fix).

## Section template
Prose in the `todo` language; section headings and status labels stay in English as below; file paths, identifiers and commands as they are in the code; user-facing messages written out word for word. Write `—` for a section that does not apply.

```markdown
## <Task title> — <date>
**Status:** 📝 waiting for review | ✅ approved | 🔨 in progress | ⛔ blocked | 🧪 implemented, waiting for test | ✔️ done

### Goal
What the user asked and why, in their terms.

### Decisions
Answers, agreed rules, what is out of scope. Only task-specific limits (e.g. "no migration", "public API unchanged").

### Open questions
1. ...

### Targets
- `<path>` › `<function/class>`: create | edit. Reference: `<path>`.
- Runtime target: <language/framework versions>, read from the project's config (e.g. `requires-python`, requirements); ask once if not found.

### Contracts
Inputs and allowed fields, outputs (status, redirect, response), each error and its exact message.

### Business rules
Preconditions, postconditions, allowed state changes, duplicate or concurrent requests, what must be atomic.

### Security
Server-side permission and object-ownership checks, allow-listed writable fields, no raw unparameterized queries, timeouts on external calls, no secrets or personal data in logs or errors.

### Steps
- [ ] 1. <file/area>: what changes and how, enough to do it with no chat history
- [ ] N. Tests: files and cases (valid path, bad and boundary input, unauthorized access, duplicate request or dependency failure)

### Server / deploy notes
Migrations or commands to run on the server.

### Notes
Findings, limits, blockers.
```
