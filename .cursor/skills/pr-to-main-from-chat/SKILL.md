---
name: pr-to-main-from-chat
description: >-
  Turns work from the current chat into pull request(s) targeting main, runs
  local lint where applicable, monitors GitHub Actions, fixes failures in a
  tight loop with pushes, and reports when the PR(s) are ready to merge. Use
  when the user wants PRs to main from session changes, wants CI fixed after
  opening a PR, or asks to get branches merge-ready after implementing
  features or fixes in chat.
disable-model-invocation: true
---

# PR to main from chat (CI / lint loop)

## Goal

Ship the changes implied by this chat as one or more PRs against **`main`**, keep **`main`-based** history clean, and iterate until checks are green (or blockers are clearly escalated).

If the PR **already exists** and the task is only triage, review comments, and CI babysitting, prefer the **babysit** skill instead. Use **this** skill when creation from chat context is part of the job.

---

## 1. Map work to repositories

- Infer which **directories and repos** the chat touched (edited files, discussed paths, nested clones).
- In a **thin monorepo parent** (e.g. orchestration-only root with nested service repos), treat each **nested git root** as its own PR unless the user asked for a single combined PR—default to **one PR per real repo** that has changes.
- List repos to open PRs for before branching; confirm ambiguous cases with the user.

---
## 2. Per repo: branch, commit, push

In each affected repository:

1. `git fetch origin` and ensure **`main`** exists locally (`origin/main` or `main`).
2. Create a branch from **`main`**: `git checkout -b <type>/<short-slug>-<issue-or-topic>` (or match the user's branch naming if stated).
3. Stage only files that belong to this chat's intent; **avoid unrelated changes** (including drive-by formatting).
4. Commit with a clear message; split commits if multiple logical units and the user cares—otherwise one commit is fine.
5. `git push -u origin <branch>`.

Prerequisites: authenticated `git` remote and **`gh`** logged in (`gh auth status`).

---

## 3. Open PR(s) to main

For each branch:

```bash
gh pr create --base main --head <branch> --title "..." --body "..."
```

Body should briefly summarize **what / why**, link any issue or prior chat if the user provided one, and note **risk / rollout** if non-trivial.

If `main` is not the default integration branch in that repo, use the repo's actual default or the branch the user specified.

---

## 4. Local lint and tests (before or right after PR)

Prefer **fast feedback** before waiting on CI:

- Discover scripts via **`package.json`** (`lint`, `test`, `typecheck`, etc.) or repo docs (`Makefile`, `task`, `just`).
- Run the narrowest checks that cover the change; fix failures, commit, push.

Do **not** run destructive or environment-specific commands without confirmation.

---

## 5. GitHub Actions loop

Until resolved or blocked:

1. **Inspect runs** for the PR: `gh pr checks <pr-url-or-number>` and/or `gh run list --branch <branch> --limit 5`.
2. For failures: open the failing run (`gh run view <id> --log-failed` or web UI), fix **root cause** with small commits, push, wait for new runs.
3. Repeat until **required** checks pass (respect branch protection: required reviews are outside agent control—**call that out**).

Watch when useful:

```bash
gh run watch <run-id>
```

---

## 6. "Ready for merge" criteria

Tell the user the PR is **ready to merge** when **all** are true:

- Required **GitHub checks** are green (or repo has none and local verification was done—state that explicitly).
- **No merge conflicts** with base (or they were resolved and pushed).
- **Lint/type/test** expectations for the touched code are satisfied.

If something cannot be fixed without product or access decisions, **stop with a crisp blocker list** (what failed, where, what's needed).

---

## 7. Final message to the user

Include:

- PR link(s), branch name(s), base branch.
- Summary of fixes pushed during the CI loop (if any).
- Explicit **merge** vs **needs human step** (reviews, permissions, flaky infra).

---

## Notes

- Respect **user rules** for commit/PR tone and **minimal diffs**.
- Never force-push **shared** branches unless the user asked; otherwise prefer additive fix commits on the PR branch.
- Secrets, signing, or org **GitHub App** requirements are human steps—surface them, don't invent credentials.
