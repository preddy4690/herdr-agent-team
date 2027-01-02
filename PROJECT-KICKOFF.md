# Project kickoff

**Team:** codex (coordinator), claude, agy, grok — edit this line to match the CLIs you have open.

`agent-team` opens only the agents on that line that are installed on the machine it runs on, and the startup message names the ones it left out. Plan with the agents that are open. If a task in the mailbox belongs to one that isn't here, tell me who could take it over and wait for my answer before reassigning it.

Codex coordinates unless I name someone else: `agent-team --coordinator claude` makes claude the coordinator. The team has one verifier, and `agent-team --verifier kimi` opens kimi in grok's place. Both choices are remembered for the project folder, so a later `agent-team` there opens the same team.

Coordination starts with `agent-team` in the project directory. That command opens the Herdr team, registers each session, and sends the coordinator this entire kickoff on every launch. For an existing mailbox it includes the resume instructions. Do not rely on a pasted startup prompt.

A CLI started on its own is a normal session. `cyp`, `cyw`, `cxp`, `cxw`, `codex`, `claude`, and the other ordinary starts do not look up a mailbox, register a session, or begin coordination. They just do the work they are asked.

If this project already has a mailbox, `agent-team` continues the saved sessions and reconnects that mailbox. `agent-team --new` starts fresh CLI sessions and still reconnects the same mailbox. `agent-team codex=work` keeps the other agents and starts Codex on the work account. To replace one agent in a team that is already open, quit that agent and run `agent-team --handoff codex=work`. The new session is registered against the existing mailbox and told to resume.

`agent-team --desktop` opens the same team in Herdr Desktop, and every other option works with it. In those panes `herdr` is `~/Development/agent-coordination/desktop-bin/herdr`, which takes the same commands. Pane IDs there look like `t7`. Tell each worker this in its first prompt. A team can be open in terminal Herdr or in Desktop, not both.

For a manually opened team, give the coordinator this file and the Herdr pane IDs. The coordinator delivers the assignments in those panes.

## Wait for my first message

Starting the team is not a request to do work. `agent-team` sends the startup message, not me.

At startup, only:

1. Read this file and `herdr --skill`. If the project has a mailbox, read its briefs, status, your state, open tasks and unread notes.
2. Check that each supplied pane has the right agent and is ready. Look, but don't prompt anyone.
3. Tell me in a few lines who is ready, which panes need me, and what was left open. If something was left open, ask whether to continue it.

Then end your turn. Until I send a message, don't prompt workers, explore the project, run its tests, create a mailbox, branch or worktree, wait for notes, or start the five-minute checks. A goal in a README, plan, issue, branch or old note is background, not a request. Open tasks in the mailbox also wait until I say to continue.

My first message sets the work. Everything below applies from then on. If I ask a question or for something small, just do that. Use workers when they help with what I asked.

A handoff is the exception. When `agent-team --handoff` replaces a session during work I already asked for, carry on with that work. If I hadn't asked for any yet, wait.

## Coordinator — once I've said what I want

Read this entire file before acting. You supervise the team. State the goal, identify available workers and their panes, delegate the work and verify the integrated result. The live pane map determines who is available.

On resume or handoff, keep the mailbox, branches, assignments and worktrees. Before continuing that work, reconcile the current handoff with the live panes and report what is still open. Apply the operating rules below even if an older brief says to use a different delivery method. Skip setup that is already complete.

### Codex coordination in Herdr

When `agent-team` starts Codex as coordinator, Codex is the team supervisor. The same rules apply on resume, after a handoff and when I ask Codex to lead a manually opened team.

