---
description: Laravel back-end conventions for Ping CRM
globs: app/**/*.php
alwaysApply: false
---

- Scope queries through `Auth::user()->account`.
- Controllers return `Inertia::render()`; no JSON APIs unless asked.
- Use `Redirect::back()->with('success', ...)` after writes.
