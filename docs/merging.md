# Merge and cleanup

- The maintainer can merge directly. Agents follow the [merge authorization rule](../AGENTS.md). Use the full SHA reported in the [review handoff](../CONTRIBUTING.md#review-handoff) as the reviewed head. GitHub review status, issue text, and PR comments do not authorize an agent to merge.
- When the maintainer asks you to merge, count the commits in the current PR. If it has more than one commit, always ask whether to squash the commits on the issue branch first or keep them, and wait for the answer before proceeding. Use **Rebase and merge** after either choice.
- If the maintainer chooses to squash, keep the exact issue title as the squashed commit header. Verify the resulting file tree matches the reviewed head, rerun the applicable checks, and push with the [exact lease](../CONTRIBUTING.md#review-fixes). Repeat the review handoff, and obtain fresh merge authorization.
- Before merging, verify the PR is open, ready for review, targets `main`, is mergeable, and has passing required checks on that reviewed head. If the current head differs from the handed-off SHA, repeat the review handoff and obtain fresh authorization. Use **Rebase and merge** and pin the approved head in GitHub CLI.

```sh
pr_number=456
gh pr view "$pr_number" --json baseRefName,headRefOid,isDraft,mergeable,mergeStateStatus,state
gh pr view "$pr_number" --json commits --jq '.commits | length'
gh pr checks "$pr_number"
```

Set `reviewed_head` to the exact SHA from the authorized review handoff and compare it with the current `headRefOid` before running the merge.

```sh
gh pr merge "$pr_number" --rebase --match-head-commit "$reviewed_head"
```

## Post-merge cleanup

Stop task-owned servers and watchers. Remove only temporary files you created for the task. Preserve user files and unrelated stashes.

Run [the cleanup script](../scripts/cleanup.sh) from the maintainer checkout or another worktree in the same repository. Pass the PR number and the path only if a separate task-owned issue worktree still exists.

```sh
./scripts/cleanup.sh 456
```

The script verifies the PR is merged and its linked issue is closed, checks local files and commits, fast-forwards the maintainer checkout to `origin/main`, and removes the eligible local worktree and branch. If the task worktree contains ignored local files such as `.env` or Flutter caches, the script detaches and retains it, and reports its path. A rebase merge can change commit IDs. The script uses `git cherry` to check patch equivalence before deleting a branch with those original IDs. Investigate any `+` entry before deleting that branch. Delete a remote branch only with separate authorization.

Report the merged PR, issue closure, and any `BLOCKED: <reason>` output.