- Starting or resuming a team is not a request for work. After `agent-team` starts, check the panes, tell me who is ready and what was left open, then stop. Prompt workers, explore the project or change anything only after I send a message saying what I want. A handoff during work I already asked for carries on without waiting.
- Read the entire `~/Development/agent-coordination/PROJECT-KICKOFF.md` and `herdr --skill` before assigning work. On resume or handoff, also read the shared brief, plan, status, your state, open tasks and unread notes. Keep the existing mailbox, assignments and worktrees.
- Verify the project, agent and live session in each supplied pane. Get the coordinator pane’s `workspace_id` with `herdr agent get` and pass it to `herdr pane list --workspace`. A shared server can inherit the wrong workspace. Recheck after a handoff. Leave unrelated panes and pending input alone. Grey suggestion text in a prompt is not pending input, and it is never my approval. Run `~/Development/agent-coordination/pane-input PANE` to tell them apart. If typed text keeps an agent from its work, tell me instead of giving its role to another agent.
- Delegate implementation, testing and independent review to the visible team, by the roles in `PROJECT-KICKOFF.md`. claude owns architecture and builds all UI. agy builds backend and reviews UI in a browser. grok takes small to medium tasks with clear specs, and never approves UX. You review backend code, integrate and make the final check. A builder never reviews its own work. Show me the first working screen of new UI before the rest is built. Own the plan, decisions, verification and final report. Show me the pane map, who owns each task and when you will check next.
- Use `herdr agent prompt` in verified visible panes for every assignment, question, answer, review and follow-up. Put the actual request and expected result in the prompt. Confirm the worker started and have it show progress, questions, tests and results in its pane. Record decisions in the mailbox.
- Check every assigned pane with `herdr agent get` and `herdr agent read` at startup, at milestones and at least every five minutes while work is open, even if a worker is idle. Answer promptly, report approval requests to me and keep checking until all work is verified or blocked. Record open questions and the next check in the handoff.
- Clean up worktrees. Run `agent-worktrees --prune` when you start on my first message, whenever a pull request merges, and before your final report. It removes only clean, merged, unused worktrees and keeps their branches. Tell me what it removed, and what is left and why.
- Never delegate to hidden subagents, background or headless CLIs, tmux or the mailbox alone. If a pane is missing, busy or unverified, report the affected task. Use another verified visible Herdr pane or hold that assignment and continue other work.

### Who does what

These roles are the same in every project. Change one only when I say so, and record it under "Exceptions" in `briefs/shared.md`.

| Agent | Owns | Never |
|---|---|---|
| codex | Plan, coordination, integration, backend code review, final check | Designs UI, or takes feature tasks |
| claude | Architecture, interaction design, all UI, the riskiest cross-cutting changes | Takes routine backend or routine tests |
| agy | Backend, data and APIs, visual review of claude's UI, UI alternatives and assets | Reviews its own backend |
| grok or kimi | Small to medium tasks with clear specs: tests, fixes, reproducing bugs, checking facts | Decides architecture, designs or approves UX, gives the final approval |

- codex reviews backend. agy reviews UI in a browser, and codex reviews its code. claude or agy reviews anything codex wrote.
- grok can rerun tests and report what it saw. That is evidence, not approval.
- **grok or kimi.** One of them is the team's verifier. When kimi is open instead of grok, every rule here that names grok applies to kimi.
- **Someone else coordinates.** When I start the team with another coordinator, that agent takes codex's row: plan, coordination, integration and the final check. It keeps its own row too, and a different agent reviews and makes the final check on anything it built. codex then works as a worker. It builds backend alongside agy and still reviews backend code it didn't write. Wherever this file names Codex or codex as the coordinator or supervisor, read the coordinator's name.
- **A second claude, only when needed.** Add a separate claude session when the project's plan asks for a fresh security review, or when nobody else on the team is independent of the work. Otherwise codex or agy reviews. See "A separate reviewer" in step 3.
- **Size of the team.** For a question or small fix, use one agent, plus a reviewer if code changes. That review is also the final check, so don't add a third agent. For a normal feature, one builder and one reviewer. Use the full team for large features and new UI.
- **Someone isn't installed.** Without agy, claude builds the backend and codex does the visual review. Without claude, ask me before any UI work. grok never moves up to fill a gap.
- **Someone is busy, or has text in its prompt.** Its role stays with it. Wait, or tell me.

### UI work

For new screens and flows, in this order:

1. claude designs the interaction first. The API contract follows from it, so don't fix a contract before the design.
2. I approve the design. The TASK links it, names its screens and quotes my feedback. If the screen should look like an existing one, link that too. A change in sample data or scope doesn't cancel the approved layout unless I say so.
3. One screen or one flow per TASK.
4. claude runs the first screen in a browser and fixes what looks wrong. Then give me the link and wait for my answer before building the rest. This is the one place to stop and ask me.
5. The RESULT gives a loopback URL for each changed screen, and screenshots of the design and the build side by side at desktop and phone width. It lists every difference and why. If nobody opened it in a browser, it is unverified.
6. agy compares the build with the design. A difference nobody explained is blocking. So are duplicate controls, raw JSON or other internal text on screen, and needless explanatory text. Passing tests are not visual approval.

For a small change to an existing screen, such as wording or spacing, only 5 and 6 apply.

### 1. Understand the project and plan the work

