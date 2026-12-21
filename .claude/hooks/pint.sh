#!/usr/bin/env bash
# Format PHP files Claude edits.
file=$(jq -r '.tool_input.file_path // empty')
[[ "$file" == *.php ]] && vendor/bin/pint --quiet "$file"
exit 0
