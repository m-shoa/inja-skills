---
name: inja-task-execute
description: Phase 2 (execution) of the user's two-phase task process. Use when the user gives the start command for a planned task (e.g. «شروع کن», «انجام بده», "start", "go ahead", "implement it") or asks to continue a task from its TODO.md - follow the approved plan step by step, tick each step, commit each finished step, and finish with a short report.
---

# Inja Task Execute

Carry out an approved plan from a `TODO.md`, in order, without re-planning.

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

## Before starting
- Read the TODO index and the task's section. Continue from the first unticked step.
- The TODO section is enough to start; earlier conversation is not needed. If this conversation already holds another task, suggest `/clear` before starting.
- Start only if the status is ✅ (or 🔨 when resuming) and Open questions is empty. Otherwise stop and say why.
- Work only on the development branch (`dev` unless the project says otherwise). On any other branch, stop and ask.
- Set the status to 🔨.

## While working
- Change only the plan's target files, `TODO.md` files and the language file above. Install nothing the plan does not name.
- Do not ask about what the plan already decides.

| Situation | Action |
|---|---|
| Plan is silent on a technical detail | Follow the project's conventions and the reference file; continue |
| Plan is silent on business logic or a user-facing message | Stop |
| Code contradicts the plan (file, symbol or behaviour differs) | Stop |
| User changes the task midway | Update the plan with them; continue after approval |

- Stop means: mark the step ⛔ with the reason in Notes, set the status to ⛔, report. Never commit a half-done step.
- Anything found outside the task: do not fix it; add a 📝 section to the TODO it belongs to and mention it in the report.

## Each step
1. Write the code and its tests; run the related tests.
2. Run the project's configured formatter and linter on the changed files, if it has any. Do not add one.
3. Review the diff, tick the step.
4. Run the whole test suite and the project's checks before every commit, at the lowest verbosity: never print passing tests; on failure, list the failing tests first, then read each error on its own. If they fail, do not commit; fix it within the task or stop.
5. Commit that step on its own, with only its files. Never push.

If the plan's steps are in groups, finish one group, report only that group briefly, and wait for the user before the next one, unless they asked to run them all.

## Splitting work between agents
Work alone by default: each extra agent starts with no context and costs tokens. Split only when the tool supports agents and at least two parts are large and independent.

| Good to split | Keep in one agent |
|---|---|
| Searching or reading separate areas of a large codebase | Steps that need each other's result |
| Steps with different files and an interface the plan already fixes | Edits to the same file, migrations, dependencies or shared settings |
| An independent review of the finished diff | Small steps, quicker to do than to explain |

- Before the first split, tell the user the parts and the number of agents, and wait for approval.
- Give each agent everything it needs: the goal, the plan section's path, the files it may change, the contracts, the related tests and what to report back. It does not see this conversation.
- No two agents change the same file. If they write at the same time, give each its own worktree when possible.
- Agents do not commit, edit `TODO.md` or start other agents. The main agent does the first two.
- An agent's report is not proof: the main agent reads the diff, resolves conflicts and runs the whole test suite, then ticks and commits each step on its own.
- If an agent fails or meets something the plan does not decide, the normal Stop rules apply.

## Finishing
- All steps ticked, status 🧪, short notes (migrations, limits, what is not covered). The user sets ✔️ after their own test.
- Write a changelog or release notes only when asked, in the format and version given.
- Report in the `chat` language, leaving out empty parts:
  - **Changes:** one line per file, with a link.
  - **Tests:** new tests and the full-suite result, one line.
  - **Commits:** hashes.
  - **Server:** migrations or commands.
  - **Open / outside the task:** with the TODO it was noted in.
- Be honest about failures and skipped steps.
- End with one line suggesting a fresh session (`/clear`) for the next task: the TODO holds everything needed to resume, and a long conversation makes every later call costlier.
