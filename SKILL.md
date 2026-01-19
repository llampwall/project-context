name: project-context
description: Set up and maintain a structured project memory system in docs/project_notes/ that prevents context drift by cleanly separating briefing, lookup facts, ADR constraints, recurring bugs, and high-signal work checkpoints. Use this skill when asked to set up project memory, track ADRs, log a recurring bug fix, update project notes, or initialize a memory system. Configures AGENTS.md (primary) and CLAUDE.md (optional) to enforce memory-aware behavior across AI coding tools.

---

# Project Context / Memory

## Table of Contents

- [Overview](#overview)
- [When to Use This Skill](#when-to-use-this-skill)
- [Core Capabilities](#core-capabilities)
  - [1. Initial Setup](#1-initial-setup)
  - [2. Configure AGENTS.md (Primary)](#2-configure-agentsmd-primary)
  - [3. Configure CLAUDE.md (Optional Mirror)](#3-configure-claudemd-optional-mirror)
  - [4. Updating Memory Files](#4-updating-memory-files)
  - [5. Checkpoint Mode (Recommended)](#5-checkpoint-mode-recommended)
  - [6. Searching Memory Files](#6-searching-memory-files)
  - [7. Maintenance](#7-maintenance)
- [Templates and References](#templates-and-references)
- [Example Workflows](#example-workflows)
- [Success Criteria](#success-criteria)

## Overview

Maintain institutional knowledge for a project by establishing a small, structured memory system in `docs/project_notes/`.

This skill sets up **five** non-overlapping memory files:

- **operating_brief.md** — the entry point: goals, current state, hazards, and next actions (brief a new engineer / new chat)
- **key_facts.md** — lookupable truths: commands, ports, URLs, paths, env var *names*, service accounts (no secrets)
- **adrs.md** — **constraints (ADRs)**: long-lived rules/invariants, interfaces/data-model commitments, and rationale future changes must respect
- **bugs.md** — recurring/scary bugs: symptom → root cause → fix → prevention
- **worklog.md** — **checkpoints**: outcomes + local intent for completed work; may **link** ADRs/bugs/key facts but must not duplicate them

Design goal: each file answers a distinct question, and details live in exactly one canonical place.

## When to Use This Skill

Invoke this skill when:

- Starting a project that will accumulate knowledge over time
- The project already has recurring bugs or architectural constraints that should be documented
- The user asks to “set up project memory”, “track ADRs”, or “update project notes”
- You resolve a bug that was expensive/non-obvious or likely to recur
- You commit to an architectural boundary, interface, data model, or technology choice
- You want reliable continuity across long sessions and across multiple AI tools

## Core Capabilities

### 1. Initial Setup

When invoked for the first time in a project, create the following structure:

```
docs/
└── project_notes/
    ├── operating_brief.md      # Entry point / briefing doc (short, curated)
    ├── key_facts.md            # Lookupable truths: commands, ports, URLs, paths, env var NAMES
    ├── adrs.md                 # ADR constraints: long-lived decisions + rationale future changes must respect
    ├── bugs.md                 # Recurring/scary bugs: symptom→root cause→fix→prevention
    └── worklog.md              # Checkpoints: outcomes + local intent; link, don’t duplicate
```

**Directory naming rationale:** using `docs/project_notes/` makes this look like normal engineering documentation, not AI-specific tooling.

**Initial file content:** copy templates from the `references/` directory in this skill:

- Use `references/operating_brief_template.md` for initial `operating_brief.md`
- Use `references/key_facts_template.md` for initial `key_facts.md`
- Use `references/adrs_template.md` for initial `adrs.md`
- Use `references/bugs_template.md` for initial `bugs.md`
- Use `references/worklog_template.md` for initial `worklog.md`

### 2. Configure AGENTS.md (Primary)

**AGENTS.md is the primary enforcement point.** Add or update the following section in the project’s `AGENTS.md`.

If `AGENTS.md` doesn’t exist, create it with a minimal header and include the section below.

```markdown
## Project Memory System

This project maintains institutional knowledge in `docs/project_notes/` for consistency across sessions.

### Memory Files (non-overlapping)

- **operating_brief.md** — Entry point: what this project is, goals, current state, hazards, and next steps. Read this first when starting a fresh chat.
- **key_facts.md** — Lookupable truths: commands, ports, URLs, paths, env var *names*, deployment targets. Prefer documented facts over assumptions.
- **adrs.md** — **Constraints (ADRs)**: long-lived rules/invariants + rationale future changes must respect. If it doesn’t create a constraint, it doesn’t belong.
- **bugs.md** — Recurring/scary bugs: symptom → root cause → fix → prevention.
- **worklog.md** — **Checkpoints**: outcomes + local intent for completed work. May link ADRs/bugs/key facts; must not duplicate them.

### Memory-Aware Protocol

**Before proposing changes:**
- Read `docs/project_notes/operating_brief.md` first.
- Check `docs/project_notes/adrs.md` before proposing architectural or data-model changes.
- Check `docs/project_notes/key_facts.md` before asserting commands/ports/paths/URLs/env-var names.

**When encountering errors or bugs:**
- Search `docs/project_notes/bugs.md` first.
- If the issue was expensive/non-obvious or likely to recur, update `bugs.md` (symptom → root cause → fix → prevention).

**After completing meaningful work:**
- Update `docs/project_notes/operating_brief.md` if the current state, hazards, or next steps changed.
- Add a checkpoint to `docs/project_notes/worklog.md` (short; link instead of duplicating).
- Promote information to the correct canonical file:
  - **ADRs:** long-lived constraints/invariants/interfaces/data-model commitments.
  - **Key facts:** lookupable commands/ports/paths/URLs/env-var names.
  - **Bugs:** recurring/scary/expensive bug knowledge.

### Anti-Redundancy Rules

- `worklog.md` must not duplicate ADR rationale, bug writeups, or key facts.
- If details belong elsewhere, link to `adrs.md`, `bugs.md`, or `key_facts.md`.
- `operating_brief.md` is curated (rewrite allowed). Keep it short.
- If no meaningful doc changes are needed, say `No project_notes updates needed for this change.`
```

### 3. Configure CLAUDE.md (Optional Mirror)

If the project has a `CLAUDE.md` file, you may mirror the same “Project Memory System” section there. This is optional and exists for cross-tool compatibility.

### 4. Updating Memory Files

When the user requests updates or when documenting resolved issues, update the appropriate memory file.

#### operating_brief.md rules

- **Rewrite is allowed.** This file is curated, not append-only.
- Update it when goals/state/architecture/next steps/hazards materially change.
- Keep it short: if it’s becoming a wall of text, move details to the other files.

#### Adding a bug entry (bugs.md)

```markdown
### YYYY-MM-DD — Bug Title
- **Symptom:** What went wrong
- **Root cause:** Why it happened
- **Fix:** What changed
- **Prevention:** How to avoid regression
- **References:** commit/PR/ticket/docs
```

#### Adding an ADR constraint (adrs.md)

```markdown
### ADR-XXX: Title (YYYY-MM-DD)

**Context:**
- Why a decision was needed

**Constraint:**
- MUST / MUST NOT / ALWAYS / NEVER …

**Decision:**
- What was chosen

**Alternatives:**
- Option → Why rejected

**Consequences:**
- Benefits
- Trade-offs

**Status:** Active | Superseded by ADR-YYY
```

#### Adding key facts (key_facts.md)

- Organize by category (Local Dev, Deployment, Database, External APIs, etc.)
- Include both development and production details when they differ
- Add URLs for quick navigation
- **Do not store secrets** (tokens, passwords, private keys). Document where secrets live and how they’re injected.

#### Adding a worklog checkpoint (worklog.md)

```markdown
### YYYY-MM-DD — Checkpoint Title
- **Outcome:** What is now true
- **Why:** Local intent / what it unlocks
- **Links:** commit/PR, ADR (if any), bug entry (if any), docs
```

### 5. Checkpoint Mode (Default)

For projects where the main coding agent frequently iterates and rewrites, run memory updates only at stable checkpoints. Maintainer should assume commit-triggered updates unless the user asks otherwise.

**Trigger:**
- Run the maintainer only after `git commit` (or a manual “checkpoint” command).

**Inputs (preferred):**
- The last commit message (must include a short WHY)
- `git show -1` (diff + metadata)
- Optional: `git diff --name-only HEAD~1..HEAD` or a patch for context

**Rules:**
- Ignore uncommitted churn.
- Prefer editing existing entries over appending spam.
- If nothing meaningful changed, make no edits.

### 6. Searching Memory Files

When encountering problems or making decisions, proactively search memory files.

**Search bugs.md:**

```bash
grep -i "connection refused" docs/project_notes/bugs.md
```

**Search adrs.md:**

```bash
grep -i "database" docs/project_notes/adrs.md
grep "^### ADR-" docs/project_notes/adrs.md
```

**Search key_facts.md:**

```bash
grep -A 5 "Database" docs/project_notes/key_facts.md
```

**Search operating_brief.md:**

```bash
grep -n "^## Next steps" docs/project_notes/operating_brief.md
```

### 7. Maintenance

- Keep `operating_brief.md` accurate and short.
- Keep ADRs as the institutional spine (supersede, don’t delete).
- Prune stale bug entries that no longer matter.
- Periodically summarize/prune the worklog.

## Templates and References

This skill includes template files in `references/`:

- `references/operating_brief_template.md`
- `references/key_facts_template.md`
- `references/adrs_template.md`
- `references/bugs_template.md`
- `references/worklog_template.md`

When creating initial memory files, copy these templates to `docs/project_notes/` and customize them for the project.

## Example Workflows

### Scenario 1: Starting a Fresh Chat / New Tool Session

- Read `docs/project_notes/operating_brief.md` first
- Scan `adrs.md` for constraints
- Consult `key_facts.md` for how to run/test/deploy

### Scenario 2: Encountering a Familiar Bug

- Search `docs/project_notes/bugs.md` for matching symptoms
- Apply known fix
- If the fix differs or the prevention changes, update the bug entry

### Scenario 3: Proposing an Architectural Change

- Check `docs/project_notes/adrs.md`
- If changing a constraint, create a new ADR and mark the old one superseded

### Scenario 4: User Requests Memory Update

- Update the correct canonical file
- Keep it short
- Link to real artifacts (commit/PR/ticket/docs)

## Success Criteria

This skill is successfully deployed when:

- `docs/project_notes/` exists with the five memory files
- `AGENTS.md` includes “Project Memory System” protocols (created if missing)
- (Optional) `CLAUDE.md` mirrors the same section
- Memory files follow the templates and placement rules (no redundancy)
- Assistants consult notes before proposing changes and keep them current at checkpoints

