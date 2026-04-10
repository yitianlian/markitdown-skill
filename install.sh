#!/usr/bin/env bash
# markitdown-skill installer
# One-line install: curl -fsSL https://raw.githubusercontent.com/yitianlian/markitdown-skill/main/install.sh | bash
set -euo pipefail

SKILL_NAME="markitdown"
SKILL_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/$SKILL_NAME"

echo "==> Installing markitdown CLI tool..."

# Detect package manager and install markitdown
if command -v uv &>/dev/null; then
    uv tool install 'markitdown[all]' 2>/dev/null || uv tool upgrade 'markitdown[all]' 2>/dev/null || true
elif command -v pipx &>/dev/null; then
    pipx install 'markitdown[all]' 2>/dev/null || pipx upgrade 'markitdown[all]' 2>/dev/null || true
elif command -v pip3 &>/dev/null; then
    pip3 install --user 'markitdown[all]' 2>/dev/null || pip3 install --user --break-system-packages 'markitdown[all]' 2>/dev/null || true
elif command -v pip &>/dev/null; then
    pip install --user 'markitdown[all]' 2>/dev/null || pip install --user --break-system-packages 'markitdown[all]' 2>/dev/null || true
else
    echo "ERROR: No Python package manager found. Install uv, pipx, or pip first."
    echo "  Quick fix: curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
fi

# Verify installation
if ! command -v markitdown &>/dev/null; then
    echo "WARNING: markitdown not found in PATH. You may need to restart your shell."
    echo "  Try: hash -r && markitdown --version"
fi

echo "==> Installing Claude Code skill..."
mkdir -p "$SKILL_DIR"

# Download SKILL.md
SKILL_URL="https://raw.githubusercontent.com/yitianlian/markitdown-skill/main/SKILL.md"
if command -v curl &>/dev/null; then
    curl -fsSL "$SKILL_URL" -o "$SKILL_DIR/SKILL.md"
elif command -v wget &>/dev/null; then
    wget -qO "$SKILL_DIR/SKILL.md" "$SKILL_URL"
fi

echo ""
echo "Done! markitdown skill installed."
echo "  Tool:  markitdown --version"
echo "  Skill: $SKILL_DIR/SKILL.md"
echo "  Usage: /markitdown path/to/file.pdf"
