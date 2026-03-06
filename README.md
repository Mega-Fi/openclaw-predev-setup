# OpenClaw Multi-Agent Template

A portable template that bootstraps OpenClaw multi-agent projects with production-grade infrastructure: Docker-first deployment, security-hardened configs, agent workspace templates, orchestrator patterns, and an evolution protocol that grows with your swarm.

## Quick Start

### 1. Install (one-time)

```bash
git clone https://github.com/YOUR_ORG/claude-predev-setup.git ~/.claude-templates/openclaw-setup
cd ~/.claude-templates/openclaw-setup
git checkout feat/openclaw-multi-agent
echo 'alias openclaw-init="~/.claude-templates/openclaw-setup/bootstrap.sh"' >> ~/.zshrc
source ~/.zshrc
```

### 2. Bootstrap a Project

```bash
mkdir ~/Projects/my-agent-swarm && cd ~/Projects/my-agent-swarm
git init
openclaw-init .
```

This copies the scaffold into your project's `.claude/` directory, plus `templates/` and `docs/`.

### 3. Run Setup

Open Claude Code in your project and run:

```
/pre-dev-setup
```

Claude will interview you about your agent swarm (agent roster, channels, security tier, Docker config) and generate everything:
- `CLAUDE.md` — customized architecture and coding standards
- `local-gateway/openclaw.json` — hardened multi-agent gateway config
- `docker-compose.yml` — Docker Compose for the gateway
- `agents/*/workspace/` — per-agent workspace files
- `orchestrator/workspace/` — orchestrator configuration
- `owner/` and `orgs/` — shared context directories
- `docs/` — deployment and security documentation

## What You Get

### Rules (11, always-loaded, ~700 tokens)

| Rule | Purpose |
|------|---------|
| `coding-style` | Immutability, file <800 lines, functions <50 lines |
| `git-workflow` | Conventional commits, PR process, co-author |
| `testing` | TDD principles, coverage thresholds |
| `security` | OWASP awareness, input validation, no secrets |
| `output-format` | Structured file/architecture update format |
| `agents` | Auto-delegation criteria for 8 Claude Code agents |
| `performance` | Model selection, context management |
| `parallel-dispatch` | When/how to dispatch parallel agents |
| `openclaw-workspace` | Agent workspace file standards (IDENTITY/SOUL/AGENTS) |
| `openclaw-gateway` | Gateway config + Docker rules |
| `openclaw-security` | Tool policies, sandbox, credential hygiene |

### Claude Code Agents (8, ~900 tokens idle)

| Agent | Purpose |
|-------|---------|
| `planner` | 4-phase planning with bite-sized execution steps |
| `code-architect` | Architecture design + deep codebase exploration |
| `code-reviewer` | Dual-target review with confidence scoring |
| `security-reviewer` | OWASP + OpenClaw tool policy + sandbox checks |
| `work-verifier` | Comprehensive verification (tests, quality, requirements) |
| `tester` | E2E + unit tests + coverage reporting |
| `agent-architect` | Designs OpenClaw agent workspaces, personas, SOUL/IDENTITY |
| `workspace-reviewer` | Audits agent workspace files for compliance + security |

### Skills (12 total)

| Skill | Invocation | Purpose |
|-------|------------|---------|
| Pre-Dev Setup | `/pre-dev-setup` | 14-question interview + full project generation |
| New Agent | `/new-agent` | Create OpenClaw agent from workspace templates |
| Deploy Gateway | `/deploy-gateway` | Docker Compose build + deploy + security audit |
| Health Check | `/health-check` | Gateway + agent health + security audit |
| Add Agent | `/add-agent-to-gateway` | Add agent to running gateway config |
| Workspace Audit | `/workspace-audit` | Audit all agent workspaces for compliance |
| Security Audit | `/security-audit` | Full OpenClaw security audit (tool policies, sandbox, network) |
| Systematic Debugging | `/systematic-debugging` | 6-phase debugging methodology |
| Feature Development | `/feature-dev` | 7-phase feature development lifecycle |
| TDD | `/tdd` | RED-GREEN-REFACTOR cycle enforcement |
| E2E Testing Loop | `/e2e-loop` | Automated exploratory testing |
| Create New Skill | `/new-skill` | Skill creation wizard |

