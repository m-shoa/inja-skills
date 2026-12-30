---
name: inja-packages
description: Rules for changing a reusable package - code meant to be installed in other projects, recognisable by its own pyproject.toml or setup.py or by being kept as a separate installable app (e.g. a folder under packages/) - whether it lives inside a host project or in its own repository. Use whenever the code, settings, migrations, templates, tests or docs of such a package are changed, or a change to it is planned, reviewed or discussed - including writing its plan or TODO.
---

# Inja Packages

A package runs in projects you cannot see. Change it as if every one of them will upgrade.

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

## Independence
- No imports, names, paths, data or assumptions from any host project, in code, tests or docs.
- Every setting has a safe default and is documented; a project that sets nothing keeps working.

## Names
- One prefix, the package's own name, on every name it puts in a shared space: distribution and import name, app or module label, database tables, settings and environment variables, URL namespace, template and static folders, template libraries, commands, loggers, cache and session keys.
- Generic names collide: two packages with the same command or template path means one silently wins.
- Choose the names before the first release; renaming later is a breaking change.

## Compatibility
- Public surface stays stable: functions and classes others import, URL names, template names and blocks, signals, settings names, management commands.
- A breaking change only with the user's decision, and with a deprecation path where possible.
- Support the minimum language and framework versions the package declares, not just the local ones.
- Dependencies: as few as possible, declared with version ranges.
- A rename of something released (package, model, table, setting) ships with an upgrade that needs only the usual upgrade step (such as running migrations): existing tables, rows and permission records are taken over, not recreated empty; an old setting name is still read, with a warning.

## Migrations
- Additive and reversible; safe on existing data in every install.
- Never edit a released migration.

## Layout and packaging
- Standard layout: the project root holds the build file, README, tests and test runner; the importable package is a folder inside it. When the package folder is itself the project root, every module there ships, so keep tests and runners in a folder that is not part of the package.
- Ship only what runs: code, templates, static files, translations and data. Tests, test settings, runners and planning notes stay out.
- Include data files with recursive patterns (such as `templates/**/*`), so files in new subfolders ship without editing the build file.
- Build the distribution and list its contents when the build file changes, when shipped files are added, moved or renamed, and before a release; edits inside existing files need no build.

## Docs and release
- Every behaviour or settings change is reflected in the README.
- The author's name and contact email are in the package metadata (e.g. `authors` in `pyproject.toml`) and in a short `## Author` section of the README, which also says where to report bugs and, privately, security problems. Take them from the existing metadata; if missing, ask the user, never guess or publish the git email unasked. If the package already sets `__author__`, set `__email__` next to it.
- Say in the report when the change needs a version bump; bump the version or write a changelog only when asked.

## Tests
- The package's tests run on their own, without any host project.

## Reviewing a package
When asked to review or improve a package, check at least:
- Imports, templates, static files, URLs, roles or data taken from any host project.
- Hardcoded UI language (use the framework's translation system and ship the translations).
- URL namespace, base template and template blocks that a host can override without settings.
- The user model and permission checks (the framework's configurable user model and standard permissions).
- Settings: one namespaced setting with safe defaults, validated at startup (unknown keys, wrong types).
- Names: one package prefix on every shared name (see Names).
- Packaging: templates, static, translations and data files included, also in subfolders; no tests or runners shipped (checked by building it); declared language and framework versions match the code.
- Author contact: name and email in the metadata and the README, the same in both.
- Standalone tests with their own settings and runner, and a README that is short but complete, with upgrade steps for breaking changes.
Also propose what is missing for the package to be complete, as separate items.