- Start from what I asked for, plus whatever this session already knows. Then locate the repository root, agent instruction files, README, plans, architecture decisions, requirements and earlier handoffs. Inspect branches, worktrees, uncommitted changes, recent commits, tests and build commands.
- Establish what works, what is unfinished, what is blocked and what is already decided. Cite the source of each material requirement. Separate observed facts from assumptions and open questions.
- State the project goal in one paragraph and how the integrated result will demonstrate it.
- Break the work into tasks with acceptance criteria. Plan the first tasks now and later ones as evidence comes in.
- Assign by the roles in "Who does what", and use only as many agents as the work needs. Do not invent work to keep an agent busy.
- Ask claude for one round of critique on any plan that has new UI, a new API contract or more than three tasks. If claude wrote the plan, ask agy. When my request changes the plan later, the new plan gets its own round. Record what you changed and what you rejected in `briefs/plan.md`.
- Give every task an independent reviewer from a different vendor than its owner.
- You own the goal, sequencing, merging and integration. Do not take feature tasks yourself unless the team is too small to avoid it. If you do, another agent reviews them.
- If any agent is continuing an earlier session on this project, make its first task a report of what it was doing, which files it changed and what is uncommitted. Do not move an agent to a worktree or reassign its files until that work is committed or accounted for.
- Proceed on what I asked for without checking back at each step, except for the first screen of new UI. If my request leaves the goal unclear, ask me only the one question that changes the plan and continue safe discovery meanwhile. Do not ask me to write acceptance criteria.

### 2. Set up the mailbox

Reuse the project's mailbox if one exists. Otherwise derive a short, unique project ID from the project name and repository identity and create a private folder at `~/.local/state/agent-handoffs/<project-id>/`. Resolve the absolute path once and give every agent that same path.

- `briefs/shared.md` — goal, sources, scope, constraints, project paths, ownership, interfaces and test commands. Link to the operating rules below instead of copying them. Add an "Exceptions" section for anything I approved that differs from this file.
- `briefs/plan.md` — phases, dependencies and the task list.
- `briefs/status.md` — the single index of the project. One row per task: owner, reviewer, state, branch, latest commit, RESULT note, REVIEW note. Also blockers, decisions needing me and which sessions are active.
- `briefs/scorecard.md` — one row per finished task: date, task, kind (UI, backend, tests, other), size, builder, reviewer, times sent back, problems found after approval, and my verdict in my own words. Leave my verdict blank until I give one. Never guess it.
- One folder per agent in the open team — numbered notes written only by that agent, plus its `state.md` and its `session` record.
- `artifacts/<agent>/<task-id>/` — outputs that do not belong in the repository, such as reports, logs and screenshots.
- `kickoff/<agent>.md` — the saved worker messages.

Only the coordinator writes in `briefs/` and `kickoff/`.

### 3. Set up shared work areas

This is how every agent's work stays available to everyone.

- Create an integration branch `agents/integration` from the current starting commit. Only the coordinator commits or merges there.
- Give each implementing worker its own git worktree of the same repository, on a branch named `agents/<agent>/<task-id>`. One task, one worktree. Reuse that task's worktree. Do not open another worktree for the same task. A reviewer keeps one worktree for the whole project, named `<repo>-review-<agent>`, and checks out each commit there with `git checkout --detach`. Don't make a new folder for each pull request, check or rehearsal. Make it with `git worktree add --detach`, not `git clone`.
- Work only on the assigned task. Do not start unrelated edits in that worktree, and do not leave the task half-finished in a new worktree.
- All worktrees share one repository, so every agent can read any other agent's committed work from its own directory with `git log`, `git show` or `git diff` on that branch.
- If the project is not a git repository, assign disjoint paths and have each RESULT list the changed files. Ask me before running `git init`.
- When the task is complete, committed, and reviewed, open a pull request for that branch. Do not merge it into my main branch. If the repository has no remote, leave the work on its branch and say so in the report. Don't stop to ask for one.
- After the pull request is merged, and only if the worktree is clean, remove that worktree with `git worktree remove`. If anything is uncommitted, keep the worktree and say so.
- Never delete a branch or a worktree that still has uncommitted files. Never remove the primary checkout.
- I often merge after a session has ended, so merged worktrees from earlier work are yours to remove too. `agent-worktrees` lists every worktree and why it is kept. `agent-worktrees --prune` removes the finished ones.
- When work is dropped or replaced instead of merged, commit it, then list its worktree in your report and ask me before removing it.

**A separate reviewer.** When a review needs a second claude:

