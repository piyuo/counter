#!/bin/bash
# Usage: cleanup.sh <pr-number> [task-owned-worktree]
set -o pipefail
command_name=cleanup.sh
source "$(dirname -- "${BASH_SOURCE[0]}")/review-worktree.sh" ||
    { printf 'BLOCKED: cannot load review worktree helpers\n' >&2; exit 1; }

setup "$@"
read_pr
[[ "$state" == MERGED ]] || blocked "PR #$pr must be merged"
[[ "$issue" =~ ^[1-9][0-9]*$ ]] || blocked "PR #$pr must close one linked issue"
run "cannot verify issue #$issue" gh issue view "$issue" --repo "$repo" --json state --jq '.state'
[[ "$(cat "$scratch/output")" == CLOSED ]] || blocked "issue #$issue must be closed"

require_clean "$primary"
find_issue_worktree
run "cannot fetch origin" git fetch --quiet origin
main_head=$(ref_sha refs/remotes/origin/main) || blocked "origin/main is unavailable"
local_main=$(ref_sha refs/heads/main) || blocked "local main is unavailable"
run "local main cannot fast-forward to origin/main" git merge-base --is-ancestor "$local_main" "$main_head"

if issue_head=$(ref_sha "refs/heads/$branch"); then
    # git cherry omits merge commits. Keep any that main does not contain.
    run "cannot inspect branch merges" git rev-list --merges "$main_head..$issue_head"
    [[ ! -s "$scratch/output" ]] || blocked "$branch contains merge commits absent from main"
    run "cannot compare $branch with main" git cherry "$main_head" "$issue_head"
    if grep -q '^+' "$scratch/output"; then
        blocked "$branch contains commits with no patch equivalent in main"
    fi
fi

check_ignored_collision "$main_head"
if [[ "$local_main" != "$main_head" ]]; then
    check_ignored_collision "$local_main"
fi
run "cannot switch to main in $primary" git switch --no-overwrite-ignore main
run "cannot fast-forward main in $primary" git merge --ff-only --no-overwrite-ignore "$main_head"
[[ "$(checkout_branch)" == main && "$(ref_sha HEAD)" == "$(ref_sha refs/remotes/origin/main)" ]] ||
    blocked "maintainer checkout main is out of sync with origin/main"
release_owned "${issue_head:-}"
if [[ -n "${issue_head:-}" ]]; then
    [[ "$(ref_sha "refs/heads/$branch")" == "$issue_head" ]] ||
        blocked "$branch changed during cleanup"
    # A successful rebase merge may leave the original commit IDs out of main.
    if ! git branch -d -- "$branch" >"$scratch/output" 2>&1; then
        run "cannot delete completed branch $branch" git branch -D -- "$branch"
    fi
fi
printf 'Merged PR: #%s %s\nClosed issue: #%s\n' "$pr" "$url" "$issue"
report_checkout
