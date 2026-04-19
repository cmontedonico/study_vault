#!/usr/bin/env bash
# install.sh — symlinks Study Vault skills into ~/.claude/skills/
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$REPO_ROOT/skills"
SKILLS_DST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

if [[ ! -d "$SKILLS_SRC" ]]; then
  echo "Error: skills/ not found in $REPO_ROOT" >&2
  exit 1
fi

mkdir -p "$SKILLS_DST"

echo "Installing Study Vault skills to $SKILLS_DST"
echo

for skill_dir in "$SKILLS_SRC"/*/; do
  skill_name="$(basename "$skill_dir")"
  target="$SKILLS_DST/$skill_name"

  if [[ -L "$target" ]]; then
    current="$(readlink "$target")"
    if [[ "$current" == "$skill_dir"* ]] || [[ "$current" == *"/$skill_name" ]]; then
      echo "  already linked: $skill_name"
      continue
    else
      echo "  replacing symlink: $skill_name (was $current)"
      rm "$target"
    fi
  elif [[ -e "$target" ]]; then
    echo "Error: $target exists and is not a symlink." >&2
    echo "Refusing to overwrite. Move or remove it manually and re-run." >&2
    exit 1
  fi

  ln -s "${skill_dir%/}" "$target"
  echo "  linked: $skill_name -> ${skill_dir%/}"
done

echo
echo "Done. Skills available in Claude Code:"
echo "  - study-vault:ingest"
echo "  - study-vault:session"
echo "  - study-vault:review"
echo
echo "Next: open Claude Code and run one of them."
echo "If you do not yet have a vault, the first skill you run will help you bootstrap one."
