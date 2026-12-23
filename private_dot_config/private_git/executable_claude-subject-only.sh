#!/bin/sh
# commit-msg hook: keep only the subject line of commits made by Claude Code.
[ "$CLAUDECODE" = 1 ] || exit 0

subject=$(awk 'NF && !/^#([ \t]|$)/ { print; exit }' "$1")
[ -n "$subject" ] || exit 0
printf '%s\n' "$subject" > "$1"
