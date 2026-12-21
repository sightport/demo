#!/usr/bin/env bash
# When Claude finishes, run the feature tests and hand any failures back to it.
# Skip if this stop was already caused by the hook, so it can't loop forever.
[ "$(jq -r '.stop_hook_active')" = "true" ] && exit 0
php artisan test tests/Feature >&2 || exit 2
