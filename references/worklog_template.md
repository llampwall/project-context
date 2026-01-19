# Worklog (worklog.md)

> **Purpose:** High-signal checkpoints of what became true (and local intent), over time.
>
> **This file is the human-readable, low-friction companion to commit history.**
> It should be scannable in minutes.
>
> **Rules (anti-redundancy):**
> - Completed work only. No “in progress” status soup.
> - Keep it short; if details belong elsewhere, **link**.
> - Do not duplicate ADR rationale (`adrs.md`), bug playbooks (`bugs.md`), or lookup facts (`key_facts.md`).

---

## When to add a checkpoint

Add an entry when:
- A meaningful feature ships / milestone lands
- Behavior or data shape changes
- A fix was non-obvious or costly
- A decision becomes a constraint (also add an ADR)

Default trigger: **on git commit** (or explicit “checkpoint”).

**Skip a worklog entry** for:
- Pure refactors with no behavioral impact
- Formatting/lint churn
- Tiny one-off fixes with no lasting lesson

---

## Checkpoint template

```md
### YYYY-MM-DD — <Checkpoint Title>

- **Outcome:**
  - <facts: what is now true>
- **Why (local intent):**
  - <what this unlocked / why we did it>

- **Links (optional but preferred):**
  - PR/commit: …
  - ADR: ADR-0XX …
  - Bug: YYYY-MM-DD — <title> …
  - Docs: …
```

---

## Example checkpoint (short)

```md
### 2026-01-18 — Dataset refresh no longer nukes investigator notes

- **Outcome:**
  - Notes persist across dataset imports.
- **Why (local intent):**
  - Prevents rework every refresh; preserves investigator context.
- **Links:**
  - ADR: ADR-007 (identity/fingerprint constraint)
  - Work: commit <hash>
```

---

## Notes

- If a follow-up commit completes the same checkpoint within ~24 hours, **edit** the previous checkpoint instead of adding a new one.
- If something becomes obsolete, add: `Superseded by YYYY-MM-DD — …` and link forward.
- If a commit message already contains a great WHY, you can keep the worklog entry extremely short and just link the commit.

