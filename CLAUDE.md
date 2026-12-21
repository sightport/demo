# CLAUDE.md

@AGENTS.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Common commands

- `composer install && npm ci` to install
- `php artisan serve` and `npm run dev` to run locally
- `php artisan test` to run the test suite
- `npm run build` to build assets (client and SSR)

## Architecture

Laravel 11 back end with an Inertia.js + Vue 3 front end. Controllers in
`app/Http/Controllers` render pages from `resources/js/Pages`. Models
(`Account`, `User`, `Organization`, `Contact`) live in `app/Models`.

Seed demo data with `php artisan migrate:fresh --seed` (login: johndoe@example.com / secret).