### Commands

| Command | Purpose |
|---------|---------|
| `/commit` | Conventional commit with co-author |
| `/pr` | PR creation with template compliance |
| `/plan` | Architecture-first planning |
| `/code-review` | Parallel code + security review |
| `/prd-init` | Initialize JSON-based PRD |
| `/ralph-loop` | Iterative development loop |

## Architecture: What Gets Generated

After running `/pre-dev-setup`, your project looks like:

```
my-agent-swarm/
├── CLAUDE.md                        # Generated architecture + standards
├── docker-compose.yml               # Gateway container
├── .env                             # Secrets (from .env.example)
├── local-gateway/
│   ├── openclaw.json                # Hardened multi-agent config
│   └── deploy.sh                    # Deploy workspaces to ~/.openclaw/
├── orchestrator/
│   └── workspace/                   # Orchestrator agent files
├── agents/
│   └── {agent-name}/
│       └── workspace/
│           ├── IDENTITY.md          # Who the agent is
│           ├── SOUL.md              # Personality and behavior
│           ├── AGENTS.md            # Operating instructions + guardrails
│           ├── USER.md              # User/channel bindings
│           ├── TOOLS.md             # Available tools
│           ├── MEMORY.md            # Persistent agent memory
│           ├── CRON_JOBS.md         # Scheduled tasks
│           ├── context/             # Symlinks to shared context
│           ├── skills/              # Agent-specific skills
│           ├── knowledge/           # Domain knowledge
│           └── memory/              # Daily logs
├── owner/                           # Owner profile (shared context)
├── orgs/                            # Organization contexts
├── scripts/                         # Deployment + health scripts
├── templates/                       # Workspace + Docker templates
├── docs/
│   ├── AGENT-PATTERNS.md
│   ├── AGENT-CREATION-CHECKLIST.md
│   ├── LOCAL-DEPLOYMENT.md
│   ├── SECRETS-MANAGEMENT.md
│   └── SECURITY-GUIDE.md
└── .claude/                         # Claude Code infrastructure
```

## Security

This template implements defense-in-depth security based on [OpenClaw official docs](https://docs.openclaw.ai/gateway/security) and industry research:

- **Docker sandbox** — all agents run in isolated containers by default
- **Tool policies** — deny automation/runtime/fs groups; allowlist exec commands
- **Loopback binding** — gateway never exposed on 0.0.0.0
- **Credential hygiene** — scoped tokens in `.env` only, 600 file permissions
- **Skill vetting** — no auto-install from ClawHub (20% malicious rate documented)
- **Security audit** — `/security-audit` skill wraps `openclaw security audit --deep`
- **CVE awareness** — requires OpenClaw v2026.1.29+ (CVE-2026-25253 patch)

See the generated `docs/SECURITY-GUIDE.md` for full details.

## Docker Deployment

All agents run inside Docker, both locally and deployed:

```bash
# Build and start the gateway
docker compose up -d

# Check health
docker compose exec openclaw-gateway openclaw gateway health

# Security audit
docker compose exec openclaw-gateway openclaw security audit --deep
```

Multiple swarms can run as separate Docker Compose stacks on the same machine.

## Idle Context Budget

~1,600 tokens total (11 rules + 12 skill descriptions + 8 agent descriptions). Full content loads only on invocation.

## Customization

See [docs/CUSTOMIZATION.md](docs/CUSTOMIZATION.md) for adapting the system.
See [docs/ADDING-SKILLS.md](docs/ADDING-SKILLS.md) for creating project-specific skills.

## License

MIT
