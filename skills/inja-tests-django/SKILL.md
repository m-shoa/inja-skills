---
name: inja-tests-django
description: Django-specific test layout, settings and commands. Use whenever planning, writing, organizing or running tests in a Django project, including the test steps of a plan - a tests/ package per app, files split per model and layer, a shared base TestCase, a test settings module, and manage.py test - alongside the general testing rules.
---

# Inja Tests Django

## Structure
- Every app and package has a `tests/` package (`tests/__init__.py`), never a single `tests.py`.
- Files per model and layer: `test_<model>_models.py`, `test_<model>_forms.py`, `test_<model>_views.py`, ...
- Shared data and helpers in `tests/base.py`: a `TestCase` subclass with `setUpTestData` and small helpers (`create_<model>(...)`, `form(...)`). Other apps may import it.
- Test classes per feature (e.g. `VehicleDuplicatePlateTests`), each test with a one-line docstring.

## Settings and runner
- The project has a test settings module that `manage.py` selects for `test`. It removes middleware that blocks tests (setup wizards, license checks), silences INFO logging and uses a fast password hasher.
- With no labels the runner runs the apps plus every local package under its installed name, so models are not imported twice.
- A new app or package gets its `tests/` package; a new package also goes into the runner's default labels.
- A package with its own test project keeps its own tests and runner.

## Django cases
- Views: status code, redirect target, message, and the rendered text.
- Access with the test client: logged out, no permission, another owner's object by id.
- POST-only actions reject GET; forms ignore fields outside `fields`.
- Use `assertNumQueries` where a list view could fall into N+1.

## Commands
Use the project's virtualenv interpreter. `-v 0` prints no passing tests and no database messages: only the summary and the failures.
- Related tests: `python manage.py test <app>.tests.<module> --keepdb -v 0`
- Before every commit and before reporting: `python manage.py test --keepdb -v 0` and `python manage.py check`.
- On failure, list the failing tests first: `python manage.py test --keepdb -v 0 2>&1 | grep -E "^(FAIL|ERROR):"`, then rerun or read each one on its own.
- `--keepdb` reuses the test database instead of rebuilding it each run. Run once without it when migrations were added, edited or removed in the task, or when errors look schema-related (missing table or column).
