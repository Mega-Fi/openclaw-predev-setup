---
name: fleet-health
description: |
  Use when checking the health of the entire OpenClaw agent fleet.
  Triggers: "fleet health", "check all agents", "pre-deploy check", "fleet status".
  Runs audit script, checks constitution size, verifies roster consistency, knowledge graph tools, and cross-agent template alignment.
---

# Fleet Health Check

Fleet-wide validation of all OpenClaw agents in one pass. Use before deployment or as a periodic health check.

## Runbook

### Step 1: Run Automated Audit

```bash
bash scripts/audit-agent-standards.sh 2>&1
```

Capture the PASS/FAIL/WARN counts per agent and the overall summary.

### Step 2: Constitution Size Check

```bash
wc -c shared/CONSTITUTION.md
```

Must be under 10,240 bytes. Report current size and percentage used.

### Step 3: Roster Consistency

Verify three sources agree on the agent list:

1. **Constitution Section 2 roster table**: read `shared/CONSTITUTION.md`, extract agent names from the roster.
2. **Audit script AGENTS array**: read `scripts/audit-agent-standards.sh`, extract the AGENTS array.
3. **Rex's Managed Agents table**: read `agents/rex/workspace/AGENTS.md`, extract the managed agents table. Note: Mira is NOT in Rex's table (she reports to Axel).

Compare all three. Report any agent that appears in one source but not another.

### Step 4: Knowledge Graph Tool Coverage

For each agent, grep their TOOLS.md to verify their knowledge graph access model:

- `knowledge_search` — most agents have this. Mira does NOT (she has no direct KG read access; her scripts handle ingestion automatically).
- `knowledge_entity` — same as above.
- `knowledge_ingest` OR `graphiti-ingest` — all agents must have one ingestion path. Check each agent's TOOLS.md to determine which method they use (do not assume from a hardcoded list).

Report any agent whose TOOLS.md does not match the access model described in `CLAUDE.md` Knowledge Graph section.

### Step 5: Cross-Agent Template Alignment

Check these known cross-agent template pairs:

| Template | Sender File | Receiver File |
|----------|-------------|---------------|
| CEO DIRECTIVE | `agents/axel/workspace/AGENTS.md` | `agents/rex/workspace/AGENTS.md` |
| WORKER DIRECTIVE | `agents/rex/workspace/AGENTS.md` | Each worker's AGENTS.md |
| CONTENT APPROVAL REQUEST | `agents/rex/workspace/AGENTS.md` | `agents/axel/workspace/AGENTS.md` |
| ESCALATION | `agents/rex/workspace/AGENTS.md` | `agents/axel/workspace/AGENTS.md` |
| Approval relay | `agents/rex/workspace/AGENTS.md` | Each content/outreach agent's AGENTS.md |

For each pair, verify the sender's template field names match what the receiver's decision tree expects.

### Step 6: Report

```
FLEET HEALTH -- [date]

Audit Script: [total PASS] / [total checks] ([FAIL] failures, [WARN] warnings)

| Agent | Audit | KG Tools | Templates | Status |
|-------|-------|----------|-----------|--------|
| Axel  | [P]/[T] | [OK/MISSING: x] | [OK/DRIFT] | [GREEN/YELLOW/RED] |
| Rex   | [P]/[T] | [OK/MISSING: x] | [OK/DRIFT] | [GREEN/YELLOW/RED] |
| Sam   | [P]/[T] | [OK/MISSING: x] | [OK/DRIFT] | [GREEN/YELLOW/RED] |
| Ivy   | [P]/[T] | [OK/MISSING: x] | [OK/DRIFT] | [GREEN/YELLOW/RED] |
| Zane  | [P]/[T] | [OK/MISSING: x] | [OK/DRIFT] | [GREEN/YELLOW/RED] |
| Maya  | [P]/[T] | [OK/MISSING: x] | [OK/DRIFT] | [GREEN/YELLOW/RED] |
| Mira  | [P]/[T] | [OK/MISSING: x] | [OK/DRIFT] | [GREEN/YELLOW/RED] |

Constitution: [size] / 10240 bytes ([pct]%)
Roster consistency: [OK / DRIFT DETECTED: details]

Overall fleet status: [GREEN / YELLOW / RED]
```

**Status rules:**
- GREEN: all audit checks pass, all KG tools present, templates aligned
- YELLOW: warnings only (false positives, minor drift)
- RED: any FAIL in audit, missing KG tools, or template misalignment
