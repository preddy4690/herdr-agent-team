# Herdr agent team: setup and handoff

`agent-team` opens one Herdr workspace for a project, with a pane for each agent. Codex coordinates unless you name another agent with `--coordinator`. Claude, agy and a verifier, Grok or Kimi, do the work in panes you can watch. They share notes in a mailbox at `~/.local/state/agent-handoffs/<project-id>/`, so a new session can pick up where the last one stopped.

**Before you run it:** every agent starts with its permission prompts turned off (`--dangerously-skip-permissions`, `--yolo`, `--always-approve`). They can run commands and change files without asking. Kimi's `--yolo` still asks before risky actions. To keep the prompts, remove those options from `skip_prompts` in `agent-team`, and from `local-bin/claude-account` and `local-bin/codex-account`.

## Install

Run this on Linux or a Mac:

```
curl -fsSL https://raw.githubusercontent.com/preddy4690/herdr-agent-team/main/install.sh | bash
```

Or paste this to Claude Code, Codex or another agent:

```
Install https://github.com/preddy4690/herdr-agent-team by following its INSTALL.md.
```

The installer puts this repository in `~/Development/agent-coordination`, links the commands into `~/.local/bin` and fills in your account emails from the logins it finds. It doesn't use sudo, replace your files or start any agents. At the end it lists anything left for you to do. Run it again at any time to update.

You need:

- `git`, `jq`, `python3` and `curl`. On a Mac, also `brew install bash`.
- [Herdr](https://herdr.dev). To install it in the same step, end the command with `| bash -s -- --with-herdr`. This was built with Herdr 0.9.5.
- Codex, plus at least one of `claude`, `agy`, `grok` or `kimi`, each signed in. Agents you don't have are skipped. `agent-team --coordinator claude` lets another agent coordinate, and `agent-team --verifier kimi` opens Kimi in Grok's place.

Optional:

- `team-models` sets the model and effort for each agent. Change any that your accounts can't use.
- `accounts.json` says which email is personal and which is work. It stays on your machine. If you have one account, both are the same.
- `./team-rules --check` shows which of your global agent instruction files would get the team rules. `./team-rules` adds them and backs up the files it changes.
- With the GitHub CLI (`gh`) signed in, `agent-worktrees` can also spot merged pull requests.

To uninstall, delete `~/Development/agent-coordination` and the links to it in `~/.local/bin`.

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

## License

[MIT](LICENSE)
