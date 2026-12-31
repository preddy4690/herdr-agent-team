# Instructions for an agent installing this

The user asked you to install the Herdr agent team. Do these steps in order.

1. Tell the user, before you run anything: the installer clones this repository to `~/Development/agent-coordination` and links commands into `~/.local/bin`. Once they start a team, its agents run commands and change files without asking permission.
2. Read `install.sh`, then run it:
   ```
   curl -fsSL https://raw.githubusercontent.com/preddy4690/herdr-agent-team/main/install.sh | bash
   ```
3. Go through what it prints under "Left for you". Ask before you install anything, including Herdr. The user has to sign in to each agent, so give them the command and wait. Run the installer again after each change until it prints "Ready."
4. If a file of theirs is in the way, show it to them and ask. Don't move, replace or delete it yourself.
5. If Herdr is running, run `agent-team --dry-run` in a project folder the user names, and show them the result.
6. Tell them how to start: run `herdr` in a terminal, then `agent-team` in a project folder.

Don't start a team yourself. Don't use `--with-rules` unless the user asks for it, because it edits their global agent instruction files.
