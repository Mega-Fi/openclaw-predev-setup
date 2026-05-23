---
name: deploy
description: |
  Use when deploying OpenClaw agents to the DigitalOcean Droplet.
  Triggers: "deploy", "deploy agents", "push to droplet", "deploy to production".
  Pre-deploy health check, rsync, deploy.sh, gateway restart, post-deploy verification.
---

# Deploy

Deployment workflow for the OpenClaw agent fleet. Syncs code to the Droplet, runs deploy.sh, restarts the gateway, and verifies everything works.

## Prerequisites

- SSH access to the Droplet configured
- Read `gateway/infra.env` for Droplet IP and SSH key path
- Read `CLAUDE.md` "Deployment Verification" section for the checklist

## Runbook

### Phase 1: Pre-Deploy Check

Run the fleet health check first:

```bash
bash scripts/audit-agent-standards.sh 2>&1
```

**IF any FAIL results for built agents:** STOP. Fix failures before deploying.

Check constitution size:
```bash
wc -c shared/CONSTITUTION.md
```
Must be under 10,240 bytes.

### Phase 2: Sync Code to Droplet

**Ask the user to confirm before running this command.**

Read SSH details from `gateway/infra.env` or ask the user. Then:

```bash
rsync -avz -e "ssh -i <ssh-key>" \
  --exclude='.git' --exclude='node_modules' --exclude='agentic-org' --exclude='agency-agents' \
  . root@<droplet-ip>:/root/Projects/lfglabs-agents/
```

Report what was synced (file count, any errors).

### Phase 3: Deploy Workspaces

```bash
ssh -i <ssh-key> root@<droplet-ip> "cd /root/Projects/lfglabs-agents/gateway && ./deploy.sh"
```

Capture output. Report any errors or warnings from deploy.sh.

Then reinstall cron jobs (schedules may have changed):

```bash
ssh -i <ssh-key> root@<droplet-ip> "cd /root/Projects/lfglabs-agents/gateway && bash setup-crons.sh"
```

### Phase 4: Restart Gateway

**Ask the user to confirm before restarting.**

```bash
ssh -i <ssh-key> root@<droplet-ip> "openclaw gateway restart"
```

Wait 5 seconds, then check status:

```bash
ssh -i <ssh-key> root@<droplet-ip> "openclaw gateway status"
```

### Phase 5: Post-Deploy Verification

Run these checks on the Droplet:

```bash
# Gateway status
ssh -i <ssh-key> root@<droplet-ip> "openclaw gateway status"

# Cron jobs installed
ssh -i <ssh-key> root@<droplet-ip> "openclaw cron list 2>&1 | head -50"

# Knowledge graph health
ssh -i <ssh-key> root@<droplet-ip> "curl -s http://127.0.0.1:8321/health"

# FalkorDB container
ssh -i <ssh-key> root@<droplet-ip> "docker ps | grep falkordb"
```

### Phase 6: Report

```
DEPLOY REPORT -- [date]

Pre-deploy: [PASS/FAIL] ([N] audit checks passed)
Sync: [OK/ERROR] ([N] files synced)
Deploy.sh: [OK/ERROR]
Gateway restart: [OK/ERROR]

Post-deploy verification:
  Gateway status: [OK/ERROR]
  Cron jobs: [N] installed
  Knowledge graph: [healthy/unhealthy]
  FalkorDB: [running/stopped]

Overall: [SUCCESS / FAILED at Phase N]
```

## Safety Rules

- Always confirm with user before rsync and gateway restart
- Never auto-deploy without explicit user instruction
- If deploy.sh fails, do NOT restart the gateway (it may break the running system)
- If gateway restart fails, check logs: `journalctl --user -u openclaw-gateway.service -n 50 --no-pager`
