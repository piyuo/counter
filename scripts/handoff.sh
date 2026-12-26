#!/bin/bash
# Usage: handoff.sh <pr-number> [task-owned-worktree]
set -o pipefail
command_name=handoff.sh
source "$(dirname -- "${BASH_SOURCE[0]}")/review-worktree.sh" ||
    { printf 'BLOCKED: cannot load review worktree helpers\n' >&2; exit 1; }

setup "$@"
read_pr
[[ "$state" == OPEN && "$draft" == false ]] || blocked "PR #$pr must be open and ready"
expected_head=$head
expected_branch=$branch

# Check the worktrees before waiting. Recheck them before any checkout change.
require_clean "$primary"
find_issue_worktree
if ! gh pr checks "$pr" --repo "$repo" --watch --fail-fast >"$scratch/checks" 2>&1; then
    failures=$(awk -F '\t' '$2 == "fail" || $2 == "cancel" { print $1 " " $3 }' "$scratch/checks" | sort -u | paste -sd '|' -)
    diagnostic=${failures:-$(last_diagnostic "$scratch/checks")}
    blocked "PR #$pr checks failed${diagnostic:+: $diagnostic}"
fi

read_pr
[[ "$state" == OPEN && "$draft" == false && "$head" == "$expected_head" &&
    "$branch" == "$expected_branch" ]] || blocked "PR #$pr changed while waiting for checks"
run "cannot fetch origin" git fetch --quiet origin
[[ "$(ref_sha "refs/remotes/origin/$branch")" == "$head" ]] ||
    blocked "origin/$branch does not match PR head $head"
if local_head=$(ref_sha "refs/heads/$branch"); then
    run "local $branch cannot fast-forward to $head" git merge-base --is-ancestor "$local_head" "$head"
fi
require_clean "$primary"
check_ignored_collision "$head"
if [[ -n "${local_head:-}" && "$local_head" != "$head" ]]; then
    check_ignored_collision "$local_head"
fi
find_issue_worktree
release_owned "${local_head:-}"
if [[ -n "${local_head:-}" ]]; then
    run "cannot switch to $branch in $primary" git switch --no-overwrite-ignore "$branch"
else
    run "cannot track origin/$branch in $primary" git switch --no-overwrite-ignore --track "origin/$branch"
fi
run "cannot fast-forward $branch in $primary" git merge --ff-only --no-overwrite-ignore "$head"
[[ "$(checkout_branch)" == "$branch" && "$(ref_sha HEAD)" == "$head" ]] ||
    blocked "maintainer checkout does not match $branch at $head"

read_pr
[[ "$state" == OPEN && "$draft" == false && "$head" == "$expected_head" &&
    "$branch" == "$expected_branch" ]] || blocked "PR #$pr changed during handoff"
printf 'PR: #%s %s\nHead SHA: %s\n' "$pr" "$url" "$head"
report_checkout
