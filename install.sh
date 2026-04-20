#!/usr/bin/env bash
# install.sh — register Study Vault as a local Claude Code plugin.
#
# What this does:
#   1. Symlinks this repo into ~/.claude/plugins/study-vault so Claude Code
#      discovers it as a user-installed plugin.
#   2. Verifies the plugin manifest is present.
#
# After running, restart Claude Code. The three skills will be available as:
#   /study-vault:ingest
#   /study-vault:session
#   /study-vault:review
#
# To uninstall: remove the symlink at ~/.claude/plugins/study-vault.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGINS_DIR="${CLAUDE_PLUGINS_DIR:-$HOME/.claude/plugins}"
PLUGIN_NAME="study-vault"
TARGET="$PLUGINS_DIR/$PLUGIN_NAME"
MANIFEST="$REPO_ROOT/.claude-plugin/plugin.json"

echo "Study Vault installer"
echo "  repo:    $REPO_ROOT"
echo "  target:  $TARGET"
echo

if [[ ! -f "$MANIFEST" ]]; then
  echo "Error: plugin manifest not found at $MANIFEST" >&2
  echo "This install script must be run from inside the study_vault repo." >&2
  exit 1
fi

mkdir -p "$PLUGINS_DIR"

if [[ -L "$TARGET" ]]; then
  current="$(readlink "$TARGET")"
  if [[ "$current" == "$REPO_ROOT" ]]; then
    echo "Already linked. Nothing to do."
  else
    echo "Replacing existing symlink (was $current)"
    rm "$TARGET"
    ln -s "$REPO_ROOT" "$TARGET"
    echo "Linked $TARGET -> $REPO_ROOT"
  fi
elif [[ -e "$TARGET" ]]; then
  echo "Error: $TARGET exists and is not a symlink." >&2
  echo "Refusing to overwrite. Move or remove it manually and re-run." >&2
  exit 1
else
  ln -s "$REPO_ROOT" "$TARGET"
  echo "Linked $TARGET -> $REPO_ROOT"
fi

# Clean up legacy installs from a previous version of this repo that symlinked
# each skill directly into ~/.claude/skills/.
LEGACY_SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
for legacy in study-vault-ingest study-vault-session study-vault-review; do
  legacy_path="$LEGACY_SKILLS_DIR/$legacy"
  if [[ -L "$legacy_path" ]]; then
    echo "Removing legacy symlink: $legacy_path"
    rm "$legacy_path"
  fi
done

echo
echo "Installed. Restart Claude Code, then invoke:"
echo "  /study-vault:ingest    (add a book)"
echo "  /study-vault:session   (study a passage)"
echo "  /study-vault:review    (review prior learning)"
echo
echo "If the skills do not appear after restart, check that the plugin is"
echo "enabled in ~/.claude/settings.json under 'enabledPlugins', or run it"
echo "one-off for a single session with:"
echo "  claude --plugin-dir $REPO_ROOT"
