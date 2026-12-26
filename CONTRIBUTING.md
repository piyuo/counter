# Contributing Guide

> This guide covers the development workflow from issue to release: issue-driven work, tests alongside code, and a clean Git history. For the tech stack and setup, see `README.md`. For AI agent instructions, see `AGENTS.md`.

## Quick Start

1. **Issue → Branch**: Create an issue, then start a branch with the script.
2. **Develop with tests**: Write tests, implement, and commit in the approved format.
3. **Submit & Review**: Clean up commits, open a PR, get approval, and a maintainer merges.

**Key requirements**

- All work starts with a GitHub Issue
- New behavior ships with tests (≥80% coverage for new code)
- Clean Git history before the PR (squash and rebase)
- You are accountable for everything you submit, whether written by you or by AI

---

## Step 1: Issue → Branch

### Create the issue first

Every change needs a GitHub Issue for tracking. Use the `AI Assist Issue` template if helpful (see `docs/AI_ISSUE_ASSISTANT.md`). For large features, create an Epic with sub-issues sized at roughly 1-2 days each.

### Start the branch

Always use the script:

```bash
./scripts/start_issue.sh <issue-number>
```

The script finds or creates the linked issue branch, assigns the issue to you, and prints the path to its worktree. By default, new worktrees are siblings of the maintainer checkout, so they share the existing sibling `flutter_vision` dependency. Run `cd` with the printed path to work there. If you pass a custom path, keep the same sibling dependency layout.

---

## Step 2: Develop with Tests

### Tests

Define expected behavior in tests, then implement. Writing tests first is the preferred approach, but what matters is that tests exist and pass before review.

- **Unit tests:** ≥80% coverage for new code
- **Integration tests:** required for APIs and complex workflows
- **Location:** put Dart and Flutter tests under the owning package's `test/` directory.
- **Workflow scripts:** run `./scripts/test-review-workflow.sh` to exercise the Git and GitHub CLI flow against local fixtures.

### Application checks

From the workspace root, make sure `../flutter_vision`, `../flutter_vision_camera_camerax`, and `../flutter_vision_camera_avfoundation` are checked out and `apps/counter_app/.env` exists. The camera checkout paths are defined in `apps/counter_app/pubspec_overrides.yaml`. For tests, the app asset can be empty. Run `flutter pub get --enforce-lockfile`, then `./scripts/check.sh` for workspace analysis and tests. Use `dart format` on changed Dart files and `melos run build` when you need to regenerate sources.

GitHub Actions checks out pinned revisions of `flutter_vision` and the upstream camera plugin sources alongside Counter. Configure the `FLUTTER_VISION_TOKEN` Actions secret with read-only access to that private repository's contents. The application check requires a PR from a branch in the Counter repository because it uses this private dependency. Update the pinned revision in `.github/workflows/application-checks.yml` when Counter needs a newer version.

### Code standards

- Follow the linter and formatter configured in the repo. CI enforces them.
- Comment the *why*, not the *what*. Document public APIs and non-obvious logic.
- Keep files and functions focused on one responsibility.
- Don't leave dead code or commented-out code behind.

### Commit message format (enforced)

**Format:** `type(scope): description #issue-number`

Your first commit message must match the PR title: `<issue-title> #<issue-number>`. Get the exact title with:

```bash
./scripts/get_issue_title.sh <issue-number>
```

**Approved types**

| Type       | Use for                                                                               |
| ---------- | ------------------------------------------------------------------------------------- |
| `feat`     | New features and user-facing improvements, including performance (added to Changelog) |
| `fix`      | Bug fixes and security patches (added to Changelog)                                   |
| `docs`     | Documentation-only changes                                                            |
| `chore`    | Build, CI/CD, dependencies, tooling                                                   |
| `refactor` | Code restructuring, formatting, and test changes with no behavior change              |

**Rules**

- Header ≤100 characters
- Lowercase scope
- No period at the end
- Must include the issue number (except `chore(main):` commits)

**Examples**

