# app/Http

- Every controller action must authorise through the current account. Look records up with
  `Auth::user()->account->organizations()->findOrFail($id)`, not route model binding on its own.
- Redirect back with a flash message: `Redirect::back()->with('success', 'Contact updated.')`.
- Keep request validation inline unless a rule set is reused; then add a Form Request under `Requests/`.
- Middleware changes need a test in `tests/Feature`.
