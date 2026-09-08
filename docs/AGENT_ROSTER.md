# Agent Roster — Non-Claude-Code Layer

This inventories the agent/automation layer that lives outside Claude
Code subagents. Do not re-implement any of this as a `.claude/agents/*.md`
file — it is either a scheduled service with its own state table, a
separate process boundary, or explicitly not built yet.

## Box 1: Windmill services (schedule + state table)

### Regulatory stack (seven workstreams)

- `01_docket_watch.py` — federal docket watch.
- `02_tx_watch.py` — Texas docket watch. Needs an LRL
  committee-meetings calendar patch and a Texas Register / Comptroller
  Ch. 2116 pass. Currently unmonitored.
- `03_comment_builder.py` — refuses to run without `pii_safe` evidence
  rows.
- `04_anchor_filing.py` — raises rather than degrades if `gsp_stamp`
  will not import.

### Lever registry

- `05_levers_schema.sql`, `05_seed_levers.py`
- `06_faca_watch.py`
- `07_lever_digest.py`
- `08_lever_set.py` — operator-only. Must never be exposed as an MCP
  tool or webhook.

### Treasury lane

- `09_treasury_schema.sql`, `09_seed_treasury.py`
- `10_treasury_watch.py`
- `11_filing_lane.py`

### Florida

- `12_far_watch.py` — against the FAR and flrules.org.

### Untested against live endpoints

`02`, `06`, `10`, `12`. Expect one correction pass on field names and
selectors once run against real data.

### Statutory clocks

UCC 9-316(a) (four-month) and 9-515 (five-year continuation). These are
cron jobs, not agents. Enforcement is external (the filing office);
judgment on when/whether to act is internal.

## Stabilizer (Jarvis) — not built

Routine windows and decision gates layered on the existing Windmill,
ChromaDB, faster-whisper, SQLite, and Claude stack. Design target, no
implementation yet.

## Box 2: Coalition relay

- `signal-cli-rest-api` in json-rpc mode, run as a Podman Quadlet.
- ~300 lines of Python.
- Allowlist of three numbers.
- SQLite event log with body hashes.
- Manual approval gate before any outbound send.
- Templated messages only — no LLM in the send path.
- No credential or network path to Box 1.
- Identifies as "GSM Ops relaying on behalf of the operator," never as
  the operator.

## Hermes — deferred

One install, scoped subagents underneath. Covers the Terminal Talks
content pipeline, WaaS admin ticket triage, and architecture context.

Hard exclusion: nothing touching regulatory filings, the PQ-x402
specification, or UCC lien language.