```bash
✅ feat(auth): implement OAuth login system #123
✅ fix(payment): resolve gateway timeout issue #789
✅ docs(readme): update installation guide #321
✅ chore(deps): upgrade Flutter tooling #987
✅ refactor(utils): simplify date formatting functions #246

❌ feat(AUTH): implement login #123    (scope must be lowercase)
❌ feat(auth): implement login. #123   (no period at end)
❌ feat(auth): implement login         (missing issue number)
❌ style(auth): fix indentation #123   (use refactor)
❌ build(deps): update package #123    (use chore)
```

---

## Step 3: Submit & Review

### Clean commit history (mandatory)

Before opening the PR, turn your working commits into a small set of meaningful ones. Small issues are usually 1 commit; larger ones may have several logical commits (e.g. feat + docs + chore).

```bash
./scripts/squash_commits.sh
```

The script rebases onto `main`, helps you squash interactively, lets you edit the final message, and safely force-pushes.

### Create the PR

- **Title:** must match `<issue-title> #<issue-number>`
- **Body:** fill in `.github/PULL_REQUEST_TEMPLATE.md`. Write it yourself or have your AI tool draft it, but review it for accuracy.

```bash
gh pr create \
  --title "<issue-title> #<issue-number>" \
  --body "<filled-in template>" \
  --base main \
  --push
```

For long bodies, use `--body-file <path>` with a temporary file and delete it afterwards.

### PR template guidelines

- Be honest about the checklist. Don't check items you didn't do.
- Explain how you tested the change.
- Use Reviewer Notes to point reviewers at risky or unclear areas.
- Disclose AI assistance in the AI Assistance section.

### Pre-submission checklist

- [ ] Commits cleaned up, each with an issue number and an approved type
- [ ] Workspace analysis and tests pass locally
- [ ] Code is formatted and lint-clean
- [ ] You have read and understood every line of the diff
- [ ] PR title and body are complete

### Review handoff

Run `./scripts/handoff.sh <pr-number> [task-owned-worktree]` for a ready, same-repository PR. The script waits for CI, verifies the PR head, and updates the clean maintainer checkout to that revision. Pass the task worktree path if the issue branch is checked out separately. A task worktree with ignored local files is retained at a detached HEAD. Share the PR link and full head SHA printed by the script with the maintainer.

### Review fixes

After pushing review fixes, repeat the handoff for the new head. If an authorized history rewrite requires a force-push, record the previously reviewed remote SHA and use an explicit `--force-with-lease=refs/heads/$branch:$previous_head` on that branch. If the lease fails, inspect the new remote state before pushing again.

### Review and merge

1. CODEOWNERS are automatically assigned as reviewers.
2. Address feedback promptly.
3. All CI checks must pass and at least one approval is required.
4. Only **"Rebase and merge"** is allowed, and a maintainer performs the merge.
5. Follow the [merge and cleanup guide](docs/merging.md) for cleanup. Rebase merges can assign new commit IDs.

---

## Working with AI

AI tools (Copilot, Claude, Cursor, agents, etc.) are welcome and encouraged. The same standards apply to AI-assisted work as to anything else.

- **You are the author.** Review AI output for correctness, security, and fit with the codebase before committing. "The AI wrote it" is not a defense for a bug.
- **Give it context.** Point AI tools at `README.md` and `AGENTS.md`. Keep `AGENTS.md` current when conventions change, because that file is the source of truth for agents, not this guide.
- **Disclose in the PR.** Check the AI Assistance section of the PR template when AI contributed significantly.
- **Don't paste secrets or private data** into AI tools.
- **Keep PRs reviewable.** AI makes large diffs cheap to produce, but reviewers still have to read them. Split big changes into focused PRs.

---

## Getting Help

Ask early if you're unsure about requirements, approach, or conventions. Comment on the issue, tag the relevant people, and include what you've tried and what specifically you need.

---

## Reference

- `README.md`: project overview, tech stack, setup
- `AGENTS.md`: instructions for AI agents
- `docs/AI_ISSUE_ASSISTANT.md`: issue creation guidance
- `docs/AI_PULL_REQUEST_ASSISTANT.md`: PR creation guidance

---

**Success criteria:** Every change is traceable to an issue, covered by passing tests, and lands on `main` as a clean, well-labeled commit history.