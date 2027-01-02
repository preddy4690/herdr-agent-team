#!/usr/bin/env bash
# Install or update the Herdr agent team.
#
#   curl -fsSL https://raw.githubusercontent.com/preddy4690/herdr-agent-team/main/install.sh | bash
#
# Options go after "bash -s --":
#   --with-herdr   also install Herdr with its official installer, if it is missing
#   --with-rules   also add the team rules to your global agent instruction files
#
# It clones the repository to ~/Development/agent-coordination, links the commands
# into ~/.local/bin and fills in accounts.json from the logins it finds. It asks no
# questions, needs no sudo, replaces no file of yours and starts no agents. It is
# safe to run again: that updates the clone and fills in what was missing.
set -euo pipefail

main() {
  local repo=${AGENT_TEAM_REPO:-https://github.com/preddy4690/herdr-agent-team.git}
  local dir=$HOME/Development/agent-coordination bin=$HOME/.local/bin
  local with_herdr=false with_rules=false arg c target name missing="" left="" workers=""
  for arg in "$@"; do
    case "$arg" in
      --with-herdr) with_herdr=true ;;
      --with-rules) with_rules=true ;;
      *) echo "Unknown option: $arg. Use --with-herdr or --with-rules." >&2; exit 2 ;;
    esac
  done
  todo() { left="$left
  - $1"; }

  for c in git jq python3; do command -v "$c" >/dev/null 2>&1 || missing="$missing $c"; done
  if [ -n "$missing" ]; then
    echo "Install these first, then run this again:$missing" >&2; exit 1
  fi

  # Get the files, or update them.
  if [ -d "$dir/.git" ]; then
    case "$(git -C "$dir" remote get-url origin 2>/dev/null || true)" in
      "$repo"|*/herdr-agent-team|*/herdr-agent-team.git) ;;
      *) echo "$dir is a different repository, so nothing was changed." >&2; exit 1 ;;
    esac
    git -C "$dir" pull --quiet --ff-only </dev/null || {
      echo "Could not update $dir. If you changed files there, commit or undo those changes, then run this again." >&2; exit 1; }
    echo "Updated $dir"
  elif [ -e "$dir" ] && [ -n "$(ls -A "$dir")" ]; then
    echo "$dir already exists and isn't a clone of this repository, so nothing was changed." >&2
    echo "To install here, move it first: mv \"$dir\" \"$dir.old\"" >&2; exit 1
  else
    mkdir -p "$(dirname "$dir")"
    git clone --quiet "$repo" "$dir" </dev/null
    echo "Installed $dir"
  fi

  mkdir -p "$bin"
  for target in "$dir/agent-team" "$dir/agent-worktrees" "$dir"/local-bin/*; do
    name=$(basename "$target")
    [ "$(readlink "$bin/$name" 2>/dev/null || true)" != "$target" ] || continue
    if [ -e "$bin/$name" ] || [ -L "$bin/$name" ]; then
      todo "$bin/$name is your own file, so it was left alone. The team needs its version: $target"
    else ln -s "$target" "$bin/$name"; fi
  done
  echo "Linked the commands into $bin"
  case ":$PATH:" in *":$bin:"*) ;; *) todo "Add ~/.local/bin to your PATH, then open a new terminal." ;; esac

  if $with_herdr && ! command -v herdr >/dev/null 2>&1; then
    curl -fsSL https://herdr.dev/install.sh | sh || todo "The Herdr installer failed. See https://herdr.dev/docs/"
    hash -r; PATH=$PATH:$bin
  fi
  command -v herdr >/dev/null 2>&1 || todo "Install Herdr: curl -fsSL https://herdr.dev/install.sh | sh"
  if [ "$(uname)" = Darwin ] && [ ! -x /opt/homebrew/bin/bash ] && [ ! -x /usr/local/bin/bash ]; then
    todo "Install a newer bash: brew install bash"
  fi
  command -v codex >/dev/null 2>&1 || todo "Install Codex. It coordinates the team."
  for c in claude agy grok kimi; do ! command -v "$c" >/dev/null 2>&1 || workers="$workers $c"; done
  [ -n "$workers" ] || todo "Install at least one of claude, agy, grok or kimi."

  fill_accounts "$dir"
  for c in codex claude; do
    if command -v "$c" >/dev/null 2>&1 && ! "$dir/account-home" "$c" personal >/dev/null 2>&1; then
      todo "Sign in to $c, then run this again. If you are signed in, check its email in $dir/accounts.json."
    fi
  done

  if $with_rules; then "$dir/team-rules"; fi

  echo
  if [ -n "$left" ]; then echo "Left for you:$left"; else echo "Ready."; fi
  cat <<'NEXT'

To start: run herdr in a terminal. Then, in a project folder, run
  agent-team --dry-run    to see what would open
  agent-team              to open the team

Agents in the team run commands and change files without asking permission.
The README says how to turn the prompts back on.
NEXT
}

# Write the emails found in this machine's logins. Emails already there are kept.
fill_accounts() {
  python3 - "$1" <<'PY'
import json, os, subprocess, sys
folder = sys.argv[1]
path = os.path.join(folder, "accounts.json")
state = os.environ.get("XDG_STATE_HOME") or os.path.expanduser("~/.local/state")


def load(name):
    try:
        with open(name) as f:
            data = json.load(f)
            return data if isinstance(data, dict) else {}
    except FileNotFoundError:
        return {}
    except (OSError, ValueError) as problem:
        sys.exit(f"Could not read {name}: {problem}")


saved, found = load(path), {}
for who in ("claude", "codex"):
    # Omarchy can keep more than one account. Its first one is personal here.
    known = load(os.path.join(state, "omarchy/agents/accounts", who + ".json")).get("accounts") or []
    main = next((a.get("email") for a in known if a.get("primary")), "")
    work = next((a.get("email") for a in known if (a.get("label") or "").lower() == "work"), "")
    if not main:
        main = subprocess.run([os.path.join(folder, "account-home"), who, "--email", "-"],
                              capture_output=True, text=True).stdout.strip()
    old = saved.get(who) or {}
    main = old.get("personal") or main or ""
    found[who] = {"personal": main, "work": old.get("work") or work or main}
if found != saved:
    with open(path, "w") as f:
        json.dump(found, f, indent=2)
        f.write("\n")
print("Accounts: " + ", ".join(f"{w} {found[w]['personal'] or '(not signed in)'}" for w in found))
PY
}

main "$@"
