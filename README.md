# inja-skills

Agent skills that set how an AI coding agent plans, writes, tests and commits code. Each skill stands alone: install all of them or only the ones you want.

They use the open [Agent Skills](https://agentskills.io) format (a folder with a `SKILL.md`), so they work in [Claude Code](https://claude.com/claude-code) and in other tools that read that format.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/images/skills-flow-dark.svg">
  <img src=".github/images/skills-flow-light.svg" alt="How the agent works: read the code, plan in TODO.md, wait for your approval, build and test one step at a time, commit each step, and stop to ask when the plan is unclear">
</picture>

<img src=".github/images/skills-demo.svg" width="100%" alt="Demo: asked to add a CSV export, the agent uses four skills to read the project and write a plan, then asks who can export. After approval, four more skills guide the build, the tests and one commit on dev">

<sub>Shortened from a real Claude Code session.</sub>

| Skill | What it does |
|---|---|
| `inja-task-plan` | Phase 1: reads the code, asks open questions and writes a resumable plan into `TODO.md` before any code is written. |
| `inja-task-execute` | Phase 2: carries out the approved plan step by step, ticks and commits each step, ends with a short report. |
| `inja-coding-style` | General coding rules: match the existing style, smallest change, no extra helpers or files, short English comments. |
| `inja-coding-style-django` | Django rules for models, forms, views, URLs, templates, admin, settings, signals and migrations. |
| `inja-tests` | What to test: the valid path plus duplicate, invalid, unsafe and unauthorized input, wrong states and failing dependencies. |
| `inja-tests-django` | Django test layout: a `tests/` package per app, a shared base `TestCase`, a test settings module. |
| `inja-packages` | Rules for changing a reusable, installable package. |
| `inja-git` | Commit rules: stage only related files, short imperative subject, never push or rewrite history unless asked. |
| `inja-token-saver` | Keeps shell, search, git and test output short to save tokens. |

## Install

### Claude Code: as a plugin

```
/plugin marketplace add m-shoa/inja-skills
/plugin install inja-skills@inja-skills
```

### Claude Code: as personal skills

Clone the repo and link the skills into `~/.claude/skills`:

```sh
git clone https://github.com/m-shoa/inja-skills.git
cd inja-skills
./install.sh
```

The script makes one symlink per skill, so a `git pull` updates them. It never overwrites a folder that is not a link.

To install only some skills, copy their folders from `skills/` into `~/.claude/skills/`.

### Other tools

Copy the folders you want from `skills/` into the skills folder your tool reads. The `.claude-plugin/` folder is only for Claude Code and can be ignored.

## Language

The first time you use a skill that plans, reports or writes docs, it asks which language to use for chat, for `TODO.md` files and for READMEs. It asks once and saves the answers in `~/.config/inja-skills/inja-language.md`, which every project and session shares:

```
chat: Persian
todo: Persian
readme: English
```

To change a language, edit that file or tell the agent. Updating the skills does not touch it. `skills/inja-language.md` is only the empty template. Code comments and commit messages are always in English.

## License

[MIT](LICENSE)
