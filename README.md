# Herdr agent team: setup and handoff

`agent-team` opens one Herdr workspace for a project, with a pane for each agent. Codex coordinates. Claude, agy and Grok do the work in panes you can watch. They share notes in a mailbox at `~/.local/state/agent-handoffs/<project-id>/`, so a new session can pick up where the last one stopped.

**Before you run it:** every agent starts with its permission prompts turned off (`--dangerously-skip-permissions`, `--yolo`, `--always-approve`). They can run commands and change files without asking. To keep the prompts, remove those options from `skip_prompts` in `agent-team`, and from `local-bin/claude-account` and `local-bin/codex-account`.

## Set up

1. Install [Herdr](https://github.com/herdrdev/herdr), `git`, `jq`, `python3`, and the agent CLIs you use. You need Codex and at least one of `claude`, `agy` or `grok`. Sign in to each one. This was built with Herdr 0.9.5 on Linux. On a Mac, also run `brew install bash`. With the GitHub CLI (`gh`) signed in, `agent-worktrees` can also spot merged pull requests.
2. Clone this repository to exactly `~/Development/agent-coordination`. The instructions refer to that path:
   ```
   git clone https://github.com/preddy4690/herdr-agent-team.git ~/Development/agent-coordination
   ```
3. Link the commands. `ln` stops if you already have a file with one of these names:
   ```
   mkdir -p ~/.local/bin
   cd ~/Development/agent-coordination
   ln -s "$PWD"/agent-team "$PWD"/agent-worktrees "$PWD"/local-bin/* ~/.local/bin/
   ```
   Make sure `~/.local/bin` is on your PATH.
4. In `accounts.json`, enter the emails you sign in to Claude and Codex with. Don't commit that change to a public copy. If you have one account, use it for both personal and work.
5. In `PROJECT-KICKOFF.md`, edit the **Team** line to list your agents. In `team-models`, set models your accounts can use.
6. Optional: `./team-rules --check` shows which of your global agent instruction files would get the team rules. `./team-rules` adds them and backs up the files it changes.

## Start a team

1. Run `herdr` in a terminal and leave it open.
2. In your project folder, run `agent-team --dry-run` to see what would open, then `agent-team`.
3. Codex says who is ready and waits. Nothing starts until you tell it what you want.

Run `agent-team` in the same project later to continue the saved sessions and mailbox. `agent-team --new` starts fresh sessions with the same mailbox.

## Hand off

To move Codex or Claude to your other account during a project, for example when one reaches its limit:

1. Quit that agent in its pane. Leave the pane and the rest of the team open.
2. From the project folder, run one of these:
   ```
   agent-team --handoff codex=work
   agent-team --handoff claude=personal
   ```

The new session opens in the same pane, reads the mailbox and carries on. This needs a mailbox, which Codex creates once you give the team its first real work.

## What to read

- `PROJECT-KICKOFF.md` has the roles, review rules and mailbox format. Codex gets all of it at every launch.
- `START-HERE.md` is a message template for a team you open by hand. `./open-template` opens it as a form.
- `agent-team --help` lists every option.

`--desktop` needs Herdr Desktop. Keeping two accounts signed in on one machine relies on Omarchy's agent accounts. Without Omarchy, plan on one account for each CLI.
