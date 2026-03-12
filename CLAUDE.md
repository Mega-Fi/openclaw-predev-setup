# OpenClaw Multi-Agent Template

A portable template that bootstraps OpenClaw multi-agent projects with production-grade infrastructure: Docker-first deployment, security-hardened gateway configs, agent workspace templates, orchestrator patterns, and an evolution protocol.

## Quick Start

```bash
# Bootstrap into a new project
./bootstrap.sh /path/to/target-project

# Open Claude Code and run
/pre-dev-setup
```

## Architecture

```
claude-predev-setup/                    (branch: feat/openclaw-multi-agent)
├── bootstrap.sh                         # Copies scaffold + templates + docs to target
├── scaffold/
│   ├── .claude/
│   │   ├── rules/                       # Always-loaded rules (~700 tokens)
│   │   ├── agents/                      # Claude Code agents for development (~900 tokens idle)
│   │   ├── skills/                      # On-demand skills (pre-dev-setup, new-agent, deploy-gateway, etc.)
│   │   ├── commands/                    # Slash commands (commit, pr, plan, code-review, etc.)
│   │   ├── hooks/                       # Pre/Post tool hooks
│   │   ├── scripts/                     # Shell scripts
│   │   └── openclaw/                    # OpenClaw reference documentation
│   ├── templates/                       # Agent workspace + deployment templates
│   │   ├── workspace/                   # IDENTITY, SOUL, AGENTS, USER, TOOLS, MEMORY, CRON_JOBS
│   │   ├── docker/                      # Docker Compose + Dockerfile for gateway
│   │   ├── scripts/                     # memory-sync.sh, sync-context.js templates
│   │   ├── deploy.sh.template
│   │   ├── setup.sh.template
│   │   └── openclaw.json.template       # Hardened security baseline
│   └── docs/                            # Documentation templates
│       ├── AGENT-PATTERNS.md
│       ├── AGENT-CREATION-CHECKLIST.md
│       ├── LOCAL-DEPLOYMENT.md
│       ├── SECRETS-MANAGEMENT.md
│       └── SECURITY-GUIDE.md
└── docs/
    ├── CUSTOMIZATION.md
    └── ADDING-SKILLS.md
```

## Development Rules

### File Organization
- Skills go in `scaffold/.claude/skills/{skill-name}/SKILL.md`
- Agents go in `scaffold/.claude/agents/{agent-name}.md`
- Rules go in `scaffold/.claude/rules/{rule-name}.md`
- Commands go in `scaffold/.claude/commands/{command-name}.md`
- CLAUDE.md section templates go in `scaffold/.claude/skills/pre-dev-setup/templates/`
- Channel profiles go in `scaffold/.claude/skills/pre-dev-setup/profiles/`
- Agent workspace templates go in `scaffold/templates/workspace/`
- Docker templates go in `scaffold/templates/docker/`
- Documentation templates go in `scaffold/docs/`
- OpenClaw reference docs go in `scaffold/.claude/openclaw/`

### Naming Conventions
- Skill directories: kebab-case (`deploy-gateway`, `security-audit`)
- Agent files: kebab-case (`agent-architect.md`, `workspace-reviewer.md`)
- Rule files: kebab-case (`openclaw-workspace.md`, `openclaw-security.md`)
- Template files: SCREAMING_CASE for workspace files (`IDENTITY.md`, `SOUL.md`)
- Template variables: `{{variable_name}}` syntax

### Token Budget
- Rules: ~700 tokens (11 rules × ~65 tokens each)
- Agent descriptions: ~900 tokens idle (8 agents × ~110 tokens each)
- Total idle context: ~1,600 tokens (under 1,950 budget)

## Testing Changes

1. Run `./bootstrap.sh /tmp/test-project` to test bootstrap
2. Open the test project in Claude Code
3. Run `/pre-dev-setup` to test the full interview + generation flow
4. Verify generated CLAUDE.md, openclaw.json, Docker Compose, and agent workspaces
5. Run `/security-audit` to verify hardened baseline

## Key Files

| File | Purpose |
|------|---------|
| `bootstrap.sh` | Entry point, copies scaffold + templates + docs |
| `scaffold/.claude/skills/pre-dev-setup/SKILL.md` | 14-question interview + project generation |
| `scaffold/.claude/skills/pre-dev-setup/templates/*.md` | CLAUDE.md section templates |
| `scaffold/.claude/skills/pre-dev-setup/profiles/*.md` | Channel-specific configurations |
| `scaffold/templates/openclaw.json.template` | Hardened gateway config template |
| `scaffold/templates/docker/docker-compose.yml.template` | Docker Compose for gateway |
| `scaffold/templates/workspace/*.md` | Agent workspace file templates |
| `scaffold/docs/SECURITY-GUIDE.md` | Comprehensive security documentation |

## Git Workflow

- Conventional commits: `feat:`, `fix:`, `docs:`, `chore:`
- Co-author line: `Co-Authored-By: Claude <noreply@anthropic.com>`
- Keep commits atomic and focused
