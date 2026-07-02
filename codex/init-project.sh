#!/usr/bin/env bash
# Initialize the Codex-first project structure in an existing project.
#
# Usage:
#   ./codex/init-project.sh /path/to/project
#   ./codex/init-project.sh --force /path/to/project

set -euo pipefail

usage() {
    echo "Usage: $0 [--force] /path/to/project"
    echo ""
    echo "Creates:"
    echo "  .codex/context.md"
    echo "  specs/"
    echo "  knowledge/decisions/"
    echo "  knowledge/patterns/"
    echo "  knowledge/fixes/"
}

FORCE=0

if [ "${1:-}" = "--help" ] || [ "${1:-}" = "-h" ]; then
    usage
    exit 0
fi

if [ "${1:-}" = "--force" ]; then
    FORCE=1
    shift
fi

if [ "$#" -ne 1 ]; then
    usage
    exit 1
fi

PROJECT_DIR="$1"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TEMPLATE="$SCRIPT_DIR/context-template.md"

if [ ! -f "$TEMPLATE" ]; then
    echo "ERROR: Missing template: $TEMPLATE" >&2
    exit 1
fi

mkdir -p "$PROJECT_DIR"

PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"
CONTEXT_DIR="$PROJECT_DIR/.codex"
CONTEXT_FILE="$CONTEXT_DIR/context.md"

echo "=== Initializing Codex project context ==="
echo "Project: $PROJECT_DIR"
echo ""

mkdir -p \
    "$CONTEXT_DIR" \
    "$PROJECT_DIR/specs" \
    "$PROJECT_DIR/knowledge/decisions" \
    "$PROJECT_DIR/knowledge/patterns" \
    "$PROJECT_DIR/knowledge/fixes"

if [ -f "$CONTEXT_FILE" ] && [ "$FORCE" -ne 1 ]; then
    echo "SKIP: .codex/context.md already exists"
    echo "      Use --force to overwrite it from the template."
else
    cp "$TEMPLATE" "$CONTEXT_FILE"
    echo "WRITE: .codex/context.md"
fi

echo "OK: specs/"
echo "OK: knowledge/decisions/"
echo "OK: knowledge/patterns/"
echo "OK: knowledge/fixes/"
echo ""
echo "Next: edit .codex/context.md with stack, commands, conventions, and risks."
