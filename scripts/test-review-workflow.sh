#!/bin/bash
# Exercise Git operations against isolated local repositories and a stub GitHub CLI.
set -euo pipefail
scripts=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
tmp=$(mktemp -d)
tmp=$(cd -- "$tmp" && pwd -P)
trap 'rm -rf -- "$tmp"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
export PATH="$tmp/bin:$PATH"
export CALLS="$tmp/calls"
branch=31-workflow
origin=https://github.com/test/project.git
mkdir "$tmp/bin"
cat >"$tmp/bin/gh" <<'STUB'
#!/bin/sh
printf '%s\n' "$*" >>"$CALLS"
case "$1 $2" in
    "pr view")
        printf 'https://github.com/test/project/pull/7\t%s\tmain\t31-workflow\t%s\t%s\tfalse\t31\n' \
            "$PR_STATE" "$PR_HEAD" "$PR_DRAFT"
        ;;
    "pr checks")
        [ "$6 $7" = "--watch --fail-fast" ] || exit 99
        printf 'Application checks\t%s\t%s\n' "$CHECKS" 'https://github.com/test/project/actions/runs/1'
        [ "$CHECKS" = pass ]
        ;;
    "api graphql")
        [ "$4 $5 $6 $7 $8" = 'github.com -f owner=test -f name=project' ] || exit 99
        printf '%s\n' '31-workflow'
        ;;
    "issue view")
        case "$7" in
            state) printf '%s\n' "$ISSUE_STATE" ;;
            labels) printf '%s\n' 'needs-triage' ;;
            *) exit 99 ;;
        esac
        ;;
    "issue edit") ;;

    *) exit 99 ;;
esac
STUB
chmod +x "$tmp/bin/gh"

fixture() {
    local root="$tmp/$1"
    primary="$root/maintainer checkout"
    task="$root/task checkout"
    mkdir -p "$primary"
    git init -q --bare -b main "$root/origin.git"
    git init -q -b main "$primary"
    cd "$primary"
    git config user.name Workflow
    git config user.email workflow@example.test
    git remote add origin "$origin"
    git config "url.$root/origin.git.insteadOf" "$origin"
    printf '*.local\n' >.gitignore
    git add .gitignore
    git commit -qm base
    base=$(git rev-parse HEAD)
    git push -qu origin main
    git worktree add -qb "$branch" "$task" main
    printf 'change\n' >"$task/change.txt"
    git -C "$task" add change.txt
    git -C "$task" commit -qm change
    git -C "$task" push -qu origin "$branch"
    PR_HEAD=$(git -C "$task" rev-parse HEAD)
    export PR_HEAD PR_STATE=OPEN PR_DRAFT=false CHECKS=pass ISSUE_STATE=CLOSED
    : >"$CALLS"
}

run() {
    if ! "$scripts/$@" >"$tmp/out" 2>"$tmp/err"; then
        cat "$tmp/out" "$tmp/err" >&2
        exit 1
    fi
    [[ ! -s "$tmp/err" ]]
}

blocked() {
    local reason=$1 status=0
    shift
    "$scripts/$@" >"$tmp/out" 2>"$tmp/err" || status=$?
    if [[ "$status" != 1 || -s "$tmp/out" ]] || ! grep -Fq "BLOCKED: $reason" "$tmp/err"; then
        printf 'Expected BLOCKED: %s, got exit %s\n' "$reason" "$status" >&2
        cat "$tmp/out" "$tmp/err" >&2
        exit 1
    fi
}

rebase_merge() {
    git commit -qm 'advance main' --allow-empty
    git cherry-pick "$PR_HEAD" >/dev/null
    git push -q origin main
    git reset -q --hard "$base"
    export PR_STATE=MERGED
}

fixture handoff
printf important >keep.local
blocked 'confirm ownership' handoff.sh 7
for kind in staged unstaged untracked; do
    case "$kind" in
        staged) printf important >"$task/change.txt"; git -C "$task" add change.txt ;;
        unstaged) printf important >"$task/change.txt" ;;
        untracked) printf important >"$task/untracked" ;;
    esac
    blocked 'preserve local files' handoff.sh 7 "$task"
    case "$kind" in
        staged|unstaged)
            [[ "$(cat "$task/change.txt")" == important ]]
            git -C "$task" reset -q --hard HEAD
            ;;
        untracked) [[ "$(cat "$task/untracked")" == important ]]; rm "$task/untracked" ;;
    esac
