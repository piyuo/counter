#!/bin/sh

script_dir=$(dirname "$0") || exit 1
CDPATH= cd "$script_dir/.." || exit 1

log=$(mktemp) || exit 1
trap 'rm -f -- "$log"' EXIT
trap 'exit 1' HUP INT TERM

# Attempt both checks so analysis failures do not hide test failures.
status=0
check() {
    name=$1
    shift
    if ! "$@" >"$log" 2>&1; then
        status=1
        printf '%s failed\n' "$name" >&2
        cat "$log" >&2
    fi
}

check analysis dart run melos run analyze
check tests dart run melos run test
if [ "$status" -eq 0 ]; then
    printf 'Checks passed (analysis, tests).\n'
fi
exit "$status"
