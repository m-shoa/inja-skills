---
name: inja-tests
description: What to test and how to run tests, in any project or language. Use whenever a task is implemented, a bug is fixed, or tests are planned, written, reviewed or run, including the test steps of a plan - every change ships permanent tests that cover the valid path and also try to break the code with duplicate, invalid, unsafe or unauthorized input, wrong states and failing dependencies.
---

# Inja Tests

Every change ships with tests that stay in the repo.

## What to cover
- The valid path.
- Then try to break it, where it applies:
  - **Duplicates:** existing unique values, a form submitted twice, a repeated request.
  - **Bad and boundary input:** empty, too long, zero or negative, wrong format, other digit sets or encodings.
  - **Unsafe input:** markup or script in text fields, fields that are not on the form.
  - **Access:** anonymous user, user without permission, another owner's object reached by changing an id.
  - **Wrong state:** acting on a closed, finalized, expired or deleted object.
  - **Dependency failure:** external service down, slow or returning an error.
- Every case agreed with the user during planning.
- A bug fix starts with a test that reproduces the bug.

## How
- Group tests per feature, with a one-line description per test of the expected behaviour.
- Assert the outcome the user sees (status, message, rendered text), not only internal state.

## Running
- While working: only the tests related to the change.
- Before every commit, and before reporting: the whole suite and the project's checks.
- Never print passing tests. Run at the lowest verbosity so a green run shows only the summary line.
- On failure, first list only the names of the failing tests, then read each failure's error separately and only as far as needed. Never cut the output with a fixed tail that can hide failures.
- Report one line for the result (count, passed or how many failed), plus the failing tests with a short cause each.
- Reuse the test database between runs when the framework allows it; rebuild it when the schema changed or errors look schema-related.
- A failing test outside the task is not fixed: report it.
