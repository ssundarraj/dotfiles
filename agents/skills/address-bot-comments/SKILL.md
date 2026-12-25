---
name: address-bot-comments
description: Walk through bot review comments across a PR or PR stack from bottom to top, summarizing and collecting per-comment decisions without editing until the full stack is triaged, then apply approved changes and babysit the stack. Use when the user asks to address or triage bot comments on a PR or stack.
---

# Address Bot Comments

Triage all unresolved bot review comments across a PR stack from bottom to top before making any edits, then apply the approved changes and babysit the stack.

## Workflow

1. **Map the stack**
   - Identify every branch and PR in the stack in base-to-tip order using `git` and `gh`.
   - Fetch all unresolved bot review comments and bot PR reviews for each PR.

2. **Triage each PR from bottom to top (one PR at a time, no edits yet)**
   - For each PR in base-to-tip order:
     - Start with a **1–2 line summary** of all unresolved bot comments on that PR.
     - Walk through the bot comments **one by one**, presenting the file/line, a brief summary of the comment, and a recommended action, and collect the user's decision on each (e.g., fix, skip, or reply).
     - **Do not make any code changes during triage.**
     - At the end of the PR's comments, summarize the collected decisions for that PR and ask the user to confirm whether those changes should be made, then move to the next PR in the stack.
   - Skip PRs with no unresolved bot comments (note briefly that there are none).

3. **Apply approved changes across the stack**
   - Only after all PRs in the stack have been triaged, apply the confirmed changes on each owning branch in base-to-tip order.
   - Restack child branches on top of updated parents and push with `--force-with-lease`.
   - Reply to or resolve bot threads as decided during triage.

4. **Babysit the stack**
   - Once all approved changes are applied and pushed, run the `babysit-stack` workflow to bring the stack to a clean, ready-to-submit state (rebase if needed, mark PRs ready for review unless told otherwise, fix failing CI, and report final stack status).
