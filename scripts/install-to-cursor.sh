#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="${CURSOR_SKILLS_DIR:-$HOME/.cursor/skills}/refinement-for-all-plans"
mkdir -p "$DEST"
cp "$ROOT/skill/"*.md "$DEST/"
echo "Installed skill → $DEST"
echo "Optional: copy cursor/hooks and cursor/rules into your project .cursor/ directory"
