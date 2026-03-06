#!/usr/bin/env bash
set -euo pipefail

# OpenClaw Multi-Agent Template bootstrap
# Copies scaffold, templates, and docs into target project directory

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

echo "=== OpenClaw Multi-Agent Template ==="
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

# Copy templates directory
if [ -d "$SCAFFOLD_DIR/templates" ]; then
  if [ -d "$TARGET_DIR/templates" ]; then
    echo "Merging templates/..."
    find "$SCAFFOLD_DIR/templates" -type f | while read -r src; do
      rel="${src#$SCAFFOLD_DIR/}"
      dest="$TARGET_DIR/$rel"
      if [ ! -f "$dest" ]; then
        mkdir -p "$(dirname "$dest")"
        cp "$src" "$dest"
        echo "  + $rel"
      fi
    done
  else
    cp -r "$SCAFFOLD_DIR/templates" "$TARGET_DIR/templates"
  fi
fi

# Copy docs directory
if [ -d "$SCAFFOLD_DIR/docs" ]; then
  if [ -d "$TARGET_DIR/docs" ]; then
    echo "Merging docs/..."
    find "$SCAFFOLD_DIR/docs" -type f | while read -r src; do
      rel="${src#$SCAFFOLD_DIR/}"
      dest="$TARGET_DIR/$rel"
      if [ ! -f "$dest" ]; then
        mkdir -p "$(dirname "$dest")"
        cp "$src" "$dest"
        echo "  + $rel"
      fi
    done
  else
    cp -r "$SCAFFOLD_DIR/docs" "$TARGET_DIR/docs"
  fi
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

This is a placeholder. The `/pre-dev-setup` skill will interview you about your
multi-agent project and generate a comprehensive CLAUDE.md with:

- Multi-agent architecture (gateway, routing, isolation)
- Agent workspace standards (IDENTITY, SOUL, AGENTS, etc.)
- Security hardening (tool policies, sandbox, credentials)
- Docker deployment configuration
- Development rules and coding standards
- Verification loops and evolution protocol

## Quick Start

1. Open this project in Claude Code
2. Run `/pre-dev-setup`
3. Answer the 14 interview questions
4. Your full project structure will be generated
PLACEHOLDER
fi

# Make scripts executable
find "$TARGET_DIR/.claude/scripts" -name "*.sh" -exec chmod +x {} \; 2>/dev/null || true
find "$TARGET_DIR/.claude/hooks" -name "*.py" -exec chmod +x {} \; 2>/dev/null || true
find "$TARGET_DIR/templates" -name "*.sh*" -exec chmod +x {} \; 2>/dev/null || true

echo ""
echo "Done! Scaffold copied to $TARGET_DIR"
echo ""
echo "Directories created:"
echo "  .claude/       - Claude Code infrastructure (rules, agents, skills, commands, hooks)"
echo "  templates/     - Agent workspace + Docker + deployment templates"
echo "  docs/          - Architecture and security documentation"
echo ""
echo "Next steps:"
echo "  1. cd $TARGET_DIR"
echo "  2. Open Claude Code"
echo "  3. Run /pre-dev-setup"
echo ""
echo "Available commands after setup:"
echo "  /pre-dev-setup          - 14-question interview + project generation"
echo "  /new-agent              - Create a new OpenClaw agent"
echo "  /deploy-gateway         - Docker Compose build + deploy"
echo "  /health-check           - Gateway + agent health check"
echo "  /security-audit         - Full security audit"
echo "  /workspace-audit        - Audit all agent workspaces"
echo "  /add-agent-to-gateway   - Add agent to running gateway"
echo "  /commit                 - Conventional commit with co-author"
echo "  /pr                     - Create PR with template compliance"
echo "  /plan                   - Architecture-first planning"
echo "  /code-review            - Parallel code + security review"
echo ""
