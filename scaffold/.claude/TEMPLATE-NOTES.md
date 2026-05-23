# Template Notes

Most files in this scaffold are project-agnostic. The following were derived from a deployed multi-agent fleet (LFG Labs) and contain references that **must be adapted** when scaffolding a new project.

## Files to adapt

### Agents (`.claude/agents/`)

- `openclaw-dev.md` — references concrete agent names (`rex`, `axel`, `sam`, `mira`, `maya`) and the `shared/CONSTITUTION.md` build order. Replace agent names with your fleet's roster; keep the 15-step structure.
- `workspace-auditor.md` — references the same agent names, V1/V2 path migration history, and the `graphiti-ingest.sh` ingest pattern. Adapt the cross-agent verification table to your roster.
- `openclaw-tester.md` — assumes a remote DigitalOcean Droplet at `/root/Projects/lfglabs-agents/` reachable via SSH. Swap the host path and `gateway/infra.env` for your deployment target.

### Skills (`.claude/skills/`)

- `deploy/` — rsync + SSH workflow to push to a remote VPS. Hard-codes the LFG project path. Update the destination directory and any project name references.
- `diagnose/` — SSH-based gateway debugging. Generic in spirit; only the SSH connection details need swapping.
- `fleet-health/` — references `scripts/audit-agent-standards.sh` and `shared/CONSTITUTION.md`. Either generate those scaffolds via `/pre-dev-setup`, or rewrite the script paths.

## Vendored OpenClaw docs (`.claude/openclaw/`)

Vanilla. No adaptation needed. The full corpus (api-reference, cli, gateway, providers, security, etc.) plus `llms.txt` / `llms-full.txt` are upstream OpenClaw documentation and load as project-agnostic reference.

## Recommended workflow

1. Run `/pre-dev-setup` first — it interviews you and generates `shared/CONSTITUTION.md`, `agents/<name>/workspace/`, and the deployment scripts these files reference.
2. Open each adapted file above and replace the LFG names/paths with your own.
3. Run `/workspace-audit` after the first agent build to confirm the auditor logic aligns with your roster.
