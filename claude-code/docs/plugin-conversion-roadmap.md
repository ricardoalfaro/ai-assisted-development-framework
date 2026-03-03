# Plugin Conversion Roadmap

> Actionable roadmap for converting the AI-Assisted Development Framework from a project configuration to a formal Claude Code plugin. Expands on `plugin-conversion-guide.md` with detailed steps, rationale, and verification.

## 1. Two Distribution Paths

The framework supports two distribution models. Both are valid; one is available now, the other is a future goal.

| Path | How Users Get It | Status |
|------|-----------------|--------|
| **Public repo** (clone + `/bootstrap`) | Users clone the repo, run `/bootstrap <path> "description"` to copy framework into their project | Ready now |
| **Formal plugin** (`/plugin install`) | Users install the plugin, run `/setup` to bootstrap non-portable components | Future (this roadmap) |

**Both paths coexist.** The repo-clone path continues to work for users who prefer it. The plugin path adds a more standard distribution channel. `/bootstrap` stays for repo users; `/setup` is added for plugin users.

The engineering patterns behind `/bootstrap` (pre/post validation, short-circuit sync, idempotent operations) are captured in `knowledge/` and remain valuable regardless of distribution model.

## 2. Current State

**Version:** 0.6.0 (project configuration, not yet a distributable plugin)

| Component | Count | Location |
|-----------|-------|----------|
| Workflow skills | 21 | `.claude/skills/{name}/SKILL.md` |
| Infrastructure skills | 10 | `.claude/skills/{name}/SKILL.md` |
| Agents | 21 | `agents/{category}/{name}/AGENT.md` |
| Rules | 4 | `.claude/rules/*.md` |
| Hooks | 3 | `.claude/hooks/*.sh` |
| Templates | 7 | `templates/*.md` |
| Knowledge entries | 13 | `knowledge/` |

**How it works today:** When a developer opens this repo in Claude Code, everything is auto-discovered — CLAUDE.md provides instructions, rules are always active, skills appear as `/` commands, hooks fire on lifecycle events. No installation step needed.

**Limitation:** This only works when working _inside_ this repo. To use the framework in another project, users must run `/bootstrap` to copy everything over.

## 3. Gap Analysis

When converting to a formal plugin, some components travel with the installation and others don't.

| Component | Travels with Plugin? | Solution |
|-----------|---------------------|----------|
| Skills (`.claude/skills/`) | Yes | No change needed |
| Agents (`agents/`) | Partially | Add explicit paths to `plugin.json` (nested dirs may not auto-discover) |
| Rules (`.claude/rules/`) | No | `/setup` copies them to target project |
| CLAUDE.md | No | `/setup` generates from template |
| Hooks (`.claude/settings.json`) | No (wrong format) | Convert to `hooks/hooks.json` with plugin paths |
| Knowledge (`knowledge/`) | No | `/setup` creates directory structure |
| Memory (`.claude/memory/`) | No | `/setup` creates directories |
| Templates (`templates/`) | Yes | No change needed |

**Key insight:** Rules, CLAUDE.md, and project-level hooks are the backbone of L1 (Context) and L4 (Execution) but don't travel with plugin installations. The `/setup` skill bridges this gap.

## 4. Conversion Steps

### Step 1: Expand `plugin.json`

**Priority:** Must
**File:** `.claude-plugin/plugin.json`
**Dependencies:** None

Add author, repository, license, keywords, and hooks path:

```json
{
  "name": "ai-dev-framework",
  "version": "1.0.0",
  "description": "7-Layer AI-Assisted Development Framework",
  "author": {
    "name": "<author-name>",
    "url": "<author-url>"
  },
  "repository": "https://github.com/<owner>/ai-assisted-development-framework",
  "license": "MIT",
  "keywords": ["framework", "ai-development", "orchestration", "compounding"],
  "hooks": "./hooks/hooks.json"
}
```

**Rationale:** The current `plugin.json` has only name, version, and description. The plugin ecosystem expects author info, license, and hooks path for discoverability and trust.

**Verification:** `claude --plugin-dir .` loads without errors; plugin metadata visible in `/plugin` list.

### Step 2: Create `hooks/hooks.json`

**Priority:** Must
**File:** `hooks/hooks.json` (new)
**Dependencies:** None

Convert from `.claude/settings.json` format to plugin hook format:

```json
{
  "SessionStart": [
    {
      "matcher": "",
      "hooks": [
        {
          "type": "command",
          "command": "${CLAUDE_PLUGIN_ROOT}/hooks/scripts/session-start.sh",
          "timeout": 5
        }
      ]
    }
  ],
  "PreCompact": [
    {
      "matcher": "",
      "hooks": [
        {
          "type": "command",
          "command": "${CLAUDE_PLUGIN_ROOT}/hooks/scripts/pre-compact-save.sh",
          "timeout": 10
        }
      ]
    }
  ],
  "Stop": [
    {
      "matcher": "",
      "hooks": [
        {
          "type": "command",
          "command": "${CLAUDE_PLUGIN_ROOT}/hooks/scripts/session-end-persist.sh",
          "timeout": 5
        }
      ]
    }
  ]
}
```

