---
name: inja-coding-style-django
description: Django-specific coding rules. Use whenever planning, writing or changing code in a Django project, including writing an implementation plan - models, forms, views, URLs, templates, admin, settings, signals or migrations - alongside the general coding style rules.
---

# Inja Coding Style Django

## Python
- PEP 8 and Django's coding style. Imports grouped: standard library, third-party, Django, local.

## Models and migrations
- Keep choices and limits as model constants and reuse them in forms and views.
- Create migrations with `makemigrations`; never edit a migration that has been applied anywhere. Note what must run on the server.

## Forms and validation
- Validation lives in the form (`clean()` / `clean_<field>()`), not in views.
- `ModelForm` lists `fields` explicitly; never `__all__` or `exclude`.

## Views
- Every view requires login and the right permission unless it is meant to be public.
- Fetch objects through a queryset limited to what the user may access (`get_object_or_404(<scoped queryset>, pk=...)`), not by id alone.
- State changes only on POST, with CSRF; never `csrf_exempt`.
- Wrap multi-write operations in `transaction.atomic()`; use `select_for_update()` where concurrent requests can corrupt totals, balances or counters.
- Avoid N+1 queries with `select_related` / `prefetch_related`.
- Feedback through the messages framework, in the product's language.

## Templates
- Rely on autoescaping; never `|safe` or `mark_safe` on user data.

## Settings
- A new setting is read with a default (`getattr(settings, "X", default)`); secrets come from the environment, never from code.
