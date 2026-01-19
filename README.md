# Project Context Skill

A small, opinionated project-memory skill that keeps a repo readable to humans *and* usable by coding agents.

It creates a curated entrypoint (`operating_brief.md`) plus four structured memory files (facts, ADR constraints, bug playbook, and work checkpoints). It also injects a **memory-aware protocol** into `AGENTS.md` so your primary coding agent reliably consults and maintains these documents.

---

## What this skill creates

When invoked in a project, this skill creates:

```
docs/
└── project_notes/
    ├── operating_brief.md   # Entry point / new-agent briefing
    ├── key_facts.md         # Commands, ports, paths, URLs, env-var names (no secrets)
    ├── adrs.md              # Architectural Decision Records as enforceable constraints
    ├── bugs.md              # Recurring/scary/expensive bug playbook
    └── worklog.md           # High-signal checkpoints (human-readable commit companion)
```

It also updates (or creates) `AGENTS.md` with a section that:
- Points the agent to the five files
- Enforces a simple protocol (check ADRs/facts before changes; update notes after meaningful work)

`CLAUDE.md` mirroring is supported but optional.

---

## Why these files exist

Each file answers a different question (no overlap):

- **operating_brief.md** — *What is this project, what’s true right now, and what’s next?*
- **key_facts.md** — *How do I run it / where is it / what ports/URLs/paths matter?*
- **adrs.md** — *What constraints must future work respect?*
- **bugs.md** — *What failures have we learned to fix quickly?*
- **worklog.md** — *What changed (meaningfully), and why did we do it?*

If details belong elsewhere, link—don’t duplicate.

---

## How to use

### First run

Invoke the skill in your repo. It will create `docs/project_notes/` with templates and set up `AGENTS.md`.

### Ongoing usage

Keep these docs accurate at stable checkpoints.

**Recommended workflow:**
- Update project notes **only after a git commit** (or an explicit “checkpoint”), not on every intermediate edit.
- Require commit messages to include a short **WHY**, not just WHAT.
- Let a maintainer agent update `docs/project_notes/*` after each commit.

This avoids logging churn when the main coder iterates, rewrites, or backtracks.

---

## Checkpoint Mode (recommended)

This skill supports a commit-based “checkpoint mode” philosophy:

- **Trigger:** after `git commit` (or a manual checkpoint command)
- **Inputs:** last commit message + `git show -1` (diff + metadata)
- **Output:** update `docs/project_notes/*` only when warranted; otherwise do nothing

Guidelines:
- Prefer editing existing entries over appending noise
- `operating_brief.md` is curated (rewrite allowed)
- `worklog.md` is short and scannable

---

## Security notes

`key_facts.md` is designed to be committed to version control.

**Never store secrets** (API keys, passwords, tokens, private keys) in any of the project_notes files.

**Allowed:** hostnames, ports, URLs, env var **names**, project IDs, service account emails, command templates.

---

## Repository structure

```
project-context/
├── SKILL.md
├── README.md
└── references/
    ├── operating_brief_template.md
    ├── key_facts_template.md
    ├── adrs_template.md
    ├── bugs_template.md
    └── worklog_template.md
```

---

## Design principles

- **Small surface area:** five files, each with a clear job.
- **Looks like normal engineering docs:** lives under `docs/`.
- **Anti-redundancy:** link instead of duplicating.
- **Truth over narrative:** brief and facts reflect what’s true now.
- **Constraint-first architecture:** ADRs are enforceable rules, not essays.

---

## License

Use and modify freely within your own repos.

