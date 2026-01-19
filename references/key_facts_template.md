# Key Facts (key_facts.md)

> **Purpose:** Fast, reliable lookup of project truths you’ll need repeatedly.
>
> **This file is NOT:**
> - Rationale / tradeoffs (that’s `adrs.md`)
> - Progress/history (that’s `worklog.md`)
> - Bug playbooks (that’s `bugs.md`)
> - Goals/next steps (that’s `operating_brief.md`)
>
> **Golden rule:** If someone will *look it up again*, it belongs here.

---

## ⚠️ Security / secrets policy

**Never store here:** passwords, API keys, tokens, private keys, client secrets, DB passwords, service account key JSON.

**Allowed:** hostnames, ports, URLs, project/account IDs, service account *emails*, env var **names**, command templates, file paths.

**Where secrets live (document the mechanism, not the values):**
- `.env` (gitignored)
- CI/CD secret store
- Cloud secrets manager
- Password manager
- Platform config (Vercel/Render/Fly/Heroku/etc.)

---

## Quick start (copy/paste)

### Install
- `…`

### Run (dev)
- `…`

### Test
- `…`

### Lint / format
- `…`

---

## Local development

### Requirements
- Runtime: …
- Package manager: …
- OS notes: …

### Env var names (no values)
- `…`

### Ports
- Web: `…`
- API: `…`
- DB: `…`

### Common paths
- Repo root: `…`
- Config: `…`
- Data dir: `…`
- Logs: `…`

---

## Environments

### Dev
- URL: …
- Hosting: …
- Notes: …

### Staging
- URL: …
- Hosting: …
- Notes: …

### Prod
- URL: …
- Hosting: …
- Notes: …

---

## Deployment

### Build
- Command: `…`
- Artifacts: `…`

### Deploy
- Command: `…`
- Who/what runs it (CI job name): …

### Rollback
- Procedure: …
- Last-known-good: …

### Health checks
- Endpoint: `…`
- How to verify: …

---

## Data + storage

### Primary datastore
- Type: … (Postgres / SQLite / DuckDB / etc.)
- Location (dev): …
- Location (prod): …
- Migration tool: …

### Object storage
- Provider: …
- Bucket(s): …
- Prefix conventions: …

### Backups
- Frequency: …
- Where stored: …
- Restore steps: …

---

## External services

### Accounts / projects
- AWS account ID: …
- GCP project ID: …
- Cloudflare zone: …

### Service identities (emails only)
- CI service account: `…@…`
- Runtime service account: `…@…`

### API endpoints
- API base URL: …
- Webhook URL(s): …

---

## Observability

### Logs
- Where: …
- How to view: …

### Metrics
- Dashboard: …

### Alerts
- Where configured: …

---

## Repo map (pointers only)

> Keep this as a **map**, not a narrative.

- `src/…` — …
- `apps/…` — …
- `docs/…` — …

---

## Operational commands (copy/paste friendly)

- Tail logs: `…`
- Rebuild index: `…`
- Run one-off job: `…`
- DB shell: `…`

---

## Deprecations / gotchas (facts only)

- `X` is deprecated; use `Y` (since YYYY-MM-DD). (Link: worklog checkpoint)
- `Z` requires `--flag` in prod. (Link: ADR if it’s a constraint)

---

## Linkouts

- Operating brief: `docs/project_notes/operating_brief.md`
- ADR constraints: `docs/project_notes/adrs.md`
- Bug playbook: `docs/project_notes/bugs.md`
- Work checkpoints: `docs/project_notes/worklog.md`

