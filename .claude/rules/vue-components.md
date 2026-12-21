---
paths:
  - "resources/js/**/*.tsx"
---

# Vue components

- Options API only (`export default { components, props, data() }`), matching the existing pages.
- Use the shared inputs in `resources/js/Shared` (`TextInput`, `SelectInput`, `LoadingButton`).
- Forms use `this.$inertia.form()` / `useForm` and show `form.errors` under each field.
- Every page sets `layout: Layout` and a `<Head title="...">`.
