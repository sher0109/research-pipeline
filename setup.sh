#!/usr/bin/env bash
# Installa il research pipeline nel progetto corrente

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="${1:-.}"
CLAUDE_DIR="$TARGET_DIR/.claude"

echo "Installing research pipeline into: $TARGET_DIR"

mkdir -p "$CLAUDE_DIR/agents" "$CLAUDE_DIR/commands"

cp "$SCRIPT_DIR/agents/"*.md "$CLAUDE_DIR/agents/"
cp "$SCRIPT_DIR/commands/"*.md "$CLAUDE_DIR/commands/"

echo ""
echo "Done. Files installed:"
echo "  $CLAUDE_DIR/agents/"
ls "$CLAUDE_DIR/agents/" | sed 's/^/    /'
echo "  $CLAUDE_DIR/commands/"
ls "$CLAUDE_DIR/commands/" | sed 's/^/    /'
echo ""
echo "Usage: /research-pipeline <topic>"
