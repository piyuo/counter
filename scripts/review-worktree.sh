# Shared by handoff.sh and cleanup.sh. The first Git worktree is the maintainer's.
blocked() {
    printf 'BLOCKED: %s\n' "$*" >&2
    exit 1
}

last_diagnostic() {
    awk 'NF { line = $0 } END { if (line != "") print line }' "$1"
}

run() {
    local reason=$1
    shift
    local diagnostic
    if ! "$@" >"$scratch/output" 2>&1; then
        diagnostic=$(last_diagnostic "$scratch/output")
        blocked "$reason${diagnostic:+ ($diagnostic)}"
    fi
}

setup() {
    [[ ${1:-} =~ ^[1-9][0-9]*$ && $# -le 2 ]] ||
        blocked "usage: $command_name <pr-number> [task-owned-worktree]"
    pr=$1
    owned=''
    if [[ $# == 2 ]]; then
        owned=$(cd -- "$2" 2>/dev/null && pwd -P) ||
            blocked "task worktree is inaccessible: $2"
    fi
    scratch=$(mktemp -d) || blocked "cannot create temporary directory"
    trap 'rm -rf -- "$scratch"' EXIT
    trap 'blocked "interrupted"' HUP INT TERM

    run "cannot list Git worktrees" git worktree list --porcelain -z
    IFS= read -r -d '' primary <"$scratch/output" ||
        blocked "cannot identify maintainer checkout"
    primary=${primary#worktree }
    primary=$(cd -- "$primary" 2>/dev/null && pwd -P) ||
        blocked "maintainer checkout is inaccessible: $primary"
    [[ "$owned" != "$primary" ]] || blocked "the maintainer checkout cannot be removed"
    cd -- "$primary" || blocked "cannot enter maintainer checkout: $primary"
    repo=$(origin_repository) || exit 1
}

origin_repository() {
    local origin repository
    origin=$(git config --get remote.origin.url) ||
        blocked "cannot determine the origin repository"
    case "$origin" in
        https://github.com/*) repository=${origin#https://github.com/} ;;
        ssh://git@github.com/*) repository=${origin#ssh://git@github.com/} ;;
        git@github.com:*|git@github.com-*:*) repository=${origin#*:} ;;
        *) blocked "origin must point to a GitHub repository" ;;
    esac
    repository=${repository%.git}
    [[ "$repository" =~ ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ ]] ||
        blocked "cannot identify GitHub repository from origin"
    printf 'github.com/%s\n' "$repository"
}

read_pr() {
    run "cannot read PR #$pr" gh pr view "$pr" --repo "$repo" \
        --json url,state,baseRefName,headRefName,headRefOid,isDraft,isCrossRepository,closingIssuesReferences \
        --jq '[.url,.state,.baseRefName,.headRefName,.headRefOid,.isDraft,.isCrossRepository,
               ([.closingIssuesReferences[].number | tostring] | join(","))] | @tsv'
    IFS=$'\t' read -r url state base branch head draft fork issue <"$scratch/output" ||
        blocked "cannot read PR #$pr metadata"
    [[ "$base" == main && "$fork" == false && "$branch" != main &&
        "$head" =~ ^[0-9a-f]{40}$ ]] ||
        blocked "PR #$pr must have a same-repository issue branch targeting main"
    run "invalid PR branch" git check-ref-format "refs/heads/$branch"
}

find_issue_worktree() {
    run "cannot list Git worktrees" git worktree list --porcelain -z
    local field path=''
    issue_worktree=''
    while IFS= read -r -d '' field; do
        case "$field" in
            'worktree '*) path=${field#worktree } ;;
            "branch refs/heads/$branch")
                issue_worktree=$(cd -- "$path" 2>/dev/null && pwd -P) ||
                    blocked "issue checkout is inaccessible: $path"
                ;;
        esac
    done <"$scratch/output"
    if [[ -n "$issue_worktree" && "$issue_worktree" != "$primary" ]]; then
        [[ "$issue_worktree" == "$owned" ]] ||
            blocked "confirm ownership by passing the issue worktree path: $issue_worktree"
        require_clean "$owned"
    elif [[ -n "$owned" ]]; then
        blocked "task worktree is not on the PR branch: $owned"
    fi
}

require_clean() {
    local path=$1 git_dir operation
    shift
    run "cannot identify checkout state in $path" git -C "$path" rev-parse --absolute-git-dir
    git_dir=$(cat "$scratch/output")
    for operation in MERGE_HEAD CHERRY_PICK_HEAD REVERT_HEAD rebase-merge rebase-apply sequencer; do
        [[ ! -e "$git_dir/$operation" ]] || blocked "Git operation in progress in $path"
    done
    run "cannot inspect files in $path" git -C "$path" status \
        --porcelain --untracked-files=all --ignore-submodules=none "$@"
    [[ ! -s "$scratch/output" ]] || blocked "preserve local files in $path before continuing"
}

check_ignored_collision() {
    local target=$1 path candidate
    run "cannot compare checkout with $target" git diff-tree -r --no-commit-id \
        --no-renames --diff-filter=A --name-only -z HEAD "$target"
    while IFS= read -r -d '' path; do
        candidate=$path
        # A file or symlink can also obstruct a directory in the target tree.
        while [[ "$candidate" == */* ]]; do
            candidate=${candidate%/*}
            if [[ -L "$candidate" || ( -e "$candidate" && ! -d "$candidate" ) ]]; then
                path=$candidate
            fi
        done
        if [[ -e "$path" || -L "$path" ]]; then
            git --literal-pathspecs ls-files --others --ignored --exclude-standard -- "$path" \
                >"$scratch/ignored" 2>"$scratch/ignored-error" ||
                blocked "cannot inspect ignored files at $path"
            [[ ! -s "$scratch/ignored" ]] || blocked "checkout would overwrite ignored files at $path"
        fi
    done <"$scratch/output"
}

release_owned() {
    retained_worktree=''
    [[ -n "$owned" ]] || return 0
    local expected_tip=$1
    [[ "$(git -C "$owned" symbolic-ref --quiet HEAD 2>/dev/null)" == "refs/heads/$branch" &&
        "$(git -C "$owned" rev-parse --verify HEAD 2>/dev/null)" == "$expected_tip" ]] ||
        blocked "task worktree changed during verification: $owned"
    require_clean "$owned"
    run "cannot inspect ignored files in $owned" git -C "$owned" status \
        --porcelain --ignored=matching --untracked-files=all --ignore-submodules=none
    if [[ -s "$scratch/output" ]]; then
        # Flutter leaves ignored caches and may have a local .env in this checkout.
        run "cannot detach task worktree $owned" git -C "$owned" switch --detach --no-overwrite-ignore
        retained_worktree=$owned
    else
        run "cannot remove task worktree $owned" git worktree remove -- "$owned"
    fi
}

ref_sha() {
    git rev-parse --verify --quiet "$1^{commit}" 2>/dev/null
}

checkout_branch() {
    git symbolic-ref --quiet --short HEAD 2>/dev/null
}

report_checkout() {
    run "cannot report maintainer checkout status" git status --short --branch
    printf 'Maintainer checkout: %s\n' "$primary"
    head -n 1 "$scratch/output"
    git rev-parse HEAD || blocked "cannot report maintainer HEAD"
    if [[ -n "$retained_worktree" ]]; then
        printf 'Retained detached worktree with local files: %s\n' "$retained_worktree"
    fi
}
