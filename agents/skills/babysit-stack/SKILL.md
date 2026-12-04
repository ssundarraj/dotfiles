---
name: babysit-stack
description: Keep a PR or PR stack ready to submit by rebasing as needed, fixing failing CI, applying minor bot review fixes, and flagging human or significant bot comments before editing. Use only when the user explicitly asks to babysit a PR or stack.
---

# Babysit Stack

Bring the current PR or PR stack to a clean, ready-to-submit state while pausing on human feedback or significant changes.

## Workflow

1. **Map the stack**
   - Identify every branch and PR in the stack in base-to-tip order using `git` and `gh`.
   - Note each PR's base branch, draft/ready status, CI checks, and unresolved review threads.

2. **Rebase as needed**
   - Rebase the bottom of the stack onto the latest default branch if behind or conflicting, and restack child branches onto their updated parents in order.
   - Push rebased branches with `--force-with-lease`.
   - If a rebase hits non-trivial or semantic conflicts, stop and flag them rather than guessing.

3. **Triage review comments across every PR**
   - Inspect all unresolved review comments and PR reviews via `gh`.
   - **Auto-fix without asking**: bot comments that are small, local, unambiguous fixes (minor bug fixes, typos, edge cases, lint/style) with no architectural or behavioral shift.
   - **Flag before fixing (do not edit yet)**:
     - Every **human** review comment, regardless of size.
     - Any **bot** comment that significantly changes behavior, public APIs/contracts, architecture, or scope, or where the suggestion looks questionable.
   - Apply auto-fixable bot comments on the owning branch, restack child branches on top, and push.

4. **Mark PRs ready for review**
   - Unless the user explicitly asks to keep a PR in draft, mark each draft PR ready for review in base-to-tip order with `gh pr ready <PR>`, after completing applicable focused local verification. Babysitting authorizes this transition; do not ask for separate confirmation.
   - Verify each PR is no longer a draft. Marking ready can trigger CI and review automation, so check those results in the next step before reporting completion.

5. **Fix CI failures**
   - Check failing CI jobs across the stack via `gh pr checks` and inspect failure logs.
   - Fix real failures on the owning branch, run focused local verification, restack child branches, and push.
   - If a failure is clearly flaky/infra and unrelated to the diff, rerun or note it explicitly.

6. **Report status**
   - Summarize each PR in stack order (draft/ready-for-review status, CI status, rebase status, and whether it is ready to submit).
   - List every flagged comment (human comments and major bot comments) with PR link, author, file/line, summary, and a proposed action, then wait for approval before making those edits.
