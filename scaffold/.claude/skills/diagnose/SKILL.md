---
name: diagnose
description: |
  Use when debugging OpenClaw gateway or agent issues on the Droplet.
  Triggers: "diagnose", "debug gateway", "why is [agent] failing", "gateway down", "agent not responding".
  Reads gateway logs, checks services, identifies root cause, suggests fixes.
---

# Diagnose

Troubleshooting workflow for the OpenClaw gateway and agent fleet. Identifies why something is broken and suggests the specific fix.

## Prerequisites

- SSH access to the Droplet
- Read `gateway/infra.env` for connection details

## Runbook

### Step 1: Gateway Status

```bash
ssh -i <ssh-key> root@<droplet-ip> "openclaw gateway status --deep 2>&1"
```

Check:
- Is the gateway process running?
- Are all agents listed?
- Any agents in error state?

**IF gateway is not running:**
```bash
ssh -i <ssh-key> root@<droplet-ip> "journalctl --user -u openclaw-gateway.service -n 50 --no-pager"
```
Look for crash reason: OOM, config error, port conflict, missing .env vars.

### Step 2: Recent Logs

```bash
ssh -i <ssh-key> root@<droplet-ip> "journalctl --user -u openclaw-gateway.service -n 100 --no-pager 2>&1 | tail -100"
```

Look for patterns:
- `Error` or `error` lines with stack traces
- `ECONNREFUSED` -- a service the gateway depends on is down
- `401` or `403` -- auth/token issues
- `ENOMEM` -- out of memory
- `rate limit` -- API rate limiting
- `timeout` -- slow external API
- `stale-socket` or `disconnected` -- Discord bot churn

### Step 3: Agent-Specific Check (if user named an agent)

```bash
# Check agent session history
ssh -i <ssh-key> root@<droplet-ip> "openclaw sessions list --agent <id> 2>&1 | head -20"

# Check agent's last cron run
ssh -i <ssh-key> root@<droplet-ip> "openclaw cron list 2>&1 | grep <id>"
```

Read the agent's MEMORY.md on the Droplet for recent failures:
```bash
ssh -i <ssh-key> root@<droplet-ip> "cat ~/.openclaw/agents/<id>/workspace/MEMORY.md"
```

### Step 4: Service Health

```bash
# Knowledge graph
ssh -i <ssh-key> root@<droplet-ip> "curl -s http://127.0.0.1:8321/health"

# FalkorDB
ssh -i <ssh-key> root@<droplet-ip> "docker ps | grep falkordb"

# Disk space
ssh -i <ssh-key> root@<droplet-ip> "df -h /"

# Memory
ssh -i <ssh-key> root@<droplet-ip> "free -h"

# Process count
ssh -i <ssh-key> root@<droplet-ip> "ps aux | wc -l"
```

### Step 5: Common Failure Patterns

**Gateway won't start:**
- Missing or malformed `~/.openclaw/openclaw.json` -- redeploy: `cd gateway && ./deploy.sh`
- Missing `.env` -- check `~/.openclaw/.env` exists with 600 permissions
- Port 18789 in use -- `lsof -i :18789`

**Agent not responding:**
- Bot token expired or invalid -- check `.env` for `DISCORD_BOT_TOKEN_<AGENT>`
- Agent workspace missing -- check `ls ~/.openclaw/agents/<id>/workspace/`
- Session stuck -- restart gateway: `openclaw gateway restart`

**Cron jobs not running:**
- Crons not installed -- run `bash gateway/setup-crons.sh` on Droplet
- Cron job failing silently -- check `openclaw cron list` for last run status

**Knowledge graph down:**
- FalkorDB container stopped -- `docker start falkordb`
- Graphiti server crashed -- check port 8321: `curl -s http://127.0.0.1:8321/health`

**Discord bot churn (stale-socket/disconnected):**
- Auto-recovers via health monitor. If persistent, check bot token and Discord server permissions.

**API auth failures:**
- LinkedIn token expired (Maya) -- run `/token-refresh` skill
- Zoho OAuth expired (Zane) -- regenerate refresh token
- Upwork token expired (Sam) -- run token exchange script
- OpenAI Codex token expired -- re-auth via `openclaw models auth login --provider openai-codex`

### Step 6: Report

```
DIAGNOSIS -- [date]

## Root Cause
[One sentence: what is broken and why]

## Affected
- Gateway: [running/down]
- Agents affected: [list or "none"]
- Services affected: [list or "none"]

## Evidence
[Key log lines or error messages]

## Fix
[Exact commands to run to fix the issue]

## Prevention
[What to do to prevent recurrence, if applicable]
```
