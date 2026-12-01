#!/usr/bin/env bash
#
# Install the suse-techwriter agent and the SUSE skills from this repository
# into an OpenCode configuration directory. Existing agents and skills are
# kept, so this repository sits alongside everything else you have installed.
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
MODE=link
FORCE=0
DRY_RUN=0
UNINSTALL=0
CLAUDE_DIR_SET=0
TARGET_SET=0
installed=0
skipped=0
removed=0
had_conflict=0
CLAUDE=1
CLAUDE_DIR="$HOME/.claude"

usage() {
  cat <<'EOF'
Usage: ./install.sh [options]

Link the suse-techwriter agent and the SUSE skills from this repository into
an OpenCode configuration directory, and into ~/.claude when it exists. Entries
that already exist are kept. With --target, ~/.claude is left alone unless you
also pass --claude-dir.

Options:
  --target DIR   Configuration directory. Default: $XDG_CONFIG_HOME/opencode,
                 or ~/.config/opencode when XDG_CONFIG_HOME is unset.
  --claude-dir DIR
                 Claude Code configuration directory. Default: ~/.claude.
                 The Claude agent from claude/agents/ and the skills are
                 installed there only if the directory already exists.
  --no-claude    Do not touch the Claude Code directory.
  --copy         Copy the files instead of linking them.
  --force        Replace an entry that is in the way. A link is replaced. A
                 real file or directory is moved to <name>.bak-<timestamp>,
                 never deleted.
  --dry-run      Show what would happen and change nothing.
  --uninstall    Remove links created by this script. Entries that point
                 outside this repository, and copies, are left in place.
  -h, --help     Show this help.
EOF
}

run() {
  if [ "$DRY_RUN" -eq 1 ]; then
    printf 'would run: %s\n' "$*"
  else
    "$@"
  fi
}

expand_path() {
  case "$1" in
    "~") printf '%s\n' "$HOME" ;;
    "~/"*) printf '%s\n' "$HOME/${1#\~/}" ;;
    *) printf '%s\n' "$1" ;;
  esac
}