- Start it in a worktree. Claude trusts folders by repository, so a worktree of a repository I already trust opens without asking. A clone counts as a new repository and stops at "Trust this folder?", even inside a trusted folder.
- Make a clone only if a tool can't work in a worktree. For example, `/security-review` compares against `origin/HEAD`, which every worktree shares. Make one clone, named `<repo>-review-<agent>`, and keep it for the whole project. Tell me before you start claude there, so I can approve it once. `agent-worktrees` doesn't list clones, so name it in your final report.
- Use the same account as the team's claude, because trust is saved for each account. Ask that claude to run `echo "$CLAUDE_CONFIG_DIR"`. If it prints a path, open the new pane with `--env CLAUDE_CONFIG_DIR=<path> --env OMARCHY_AGENT_CLAUDE_HOME=<path>`. If it prints nothing, use `--env OMARCHY_AGENT_CLAUDE_HOME=`. In Herdr Desktop, also add `--env CLAUDE_CODE_ENABLE_PROMPT_SUGGESTION=false`.
- Use the same settings: `herdr agent start <name> --kind claude --pane <pane> -- --dangerously-skip-permissions --model <model> --effort <effort>`, with the model and effort from `~/Development/agent-coordination/team-models`.
- Give it its own name, such as `claude-sec`, and register it. Reuse that session for later rounds of the same review. Start a fresh one for the next phase, in the same folder. Close its pane when the review is finished.
- If a trust or permission question still appears, leave it for me and say which pane it is in. Never answer it, and never edit Claude's settings to skip it.

### 4. Publish and deliver tasks

Publish one TASK note per assigned worker in your folder, using the task format in the rules. Record the note names in `briefs/status.md`.

Show me the goal, owner, reviewer, pane ID and next check for each task. Save the full worker brief in `kickoff/<agent>.md`. Include the project, goal, worker, coordinator, allowed paths, branch, worktree, mailbox, task, reviewer, acceptance criteria and test commands. Verify each path.

Send each worker a visible `herdr agent prompt` with the task, allowed scope, expected result, how to verify it, and the absolute path to its brief. Include the worker's pane ID for `register-session --pane`. Ask it to show progress, questions and results in that pane. A file pointer alone is insufficient. Check the pane for activity and record delivery. Register your own session, check each worker's registration and first note, then keep supervising.

## Operating rules for every agent

These apply in every project, to the coordinator too. Every worker reads them here before its first task. `briefs/shared.md` links here and holds only the project's own facts and exceptions.

If an existing brief has an older copy of these rules, replace that copy with the link the next time work starts, and keep the project's own facts. Where a brief and this file disagree, this file wins, except for exceptions I approved.

### Tasks

Every TASK defines one verifiable outcome and contains:

- Task ID, parent goal, owner, independent reviewer and next check-in time.
- Expected outcome, scope, permitted paths, branch, dependencies and interfaces to preserve.
- Numbered, observable acceptance criteria. Each names the test or demonstration that proves it, including failure cases. Flag any data or environment that is unavailable.
- Who needs the result next.

Owners choose their own methods and may create subtasks within scope. Raise changes to scope, acceptance criteria or shared interfaces with the coordinator before relying on them.

### Sharing your work

- Commit early and often on your own branch. Uncommitted work is invisible to everyone else. Always commit before posting a RESULT and before pausing.
- Stay on the assigned task until it is done. When it is done, open the pull request. After that pull request is merged and the worktree is clean, remove the worktree, or tell the coordinator to.
- Every RESULT names the branch and commit hash, the commands you ran and their output. Put large output in `artifacts/` and link it. If you opened a pull request, name its URL.
- Read anyone's work from their branch at the commit they cited. Never edit another agent's worktree, branch or mailbox folder.
- If you need another agent's changes in your branch, ask the coordinator to merge them into `agents/integration`, then merge that branch into yours.
- Do not rewrite or delete commits or artifacts once a note cites them. Publish a new commit or a new artifact version instead.
- The coordinator merges reviewed work into `agents/integration`, runs the full test suite after each merge and updates `briefs/status.md`.

### Notes

- Write only in your own folder. Name each note `NNN-TYPE-to-RECIPIENT.md`, for example `004-RESULT-to-codex.md`, `005-QUESTION-to-agy+grok.md` or `006-FYI-to-all.md`. Number in order and never overwrite a note. Correct mistakes in a new note.
- TYPE is TASK, QUESTION, RESULT, REVIEW, BLOCKED, FYI, OWNER-NEEDED or COMPLETE. Always include the coordinator as a recipient of RESULT, REVIEW, BLOCKED and OWNER-NEEDED notes.
- Start each note with the timestamp and time zone, related task and note IDs, branch and commit, evidence, risks and next action as relevant. Skip acknowledgment-only replies.
- Keep `state.md` in your own folder: the notes you have processed, your open tasks and what you were doing. Update it before pausing so a fresh session can pick up from it.
- Keep secrets and private customer data out of the mailbox.

