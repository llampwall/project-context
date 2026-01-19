# Bug Playbook (bugs.md)

> **Purpose:** Capture recurring/scary/expensive bugs so the next person fixes them fast.
>
> **Include only:**
> - Likely-to-recur bugs
> - Outages / scary failures
> - Expensive time sinks (non-obvious root cause)
>
> **Exclude:** trivial one-off typos, cosmetic UI nits, "fixed a missing semicolon" noise.
>
> **Overlap rules:**
> - Architectural rule/invariant → `adrs.md`
> - Commands/ports/paths/URLs/env var names → `key_facts.md`
> - Progress/history → `worklog.md`

---

## Bug entry template

```md
### YYYY-MM-DD — <Bug Title>

- **Symptom:**
  - What the user/dev sees (error message, behavior). Keep it concrete.

- **Impact:**
  - What broke / how bad / who was affected.

- **Root cause:**
  - The actual reason it happened (not the surface error).

- **Fix:**
  - What changed (high-level). Link to commit/PR.

- **Prevention:**
  - Guardrails: tests, assertions, docs, config checks, monitoring, runbook updates.

- **How to confirm:**
  - A quick verification step (command, endpoint, reproduction check).

- **References:**
  - Commit/PR: <hash or URL>
  - Worklog checkpoint: YYYY-MM-DD — <title> (optional)
  - Key facts section (optional): `docs/project_notes/key_facts.md#...`
  - ADR (optional): ADR-0XX
```

---

## Writing rules

- Keep each section short (2–6 bullets max).
- Prefer **root cause** clarity over long reproduction steps.
- If prevention is “don’t do that again,” you’re not done — add an actual guardrail.
- If the bug reveals a new invariant/constraint, add an ADR entry and reference it.

---

## Optional tags (use sparingly)

Add one tag line at the top of an entry if helpful:

- `Tags: deploy, db, auth, cache, data-ingest, ui, perf, infra`