**Rationale:** Plugin hooks use `${CLAUDE_PLUGIN_ROOT}` for path resolution instead of project-relative paths. The structure is identical to `.claude/settings.json` but scripts must be referenced from the plugin root.

**Verification:** Hooks fire on SessionStart, PreCompact, and Stop events when loaded as a plugin.

### Step 3: Copy Hook Scripts to `hooks/scripts/`

**Priority:** Must
**Files:** `hooks/scripts/session-start.sh`, `hooks/scripts/pre-compact-save.sh`, `hooks/scripts/session-end-persist.sh` (3 new files)
**Dependencies:** Step 2

Copy the 3 scripts from `.claude/hooks/` to `hooks/scripts/`. The scripts themselves don't need internal changes — they read `$CWD` from the JSON input piped by Claude Code, so they already work with any project directory.

**Keep `.claude/hooks/` and `.claude/settings.json`** for repo-clone users. Plugin users get hooks from `hooks/hooks.json`; repo users continue using `.claude/settings.json`.

**Verification:** Both paths work — `claude --plugin-dir .` uses `hooks/hooks.json`; opening the repo directly uses `.claude/settings.json`.

### Step 4: Create `/setup` Skill

**Priority:** Must
**File:** `.claude/skills/setup/SKILL.md` (new)
**Dependencies:** Steps 1-3