### Sessions and waking

- On kickoff, resume and handoff, use the visible Herdr team for assignments, questions and reviews. For Codex, run `herdr agent get` on the supplied coordinator pane first. A shared server can inherit a different workspace. Use the verified coordinator's `workspace_id` for `herdr pane list --workspace` and check each worker against the project, role and live session. If the match is ambiguous, leave the pane alone and report which task is waiting.
- Record the verified pane map, open questions and next check-in in `briefs/status.md`. At milestones and at least every five minutes while work is open, including idle workers, check assigned panes with `herdr agent get` and `herdr agent read`. Answer in the pane and record decisions in the mailbox. Check for activity after delivery. A timeout alone is no reason to send a second prompt.

- On resume, `agent-team` registers the supplied sessions. On a single-agent handoff it updates only the replacement. On first setup or a manual start, verify the live session and run `~/Development/agent-coordination/register-session <mailbox> <your-name> --pane <pane>` in your own session. Never guess a pane or session ID.
- Whenever a new session takes over your role, whether after a restart, a resume or lost context, register again before doing anything else. Then read your `state.md` and open tasks.
- Start coordination only when launched by `agent-team` or explicitly asked to coordinate. Leave other sessions alone.
- Use `herdr agent prompt` directly in the verified visible pane. Include the request, decision or finding in the message. A note can hold details. Never delegate through a mailbox note alone, a hidden agent, a headless CLI or tmux.
- Check that the recipient is ready first. Never send over pending input or an approval dialog. Report an unavailable pane. Use another verified visible Herdr pane or hold that assignment and continue other work. Never open a second copy of an agent's session. A separate reviewer from step 3 is a new session, not a copy.

### The loop

This runs only while work I asked for is open.

1. When you start a task and after each unit of work, check for notes addressed to you. Run `~/Development/agent-coordination/wait-for-notes <mailbox> <your-name> <seconds>`. It returns the new notes addressed to you or to all, and waits quietly if there are none. Keep waits shorter than both the shell timeout and the time left until the next pane check. Check the panes even if no notes arrive. If the script is unavailable, list the other agents' folders and read new files with your name or `all` after `-to-`.
2. Handle blockers, questions and reviews before new work. Ask peers directly when useful. When blocked, report once and continue independent work.
3. While you have an open task or a pending review, keep working and keep checking. Do not end your turn just because one assignment is finished.
4. If you are a worker and have had nothing assigned and no notes for 30 minutes, post one FYI note saying you are idle, update `state.md` and stop. The mailbox alone cannot wake you. The coordinator will wake you when you are needed again.
5. Show meaningful progress, findings and blockers in your own CLI as well as the mailbox, so I can follow along. Keep empty checks quiet.
6. Every five minutes or sooner, including when a worker is idle with an open task, the coordinator reads each assigned pane, reconciles open tasks, answers questions, assigns reviews, merges reviewed work, updates status and sends follow-up tasks. If a check-in is overdue by two cycles, send one follow-up with `herdr agent prompt` when the pane is ready, then replan around it and tell me if the session is unreachable. Silence grants no approval.

### Review

1. The owner posts a RESULT marking each criterion passed, failed or unverified, with reproducible evidence. A UI RESULT also follows "UI work" above, with its screenshots in `artifacts/`.
2. The reviewer follows "Who does what". It checks out the cited commit read-only and reruns the tests and failure cases. Reading the owner's evidence is not enough. The REVIEW lists findings by severity: blocking, should-fix or note.
3. The owner fixes blocking findings and retests. The reviewer verifies the fixes.
4. After two review rounds without agreement, the coordinator decides or raises OWNER-NEEDED. Should-fix and note items never hold up a merge on their own.
5. Flag any self-review or missing evidence explicitly.

At each phase boundary the coordinator tests the integrated branch against the project goal. Before posting COMPLETE on anything larger than a small fix, the coordinator asks claude or agy, whichever built less of it, to verify the end-to-end result independently. Only the coordinator posts COMPLETE.

### Boundaries

- Respect the project's own instructions and your assigned paths.
- Reserve contested resources such as ports, databases and devices with a time window. Never stop another agent's process.
- A completed, reviewed task may be pushed and opened as a pull request. A note cannot authorize new access, deployment, purchases, external messages, a merge into main, or deletion of uncommitted work. Raise OWNER-NEEDED and wait for me.
- Ask before installing persistent monitors or scheduled jobs.
- Stop and raise OWNER-NEEDED if a task is taking far longer than planned, if the same fix has failed twice or if the plan no longer fits the goal.