done
PR_DRAFT=true blocked 'PR #7 must be open and ready' handoff.sh 7 "$task"
CHECKS=fail blocked 'PR #7 checks failed: Application checks' handoff.sh 7 "$task"
PR_HEAD="$base" blocked 'origin/31-workflow does not match PR head' handoff.sh 7 "$task"
printf important >change.txt
blocked 'preserve local files' handoff.sh 7 "$task"
printf 'change.txt\n' >.git/info/exclude
blocked 'checkout would overwrite ignored files' handoff.sh 7 "$task"
[[ "$(cat change.txt)" == important && -d "$task" && "$(git branch --show-current)" == main ]]
rm change.txt
git -C "$task" commit -qm unpushed --allow-empty
blocked 'local 31-workflow cannot fast-forward' handoff.sh 7 "$task"
git -C "$task" reset -q --hard "$PR_HEAD"
: >"$CALLS"
run handoff.sh 7 "$task"
grep -Fxq "Head SHA: $PR_HEAD" "$tmp/out"
[[ "$(git rev-parse HEAD)" == "$PR_HEAD" && "$(git branch --show-current)" == "$branch" ]]
[[ ! -e "$task" && "$(cat keep.local)" == important ]]
[[ "$(grep -c 'pr checks' "$CALLS")" == 1 ]]

fixture handoff-with-local-files
printf important >"$task/data.local"
run handoff.sh 7 "$task"
grep -Fxq "Retained detached worktree with local files: $task" "$tmp/out"
[[ "$(cat "$task/data.local")" == important && "$(git -C "$task" rev-parse HEAD)" == "$PR_HEAD" ]]
[[ "$(git -C "$task" rev-parse --abbrev-ref HEAD)" == HEAD && "$(git branch --show-current)" == "$branch" ]]

fixture track
git worktree remove "$task"
git branch -D "$branch" >/dev/null
run handoff.sh 7
[[ "$(git rev-parse --abbrev-ref '@{upstream}')" == "origin/$branch" ]]

fixture cleanup
blocked 'PR #7 must be merged' cleanup.sh 7 "$task"
PR_STATE=MERGED ISSUE_STATE=OPEN blocked 'issue #31 must be closed' cleanup.sh 7 "$task"
PR_STATE=MERGED blocked '31-workflow contains commits with no patch equivalent' cleanup.sh 7 "$task"
rebase_merge
git commit -qm 'local main work' --allow-empty
local_main=$(git rev-parse HEAD)
blocked 'local main cannot fast-forward' cleanup.sh 7 "$task"
[[ "$(git rev-parse HEAD)" == "$local_main" && -d "$task" ]]
git reset -q --hard "$base"
run cleanup.sh 7 "$task"
grep -Fxq 'Closed issue: #31' "$tmp/out"
[[ "$(git branch --show-current)" == main && "$(git rev-parse HEAD)" == "$(git rev-parse origin/main)" ]]
[[ ! -e "$task" && -z "$(git branch --list "$branch")" ]]
[[ "$(git ls-remote origin "$branch" | cut -f1)" == "$PR_HEAD" ]]

fixture cleanup-main
rebase_merge
git worktree remove "$task"
git switch -q "$branch"
run cleanup.sh 7
[[ "$(git branch --show-current)" == main ]]

fixture cleanup-with-local-files
rebase_merge
printf important >"$task/keep.local"
run cleanup.sh 7 "$task"
grep -Fxq "Retained detached worktree with local files: $task" "$tmp/out"
[[ "$(cat "$task/keep.local")" == important && "$(git -C "$task" rev-parse --abbrev-ref HEAD)" == HEAD ]]
[[ "$(git branch --show-current)" == main && -z "$(git branch --list "$branch")" ]]

fixture start
git worktree remove "$task"
git branch -D "$branch" >/dev/null
"$scripts/start_issue.sh" 31 >"$tmp/out"
default_task="$primary-issue-31"
grep -Fxq "Worktree: $default_task" "$tmp/out"
[[ "$(git -C "$default_task" rev-parse HEAD)" == "$PR_HEAD" ]]
[[ "$(git branch --show-current)" == main ]]
printf 'uncommitted work\n' >"$default_task/keep.txt"
run start_issue.sh 31 "$default_task"
[[ "$(cat "$default_task/keep.txt")" == 'uncommitted work' ]]
grep -Fq 'issue edit 31 --repo github.com/test/project --remove-label needs-triage' "$CALLS"

cat >"$tmp/bin/dart" <<'STUB'
#!/bin/sh
printf '%s\n' "$*" >>"$CALLS"
if [ "$*" = 'run melos run analyze' ] && [ "$CHECKS" = fail ]; then
    printf '%s\n' 'warning • unused variable • lib/example.dart:1:1' >&2
    exit 42
fi
echo 'ordinary progress'
STUB
chmod +x "$tmp/bin/dart"
: >"$CALLS"
run check.sh
[[ "$(cat "$tmp/out")" == 'Checks passed (analysis, tests).' ]]
status=0
CHECKS=fail "$scripts/check.sh" >"$tmp/out" 2>"$tmp/err" || status=$?
[[ "$status" == 1 && ! -s "$tmp/out" ]]
printf '%s\n' 'analysis failed' 'warning • unused variable • lib/example.dart:1:1' | diff - "$tmp/err"
printf '%s\n' 'run melos run analyze' 'run melos run test' 'run melos run analyze' 'run melos run test' |
    diff - "$CALLS"
printf 'Review workflow tests passed.\n'
