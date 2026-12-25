---
name: inja-coding-style
description: The user's general rules for writing or changing code in any project or language - match the existing style, make the smallest change, add no extra helpers or files, reuse what exists, write short English comments and docstrings (full form for APIs others use), stay inside the task, leave installed package code alone, respect the target runtime and basic security. Use whenever code is planned, written, edited or reviewed, including writing an implementation plan.
---

# Inja Coding Style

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

## Style
- Match the existing code: structure, naming, patterns, templates and scripts. Read the neighbouring code, or the reference file the plan names, and copy its patterns.
- Make the smallest change that fits. No extra functions, helpers, abstractions or files.
- Reuse what exists first: constants, validation, endpoints, templates, utilities.
- User-facing messages: in the product's language, clear, and saying what to do next.
- Use no syntax or library API newer than the project's target runtime (from its config, e.g. `requires-python`).

## Comments and docstrings
- In English, short, using the language's usual form (Python docstrings, JSDoc, ...). Follow the project's own format if it has one.
- Comments only where the reason is not obvious from the code.
- Public classes and functions, and methods with non-obvious logic, get a docstring: one line on what it does or returns. Add lines only for what the signature does not tell: side effects, errors the caller must handle, units, special return values. Plain framework overrides (`Meta`, `__str__`, a standard `get_queryset`) and trivial private helpers need none.
- Code others use without reading it (a package's public API, a module other apps import) gets the full form: arguments, return value, raised errors.
- API endpoints document their request parameters, response shape, status codes and required permission.
- Code created or changed in the task gets its docstring added or corrected; untouched code is left as it is.

## Scope
- Change only what the task needs: no refactors, cleanups or "while I'm here" fixes, even when the code looks wrong. Report such findings instead.
- If the task cannot be done without changing something outside it, stop and ask.
- Never edit installed, vendored or third-party package code from a project that uses it; report the problem so it is fixed in the package itself. A package kept inside the project is changed only when the task is about that package.

## Security
- Check permissions and object ownership on the server, never only in the UI.
- Accept only an explicit allow-list of writable fields.
- No string-built queries; use the ORM or parameterized queries.
- Set timeouts on every external call (HTTP, SMS, payment, etc.).
- No secrets, tokens or personal data in code, logs or error messages.

## Tooling
- If the project configures a formatter or linter, run it on the changed files only. If it does not, do not add one.