link_target_abs() {
  link=$1
  target=$(readlink "$link")
  case "$target" in
    /*) ;;
    *) target="$(dirname "$link")/$target" ;;
  esac
  if [ -e "$target" ]; then
    printf '%s/%s\n' "$(cd "$(dirname "$target")" && pwd -P)" "$(basename "$target")"
  else
    printf '%s\n' "$target"
  fi
}

prepare_dir() {
  [ -d "$1" ] && return 0
  if [ "$DRY_RUN" -eq 1 ]; then
    printf 'would create %s\n' "$1"
  else
    mkdir -p "$1"
  fi
}

install_entry() {
  src=$1
  dest=$2
  label=$3

  if [ ! -e "$src" ]; then
    printf 'skip %s: source is missing\n' "$label" >&2
    had_conflict=1
    skipped=$((skipped + 1))
    return 0
  fi

  if [ -L "$dest" ]; then
    if [ "$MODE" = link ] && [ "$(link_target_abs "$dest")" = "$src" ]; then
      printf 'ok    %s (already linked)\n' "$label"
      skipped=$((skipped + 1))
      return 0
    fi
    if [ "$FORCE" -eq 0 ]; then
      printf 'skip  %s: already linked elsewhere\n' "$label"
      printf '      %s -> %s\n' "$dest" "$(readlink "$dest")"
      printf '      rerun with --force to replace it\n'
      had_conflict=1
      skipped=$((skipped + 1))
      return 0
    fi
    run rm -f "$dest"
  elif [ -e "$dest" ]; then
    if [ "$FORCE" -eq 0 ]; then
      printf 'skip  %s: already exists\n' "$label"
      printf '      move it aside, or rerun with --force to back it up and replace it\n'
      had_conflict=1
      skipped=$((skipped + 1))
      return 0
    fi
    backup="$dest.bak-$(date +%Y%m%d%H%M%S)"
    run mv "$dest" "$backup"
    printf '      moved the existing entry to %s\n' "$backup"
  fi

  if [ "$MODE" = copy ]; then
    run cp -R "$src" "$dest"
    printf 'add   %s (copied)\n' "$label"
  else
    run ln -s "$src" "$dest"
    printf 'add   %s -> %s\n' "$label" "$src"
  fi
  installed=$((installed + 1))
}

uninstall_entry() {
  dest=$1
  label=$2

  if [ ! -L "$dest" ]; then
    if [ -e "$dest" ]; then
      printf 'keep  %s: not a link, remove it manually\n' "$label"
    fi
    return 0
  fi

  case "$(link_target_abs "$dest")" in
    "$SCRIPT_DIR"/*)
      run rm -f "$dest"
      printf 'rm    %s\n' "$label"
      removed=$((removed + 1))
      ;;
    *)
      printf 'keep  %s: points outside this repository\n' "$label"
      ;;
  esac
}

while [ $# -gt 0 ]; do
  case "$1" in
    --target)
      [ $# -ge 2 ] || { printf 'Missing value for --target\n' >&2; exit 2; }
      CONFIG_DIR=$(expand_path "$2")
      TARGET_SET=1
      shift 2
      ;;
    --claude-dir)
      [ $# -ge 2 ] || { printf 'Missing value for --claude-dir\n' >&2; exit 2; }
      CLAUDE_DIR=$(expand_path "$2")
      CLAUDE_DIR_SET=1
      shift 2
      ;;
    --no-claude) CLAUDE=0; shift ;;
    --copy) MODE=copy; shift ;;
    --force) FORCE=1; shift ;;
    --dry-run) DRY_RUN=1; shift ;;
    --uninstall) UNINSTALL=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
done

if [ "$UNINSTALL" -eq 1 ]; then
  [ "$MODE" = link ] || { printf -- '--uninstall removes links only, not copies\n' >&2; exit 2; }
fi

# sync_dir CONFIG_DIR AGENTS_SRC_DIR
# Install into (or remove from) one configuration directory.
sync_dir() {
  dir=$1
  agents_src=$2

  if [ "$UNINSTALL" -eq 1 ]; then
    printf 'Removing from %s\n\n' "$dir"
  else
    if [ -e "$dir" ] && [ ! -d "$dir" ]; then
      printf 'Target exists and is not a directory: %s\n' "$dir" >&2
      exit 2
    fi
    printf 'Installing into %s\n\n' "$dir"
    prepare_dir "$dir"
    prepare_dir "$dir/agents"
    prepare_dir "$dir/skills"
  fi

  for src in "$agents_src"/*.md; do
    [ -e "$src" ] || continue
    name=$(basename "$src")
    if [ "$UNINSTALL" -eq 1 ]; then
      uninstall_entry "$dir/agents/$name" "agents/$name"
    else
      install_entry "$src" "$dir/agents/$name" "agents/$name"
    fi
  done

  for src in "$SCRIPT_DIR"/skills/*/; do
    [ -d "$src" ] || continue
    src=${src%/}
    name=$(basename "$src")
    if [ ! -f "$src/SKILL.md" ]; then
      printf 'skip skills/%s: no SKILL.md\n' "$name" >&2
      continue
    fi
    if [ "$UNINSTALL" -eq 1 ]; then
      uninstall_entry "$dir/skills/$name" "skills/$name"
    else
      install_entry "$src" "$dir/skills/$name" "skills/$name"
    fi
  done
  printf '\n'
}

if [ "$TARGET_SET" -eq 1 ] && [ "$CLAUDE_DIR_SET" -eq 0 ]; then
  CLAUDE=0
fi

sync_dir "$CONFIG_DIR" "$SCRIPT_DIR/agents"

if [ "$CLAUDE" -eq 1 ]; then
  if [ -d "$CLAUDE_DIR" ]; then
    sync_dir "$CLAUDE_DIR" "$SCRIPT_DIR/claude/agents"
  else
    printf 'Skipping Claude Code: %s does not exist\n\n' "$CLAUDE_DIR"
  fi
fi

if [ "$UNINSTALL" -eq 1 ]; then
  printf 'Removed %d. Run "opencode reload" (and restart Claude Code) to pick up the change.\n' "$removed"
  exit 0
fi

printf 'Installed %d, skipped %d.\n' "$installed" "$skipped"
if [ "$had_conflict" -eq 1 ]; then
  printf 'Some entries were left alone. Resolve them, or rerun with --force.\n'
  exit 1
fi
printf 'Run "opencode reload" (and restart Claude Code, if installed there) to pick up the changes.\n'
