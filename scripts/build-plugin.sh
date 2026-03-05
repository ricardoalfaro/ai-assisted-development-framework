#!/usr/bin/env bash
# build-plugin.sh — Assemble claude-code-plugin/ from three sources:
#   1. claude-code/           → skills, agents, hooks, appendix, templates
#   2. framework/             → appendix, templates, docs
#   3. scripts/plugin-sources/ → plugin.json, hooks.json, /setup, CLAUDE.md, knowledge
#
# Usage: ./scripts/build-plugin.sh
# Run from the repository root.

set -euo pipefail

# Resolve repo root (one level up from this script's directory)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

CLAUDE_CODE="$REPO_ROOT/claude-code"
FRAMEWORK="$REPO_ROOT/framework"
PLUGIN_SOURCES="$REPO_ROOT/scripts/plugin-sources"
TARGET="$REPO_ROOT/claude-code-plugin"

echo "=== Building claude-code-plugin ==="
echo "  Source 1: $CLAUDE_CODE"
echo "  Source 2: $FRAMEWORK"
echo "  Source 3: $PLUGIN_SOURCES"
echo "  Target:   $TARGET"
echo ""

# ------------------------------------------------------------------
# Step 1: Clean target
# ------------------------------------------------------------------
echo "Step 1: Cleaning target directory..."
rm -rf "$TARGET"
mkdir -p "$TARGET"

# ------------------------------------------------------------------
# Step 2: Copy plugin-specific source files
# ------------------------------------------------------------------
echo "Step 2: Copying plugin-specific source files..."

# plugin.json
mkdir -p "$TARGET/.claude-plugin"
cp "$PLUGIN_SOURCES/.claude-plugin/plugin.json" "$TARGET/.claude-plugin/plugin.json"

# hooks.json
mkdir -p "$TARGET/hooks"
cp "$PLUGIN_SOURCES/hooks/hooks.json" "$TARGET/hooks/hooks.json"

# /setup skill
mkdir -p "$TARGET/skills/setup"
cp "$PLUGIN_SOURCES/skills/setup/SKILL.md" "$TARGET/skills/setup/SKILL.md"

# knowledge index
mkdir -p "$TARGET/knowledge"
cp "$PLUGIN_SOURCES/knowledge/index.md" "$TARGET/knowledge/index.md"

# Plugin CLAUDE.md
cp "$PLUGIN_SOURCES/CLAUDE.md" "$TARGET/CLAUDE.md"

