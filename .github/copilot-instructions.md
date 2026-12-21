# Copilot instructions for Ping CRM

Laravel 11 + Inertia.js + Vue 3 (Options API). Read `AGENTS.md` for the full rules; the short version:

- Scope every query through `Auth::user()->account`.
- Return `Inertia::render()` with only the fields the page needs.
- Run `php artisan test` before proposing a change.
