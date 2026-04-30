#!/bin/bash
set -u

cd "$(dirname "$0")"

echo "============================================================"
echo "  Claude Code Setup (macOS)  -  k2-toolbox"
echo "============================================================"
echo
echo "This installer will:"
echo "  1. Download and install Claude Code via the official installer"
echo "  2. Create \$HOME/.claude/skills/ for your Skill library"
echo
read -n 1 -s -r -p "Press any key to continue (Ctrl+C to abort)..."
echo
echo

echo "[1/2] Running official Claude Code installer..."
echo
if ! curl -fsSL https://claude.ai/install.sh | bash; then
  echo
  echo "Installation FAILED. See manual/05_troubleshooting.md"
  read -n 1 -s -r -p "Press any key to close..."
  exit 1
fi

echo
echo "[2/2] Preparing \$HOME/.claude/skills/ ..."
if [ ! -d "$HOME/.claude/skills" ]; then
  mkdir -p "$HOME/.claude/skills"
  echo "  Created: $HOME/.claude/skills"
else
  echo "  Already exists: $HOME/.claude/skills"
fi

echo
echo "============================================================"
echo "  DONE."
echo "============================================================"
echo
echo "Next steps:"
echo "  1. Close this window"
echo "  2. Open a NEW Terminal window"
echo "  3. Run:  claude"
echo "  4. Sign in to your Anthropic account when prompted"
echo
echo "See manual/03_first_run.md for the first-run flow."
echo
read -n 1 -s -r -p "Press any key to close..."
echo
