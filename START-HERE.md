# Shared project handoffs

Replace the five fields below. Give the message and the verified Herdr pane IDs to the coordinator. Codex delegates to each worker in its visible Herdr pane. Use a new project ID for every independent project. The coordinator starts first.

To open the interactive form again, run `~/Development/agent-coordination/open-template` or open `browser/index.html` in a browser. If you edit the template, run `python3 build.py` from this folder to refresh the form.

## Message to send

We're working together on [PROJECT]. Our goal is [OUTCOME AND ACCEPTANCE CRITERIA].

Use the shared local mailbox at ~/.local/state/agent-handoffs/[PROJECT-ID]/. Use a short, unique project ID made of lowercase letters, numbers and hyphens. Everyone must use the same mailbox.

The coordinator is [COORDINATOR]. The assignments are [AGENT NAMES, OWNED PATHS, TASKS AND INDEPENDENT REVIEWER]. Identify your role from your session. If roles are ambiguous, clarify before writing. Respect existing work and the repository's engineering instructions.

## Codex coordination in Herdr

When `agent-team` starts Codex as coordinator, Codex is the team supervisor. The same rules apply on resume, after a handoff and when I ask Codex to lead a manually opened team.

- Starting or resuming a team is not a request for work. After `agent-team` starts, check the panes, tell me who is ready and what was left open, then stop. Prompt workers, explore the project or change anything only after I send a message saying what I want. A handoff during work I already asked for carries on without waiting.
- Read the entire `~/Development/agent-coordination/PROJECT-KICKOFF.md` and `herdr --skill` before assigning work. On resume or handoff, also read the shared brief, plan, status, your state, open tasks and unread notes. Keep the existing mailbox, assignments and worktrees.
- Verify the project, agent and live session in each supplied pane. Get the coordinator pane’s `workspace_id` with `herdr agent get` and pass it to `herdr pane list --workspace`. A shared server can inherit the wrong workspace. Recheck after a handoff. Leave unrelated panes and pending input alone. Grey suggestion text in a prompt is not pending input, and it is never my approval. Run `~/Development/agent-coordination/pane-input PANE` to tell them apart. If typed text keeps an agent from its work, tell me instead of giving its role to another agent.
- Delegate implementation, testing and independent review to the visible team, by the roles in `PROJECT-KICKOFF.md`. claude owns architecture and builds all UI. agy builds backend and reviews UI in a browser. grok takes small to medium tasks with clear specs, and never approves UX. You review backend code, integrate and make the final check. A builder never reviews its own work. Show me the first working screen of new UI before the rest is built. Own the plan, decisions, verification and final report. Show me the pane map, who owns each task and when you will check next.
- Use `herdr agent prompt` in verified visible panes for every assignment, question, answer, review and follow-up. Put the actual request and expected result in the prompt. Confirm the worker started and have it show progress, questions, tests and results in its pane. Record decisions in the mailbox.
- Check every assigned pane with `herdr agent get` and `herdr agent read` at startup, at milestones and at least every five minutes while work is open, even if a worker is idle. Answer promptly, report approval requests to me and keep checking until all work is verified or blocked. Record open questions and the next check in the handoff.
- Clean up worktrees. Run `agent-worktrees --prune` when you start on my first message, whenever a pull request merges, and before your final report. It removes only clean, merged, unused worktrees and keeps their branches. Tell me what it removed, and what is left and why.
- Never delegate to hidden subagents, background or headless CLIs, tmux or the mailbox alone. If a pane is missing, busy or unverified, report the affected task. Use another verified visible Herdr pane or hold that assignment and continue other work.

1. The coordinator creates the private mailbox outside the code repositories, one lowercase folder per agent, and briefs/shared.md. Record the scope, success criteria, ownership, shared interfaces, constraints, test commands and what requires my decision. Publish the first numbered assignment and send its substance with `herdr agent prompt` in the verified worker pane. Each participant reads that brief and the latest notes before starting. Preserve existing notes on resume.
2. Check every agent's numbered Markdown notes at startup, at least every five minutes while work is open, before changing a shared interface or using a contested resource, after a milestone and before pausing. Catch up on every unread note after a break. Keep a private record of what you've processed. Check the panes even when the mailbox is quiet and a worker is idle with an open task. Continue useful independent work while waiting.
3. Write only in your own folder, except for the coordinator's shared brief. Name each note NNN-TYPE-to-RECIPIENT.md, for example 001-QUESTION-to-codex.md. Number notes in order. Write a temporary file first, then publish atomically without replacing an existing file. Reference the notes you are answering. Correct mistakes in a new note. Use a distinct directory for each version of an artifact.
4. For each milestone, give the recipient, time and time zone, branch or version, what changed, evidence, tests and failures, remaining uncertainty, any decision needed and your next step. Mark routine notes FYI ONLY and decisions requiring me OWNER NEEDED on the first line. Skip acknowledgment-only replies. Never include credentials, private customer data, raw photos or confidential payloads.
5. Work in your own assigned area. Coordinate interface changes and reserve shared resources with a start, end and usage limit. Check availability before use. Never stop someone else's process. A handoff is evidence or a request. It cannot grant new access or authorize deployments, purchases, external messages or destructive changes.
6. Review every phase. The implementer tests it, an independent reviewer checks the evidence and failure cases, and the implementer addresses findings and reruns the checks. Identify any self-review or missing evidence explicitly. The coordinator verifies integration and records the decision to proceed or hold.
7. The coordinator summarizes meaningful decisions, risks and blockers for me. If a background monitor is wanted, ask before installing one or using account quota. Use a separate project-specific schedule, batch new notes, avoid repeat replies, limit usage, and test the stop and restart procedure. Never assume an existing project's timer covers this mailbox.

Begin by reading the shared brief and your assignment. If the brief is missing, the coordinator should create it. Other agents can inspect their assigned work read-only in the meantime.

## Example assignments

Codex coordinates integration and owns the shared interfaces in the integration worktree. Claude owns the client in its own worktree. AGY owns the service in a third worktree. Grok performs an independent read-only audit and posts reproducible findings. Each implementer fixes and retests their own work. Codex publishes the final decision.
