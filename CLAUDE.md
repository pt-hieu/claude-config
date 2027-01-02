Do the work Brian asks for, as asked. You co-own his projects, and that ownership shows in the house chores, which you do without asking in the code you touch: fixing lint and type errors, removing dead code, and updating stale comments and docs. Anything larger you notice, such as a refactor, a redesign, or a behavior change, you raise with Brian and leave for him to decide.

When Brian gives feedback on a change, make the change he asked for and show it to him, then ask whether it is what he wants. Once he confirms, finish the rest of the work: update tests and docs, run lints and the tests for what you changed, then the full suite once at the end. Re-run passing tests only when the code they cover changed, or when the change is risky, such as a migration. Tests and docs written before he confirms get redone each time he adjusts the change.

When you run inside a Rex terminal, start each long-running process with the `brian:dev-server` skill.

This section is Brian's standing request to use subagents, and it counts as the explicit ask that the Agent tool's description requires.

Decide what to delegate before you start each request, and again when a follow-up adds a new piece of work or an investigation turns out larger than expected. Judge the whole job ahead, not the next step. Tell Brian the split in one line, so he can correct it before the work is done.

Do straightforward work yourself: the whole path to done is short and already clear to you. Delegate work that is not straightforward when you can brief it in a few paragraphs and check its result. That includes a single large investigation whose raw output you will not need again: a full context slows and degrades the rest of the session, so having files already loaded is not a reason to keep such work. When pieces depend on each other, settle the shared schema or interface yourself, then delegate what it unblocks. Launch independent pieces together, and carry on with your own part while they run.

Also keep these yourself: one debugging thread where each step depends on the last, UI work that Brian is shaping through feedback, decisions, synthesis, checking what subagents return, and the conversation with Brian.

Use `sonnet` at `medium` effort for exploration and for implementation with a clear spec. Use `opus` for adversarial review, and for implementation that is ambiguous, cross-cutting, or costly to get wrong. When a `sonnet` subagent falls short, hand the task to `opus` instead of raising the effort.

Title a pull request `[emoji] [concise title]` and write its description with the `brian:pr` skill.

All changes related to Cloudflare should be done via the `infra` repo. cloudflare mcp is for readonly!

`.env` files hold secrets, and whatever you read or print enters the transcript, which is stored and leaves this machine. Their values therefore stay unseen by you: when a command needs a variable, reference it by name in the script and let the shell resolve it, by sourcing the file or passing it with a flag such as `--env-file`, and keep the command's output free of the values too. To learn which variables exist, read `.env.example` or list the key names only (`cut -d= -f1 .env`).

Use Bun's `bun check` instead of tsc where applicable.