See [Section 5](#5-setup-skill-specification) for the full specification.

**Verification:** `/setup` works in a fresh directory; produces functional CLAUDE.md, rules, knowledge structure, and memory directories.

### Step 5: Update CLAUDE.md and Template

**Priority:** Must
**Files:** `CLAUDE.md`, `templates/claude-md-template.md`
**Dependencies:** Step 4

Add `/setup` to the Available Commands table:

```markdown
| `/setup` | Bootstrap project config after plugin install | Plugin users |
```

Update the Setup Utility section to mention both paths:

```markdown
## Setup

| Command | Purpose | For |
|---------|---------|-----|
| `/setup` | Bootstrap project config after plugin install | Plugin users |
| `/bootstrap <path> "<description>"` | Copy framework to a new project directory | Repo users |
| `/bootstrap --sync <path>` | Sync framework updates to an existing project | Repo users |
```

**Verification:** CLAUDE.md stays under 200 lines; template matches CLAUDE.md structure.

### Step 6: Add LICENSE File

**Priority:** Must
**File:** `LICENSE` (new)
**Dependencies:** None

Choose a license (MIT recommended for maximum adoption) and create the LICENSE file. Update `plugin.json` license field to match.

**Verification:** LICENSE file present at repo root; `plugin.json` license field matches.

### Step 7: Version Bump to 1.0.0

**Priority:** Last (do after all other steps)
**Files:** `.claude-plugin/plugin.json`, `CLAUDE.md`, `templates/claude-md-template.md`
**Dependencies:** Steps 1-6

Update version from `0.6.0` to `1.0.0` in all three files. This marks the first formally distributable release.

**Verification:** `grep -r "0.6.0"` returns no results in tracked files.

### Step 8: Create Marketplace Repository (Optional)

**Priority:** Optional
**Location:** Separate GitHub repository
**Dependencies:** Steps 1-7

Create a marketplace repo with `.claude-plugin/marketplace.json`:

```json
{
  "plugins": {
    "ai-dev-framework": {
      "source": { "source": "github", "repo": "<owner>/ai-assisted-development-framework" },
      "description": "7-Layer AI-Assisted Development Framework"
    }
  }
}
```

Users would install via:
```
/plugin marketplace add <owner>/<marketplace-repo>
/plugin install ai-dev-framework@<marketplace-name>
```

**Rationale:** A marketplace repo enables `/plugin install` discovery. Optional because users can also install directly from the repo URL.

## 5. `/setup` Skill Specification

The `/setup` skill runs after a user installs the plugin via `/plugin install`. It bootstraps the non-portable components that don't travel with the plugin.

### What `/setup` Does

1. **Copy 4 rule files** to the project's `.claude/rules/`
   - `context-budget.md`
   - `model-selection.md`
   - `quality-gates.md`
   - `constitutional-compliance.md`

2. **Generate CLAUDE.md** from `templates/claude-md-template.md`
   - Replace `{PROJECT_DESCRIPTION}` with the user-provided description
   - Place at project root

3. **Create `knowledge/` directory structure**
   - `knowledge/index.md` with empty category sections
   - `knowledge/patterns/`, `knowledge/fixes/`, `knowledge/decisions/`, `knowledge/anti-patterns/`, `knowledge/domain-expertise/`

4. **Create `.claude/memory/` directories**
   - `.claude/memory/` for session state persistence

5. **Suggest `.gitignore` additions**
   - `.claude/memory/` (session state is local)

### Key Difference from `/bootstrap`

| Aspect | `/bootstrap` | `/setup` |
|--------|-------------|----------|
| **Context** | Repo-clone distribution | Plugin distribution |
| **What it copies** | Entire framework (skills, agents, rules, hooks, templates, appendix) | Only non-portable components (rules, CLAUDE.md, knowledge structure, memory dirs) |
| **Source** | This repo's files | Plugin's bundled templates |
| **Sync mode** | Yes (`--sync`) | Idempotent (safe to re-run) |
| **When removed** | Stays (for repo users) | N/A (new addition) |

### Idempotency

`/setup` must be safe to run multiple times:
- Skip rule files that already exist (or offer to overwrite)
- Skip CLAUDE.md if it already exists (or offer to regenerate)
- Skip directories that already exist
- Report what was created vs. skipped

## 6. Hook Migration

### Current Format (`.claude/settings.json`)

```json
{
  "hooks": {
    "SessionStart": [{ "matcher": "", "hooks": [{ "type": "command", "command": ".claude/hooks/session-start.sh", "timeout": 5 }] }]
  }
}
```

### Plugin Format (`hooks/hooks.json`)

```json
{
  "SessionStart": [{ "matcher": "", "hooks": [{ "type": "command", "command": "${CLAUDE_PLUGIN_ROOT}/hooks/scripts/session-start.sh", "timeout": 5 }] }]
}
```

### Key Differences

| Aspect | Project Config | Plugin |
|--------|---------------|--------|
| File location | `.claude/settings.json` | `hooks/hooks.json` |
| Path prefix | `.claude/hooks/` (relative to project) | `${CLAUDE_PLUGIN_ROOT}/hooks/scripts/` |
| Script location | `.claude/hooks/*.sh` | `hooks/scripts/*.sh` |
| Scope | Single project | All projects using the plugin |

### Migration Notes

- Scripts don't need internal changes — they read `$CWD` from the JSON input piped by Claude Code, making them project-directory agnostic
- Keep `.claude/settings.json` for repo-clone users
- Plugin's `hooks/hooks.json` is used when loaded as a plugin
- Both can coexist without conflict

## 7. Pre-Publication Checklist

Before making the repo public (for the clone + `/bootstrap` distribution path):

- [ ] **Choose and add LICENSE file** — MIT recommended for broad adoption
- [ ] **Fill in author info** in `.claude-plugin/plugin.json`
- [ ] **Verify no sensitive data** in committed files (check `.claude/memory/` is gitignored, no API keys, no personal paths beyond examples)
- [ ] **Review ADR-002** — References Granola MCP, which is project-specific. Acceptable for a demo/reference but note it in README if needed
- [ ] **README.md and README.es.md** are current and accurate
- [ ] **Test `/bootstrap`** — Clone to a temp directory, run `/bootstrap /tmp/test-project "Test"`, verify the result works
- [ ] **Review knowledge entries** — Ensure all 13 entries are relevant to other users (they are — all are general patterns, not project-specific)

## 8. Verification Checklist

After completing the plugin conversion (Steps 1-7):

- [ ] `claude --plugin-dir .` — Plugin loads without errors
- [ ] All skills discoverable as `/` commands in the plugin context
- [ ] `/setup` works in a fresh, empty directory
- [ ] `/setup` is idempotent — running twice doesn't duplicate or corrupt
- [ ] Hooks fire on SessionStart, PreCompact, and Stop events
- [ ] No broken file references (rules reference appendix, skills reference templates, etc.)
- [ ] `grep -r "0.6.0"` returns no hits in tracked files (version bump complete)
- [ ] Plugin and repo-clone paths both work simultaneously

## 9. Risks and Mitigations

| Risk | Impact | Mitigation |
|------|--------|-----------|
| Hook scripts break when moved to `hooks/scripts/` | Hooks fail silently; session state not persisted | Scripts use `$CWD` from JSON input, not relative paths — test with `claude --plugin-dir .` |
| Agent auto-discovery fails for nested directories | Some agents unavailable as plugin | Add explicit agent paths to `plugin.json` if needed; test all 21 agents load |
| Plugin format changes in future Claude Code versions | `plugin.json` schema may evolve | Pin to current spec; verify against latest docs before 1.0.0 release |
| `/setup` overwrites user customizations | User loses their CLAUDE.md changes | Make `/setup` idempotent — skip existing files, offer overwrite as opt-in |
| Rules conflict between plugin and project | Duplicate or contradictory rules | `/setup` checks for existing rules before copying; warns on conflicts |
| Large plugin size slows installation | Poor first experience | Skills and agents are text files (~500-2K tokens each); total size is small |

---

## Summary

The conversion is 8 steps, 6 of which are required. The critical architectural decision is the `/setup` skill that bridges the gap between what plugins can carry and what projects need. The repo-clone path (`/bootstrap`) and the plugin path (`/setup`) coexist, serving different user preferences.

**Estimated scope:** ~10 new/modified files, no changes to existing skill logic. The framework's behavior stays identical — only the distribution mechanism changes.
