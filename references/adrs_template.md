# ADR Constraints (adrs.md)

> **Purpose:** Record **long-lived constraints** that future work must respect.
>
> **Definition:** An ADR belongs here **only if** it creates or changes a constraint:
> - Architecture boundaries / interfaces
> - Data model commitments
> - Technology/tooling commitments
> - “Always/never” rules that prevent expensive mistakes
>
> **Not allowed:** progress updates, bug playbooks, config dumps.
> - Progress/history → `worklog.md`
> - Repro/fix/prevent → `bugs.md`
> - Commands/ports/paths/URLs/env var names → `key_facts.md`
>
> **Link, don’t duplicate:** if details live elsewhere, reference them.

---

## ADR template

```md
### ADR-XXX: <Constraint Title> (YYYY-MM-DD)

**Status:** Proposed | Active | Superseded by ADR-YYY

#### Context
- What situation forced a decision?
- What pain/cost/risk does this address?

#### Constraint (enforceable)
- **Rule:** <A short, testable MUST/MUST NOT/ALWAYS/NEVER statement.>

#### Decision
- What we chose (high-level). Keep implementation detail minimal.

#### Alternatives considered
- Option A → why rejected
- Option B → why rejected

#### Consequences
- ✅ Benefits:
  - …
- ❌ Trade-offs:
  - …
- ⚠️ Follow-on constraints (if any):
  - …

#### References (links only)
- Worklog checkpoint: `docs/project_notes/worklog.md#...` or YYYY-MM-DD — <title>
- Bug entry (if relevant): `docs/project_notes/bugs.md#...` or YYYY-MM-DD — <title>
- Key facts (if relevant): `docs/project_notes/key_facts.md#...`
- PR/commit: <hash or URL>
- Design doc/spec: <path or URL>
```

---

## Writing rules (to prevent overlap)

- **If it’s not a constraint, it’s not an ADR.** Put it in `worklog.md`.
- **Constraint must be reviewable:** a reviewer should be able to say “this change violates ADR-0XX.”
- **Keep “Decision” abstract:** implementation detail belongs in code + worklog + key facts.
- **Do not re-explain bugs/config:** link to `bugs.md` or `key_facts.md`.
- **One ADR per constraint:** if you need multiple rules, either split or make the constraint a short list.

---

## Tips

- Number sequentially: ADR-001, ADR-002, …
- Be honest about trade-offs (✅ / ❌ are fine)
- Supersede, don’t delete: keep a record of constraints changing over time

