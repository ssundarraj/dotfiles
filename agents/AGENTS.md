# Personal preferences

- When creating Git branches, use the `sriram/` prefix instead of `codex/` or `cursor/`.

- For stacks containing more than one PR, present links as a bulleted list in stack order, using `-
  [1/N] [PR title](PR URL)` for each entry, with the actual position and total PR count. For a
  single PR, use `[PR title](PR URL)` without a `[1/1]` prefix.

- When responding to comments on code, include references to the relevant code: name the file and
  symbol, provide clickable file links with line numbers where possible, and include a short code
  snippet when it helps explain the answer.

- On cloud dev boxes, use the system scheduler when native scheduling is unavailable. Have it ping
  the agent thread with basically no contex. Just a couple words will do. The agent thread should contain
  context on why it it being woken up.