# ------------------------------------------------------------------
# Step 3: Copy skills (all except bootstrap)
# ------------------------------------------------------------------
echo "Step 3: Copying skills (excluding bootstrap)..."
mkdir -p "$TARGET/skills"
for skill_dir in "$CLAUDE_CODE/.claude/skills"/*/; do
    skill_name="$(basename "$skill_dir")"
    if [ "$skill_name" = "bootstrap" ]; then
        continue
    fi
    cp -R "$skill_dir" "$TARGET/skills/$skill_name"
done

# ------------------------------------------------------------------
# Step 4: Copy agents
# ------------------------------------------------------------------
echo "Step 4: Copying agents..."
cp -R "$CLAUDE_CODE/agents" "$TARGET/agents"

# ------------------------------------------------------------------
# Step 5: Copy hook scripts
# ------------------------------------------------------------------
echo "Step 5: Copying hook scripts..."
mkdir -p "$TARGET/hooks/scripts"
for hook_script in "$CLAUDE_CODE/.claude/hooks"/*.sh; do
    cp "$hook_script" "$TARGET/hooks/scripts/$(basename "$hook_script")"
done

# ------------------------------------------------------------------
# Step 6: Copy templates
# ------------------------------------------------------------------
echo "Step 6: Copying templates..."
mkdir -p "$TARGET/templates"

# Plugin-specific claude-md-template from plugin-sources
cp "$PLUGIN_SOURCES/templates/claude-md-template.md" "$TARGET/templates/claude-md-template.md"

# 6 generic templates from framework
for tmpl in "$FRAMEWORK/templates"/*.md; do
    cp "$tmpl" "$TARGET/templates/$(basename "$tmpl")"
done

# ------------------------------------------------------------------
# Step 7: Copy appendix
# ------------------------------------------------------------------
echo "Step 7: Copying appendix..."
mkdir -p "$TARGET/appendix"

# 3 from claude-code
for appendix_file in "$CLAUDE_CODE/appendix"/*.md; do
    cp "$appendix_file" "$TARGET/appendix/$(basename "$appendix_file")"
done

# 3 from framework
for appendix_file in "$FRAMEWORK/appendix"/*.md; do
    cp "$appendix_file" "$TARGET/appendix/$(basename "$appendix_file")"
done

# ------------------------------------------------------------------
# Step 8: Copy docs (layer deep-dives)
# ------------------------------------------------------------------
echo "Step 8: Copying docs..."
mkdir -p "$TARGET/docs"
for doc_file in "$FRAMEWORK/docs"/*.md; do
    cp "$doc_file" "$TARGET/docs/$(basename "$doc_file")"
done

# ------------------------------------------------------------------
# Step 9: Copy rules (bundled for /setup to copy to projects)
# ------------------------------------------------------------------
echo "Step 9: Copying rules..."
mkdir -p "$TARGET/rules"
for rule_file in "$CLAUDE_CODE/.claude/rules"/*.md; do
    cp "$rule_file" "$TARGET/rules/$(basename "$rule_file")"
done

# ------------------------------------------------------------------
# Step 10: Resolve ../framework/ references
# ------------------------------------------------------------------
echo "Step 10: Resolving path references in .md files..."

# Find all .md files in the target and replace path prefixes
find "$TARGET" -name "*.md" -type f -exec sed -i '' \
    -e 's|\.\./framework/appendix/|appendix/|g' \
    -e 's|\.\./framework/templates/|templates/|g' \
    -e 's|\.\./framework/docs/|docs/|g' \
    -e 's|\.\./framework/AI-ASSISTED-DEVELOPMENT-FRAMEWORK\.md|docs/|g' \
    -e 's|\.\./framework/||g' \
    -e 's|\.claude/skills/|skills/|g' \
    {} +

# ------------------------------------------------------------------
# Step 11: Set permissions
# ------------------------------------------------------------------
echo "Step 11: Setting script permissions..."
chmod +x "$TARGET/hooks/scripts"/*.sh

# ------------------------------------------------------------------
# Step 12: Verify
# ------------------------------------------------------------------
echo ""
echo "=== Verification ==="

# Check for remaining ../framework/ references
remaining=$(grep -rl '\.\./framework/' "$TARGET" 2>/dev/null || true)
if [ -n "$remaining" ]; then
    echo "WARNING: ../framework/ references remain in:"
    echo "$remaining"
else
    echo "PASS: No ../framework/ references found"
fi

# Count components
skill_count=$(find "$TARGET/skills" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')
agent_count=$(find "$TARGET/agents" -name "AGENT.md" | wc -l | tr -d ' ')
rule_count=$(find "$TARGET/rules" -name "*.md" | wc -l | tr -d ' ')
hook_count=$(find "$TARGET/hooks/scripts" -name "*.sh" | wc -l | tr -d ' ')
template_count=$(find "$TARGET/templates" -name "*.md" | wc -l | tr -d ' ')
appendix_count=$(find "$TARGET/appendix" -name "*.md" | wc -l | tr -d ' ')
doc_count=$(find "$TARGET/docs" -name "*.md" | wc -l | tr -d ' ')

echo ""
echo "Component counts:"
echo "  Skills:    $skill_count"
echo "  Agents:    $agent_count"
echo "  Rules:     $rule_count"
echo "  Hooks:     $hook_count"
echo "  Templates: $template_count"
echo "  Appendix:  $appendix_count"
echo "  Docs:      $doc_count"

# Verify plugin.json has hooks field
if grep -q '"hooks"' "$TARGET/.claude-plugin/plugin.json"; then
    echo ""
    echo "PASS: plugin.json has hooks field"
else
    echo ""
    echo "WARNING: plugin.json missing hooks field"
fi

echo ""
echo "=== Build complete ==="
