#!/usr/bin/env bash
set -euo pipefail

# claude-pre-dev-setup bootstrap
# Copies scaffold into target project directory

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCAFFOLD_DIR="$SCRIPT_DIR/scaffold"
TARGET_DIR="${1:-.}"

# Resolve to absolute path
if [ -d "$TARGET_DIR" ]; then
  TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"
else
  mkdir -p "$TARGET_DIR"
  TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"
fi

echo "=== Claude Pre-Dev Setup ==="
echo "Target: $TARGET_DIR"
echo ""

# Check if .claude/ already exists
if [ -d "$TARGET_DIR/.claude" ]; then
  echo "Warning: $TARGET_DIR/.claude/ already exists."
  echo ""
  echo "  [a] Abort"
  echo "  [m] Merge (add missing files, keep existing)"
  echo "  [o] Overwrite (replace everything)"
  echo ""
  read -rp "Choose [a/m/o]: " choice
  case "$choice" in
    m|M)
      echo "Merging..."
      find "$SCAFFOLD_DIR/.claude" -type f | while read -r src; do
        rel="${src#$SCAFFOLD_DIR/}"
        dest="$TARGET_DIR/$rel"
        if [ ! -f "$dest" ]; then
          mkdir -p "$(dirname "$dest")"
          cp "$src" "$dest"
          echo "  + $rel"
        fi
      done
      ;;
    o|O)
      echo "Overwriting..."
      rm -rf "$TARGET_DIR/.claude"
      cp -r "$SCAFFOLD_DIR/.claude" "$TARGET_DIR/.claude"
      ;;
    *)
      echo "Aborted."
      exit 0
      ;;
  esac
else
  cp -r "$SCAFFOLD_DIR/.claude" "$TARGET_DIR/.claude"
fi

# Copy .mcp.json.example if it doesn't exist
if [ ! -f "$TARGET_DIR/.mcp.json.example" ] && [ -f "$SCAFFOLD_DIR/.mcp.json.example" ]; then
  cp "$SCAFFOLD_DIR/.mcp.json.example" "$TARGET_DIR/.mcp.json.example"
fi

# Create placeholder CLAUDE.md if none exists
if [ ! -f "$TARGET_DIR/CLAUDE.md" ]; then
  cat > "$TARGET_DIR/CLAUDE.md" << 'PLACEHOLDER'
# Project Name

> Run `/pre-dev-setup` in Claude Code to generate your full CLAUDE.md

This is a placeholder. The `/pre-dev-setup` skill will interview you about your project
and generate a comprehensive CLAUDE.md with:

- Project architecture and conventions
- Development rules and coding standards
- Verification loops
- Evolution protocol

## Quick Start

1. Open this project in Claude Code
2. Run `/pre-dev-setup`
3. Answer the interview questions
4. Your CLAUDE.md will be generated
PLACEHOLDER
fi

# Make scripts executable
find "$TARGET_DIR/.claude/scripts" -name "*.sh" -exec chmod +x {} \; 2>/dev/null || true
find "$TARGET_DIR/.claude/hooks" -name "*.py" -exec chmod +x {} \; 2>/dev/null || true

echo ""
echo "Done! Scaffold copied to $TARGET_DIR/.claude/"
echo ""
echo "Next steps:"
echo "  1. cd $TARGET_DIR"
echo "  2. Open Claude Code"
echo "  3. Run /pre-dev-setup"
echo ""
echo "Available commands after setup:"
echo "  /commit        - Conventional commit with co-author"
echo "  /pr            - Create PR with template compliance"
echo "  /plan          - Architecture-first planning"
echo "  /code-review   - Parallel code + security review"
echo "  /prd-init      - Initialize JSON-based PRD"
echo "  /ralph-loop    - Iterative development loop"
