---
paths: tests/**/*.php
---

# Feature tests

- Extend `Tests\TestCase` and use `RefreshDatabase`.
- Create the account and user with factories, then `actingAs($user)`.
- Assert Inertia responses with `assertInertia(fn ($page) => $page->component('Contacts/Index'))`.
