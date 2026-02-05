# claude-pre-dev-setup

A portable, project-agnostic system that bootstraps any new Claude Code project with production-grade infrastructure: CLAUDE.md, rules, skills, sub-agents, commands, hooks, and an evolution protocol that grows with the project.

## Quick Start

### 1. Install (one-time)

```bash
git clone https://github.com/YOUR_ORG/claude-pre-dev-setup.git ~/.claude-templates/pre-dev-setup
echo 'alias claude-init="~/.claude-templates/pre-dev-setup/bootstrap.sh"' >> ~/.zshrc
source ~/.zshrc
```

### 2. Bootstrap a Project

```bash
cd ~/Projects/my-new-project
claude-init .
```

This copies the scaffold into your project's `.claude/` directory.

### 3. Run Setup

Open Claude Code in your project and run:

```
/pre-dev-setup
```

Claude will interview you about your project (tech stack, deployment target, preferences) and generate a customized CLAUDE.md with all conventions and rules.

## What You Get

### Rules (always-loaded, ~450 tokens)

| Rule | Purpose |
|------|---------|
| `coding-style` | Immutability, file <800 lines, functions <50 lines |
| `git-workflow` | Conventional commits, PR process, co-author |
| `testing` | TDD principles, coverage thresholds |
| `security` | OWASP awareness, input validation, no secrets |
| `output-format` | Structured file/architecture update format |
| `agents` | Auto-delegation criteria |
| `performance` | Model selection, context management |
| `parallel-dispatch` | When/how to dispatch parallel agents |

### Agents (6 core, ~600 tokens idle)

| Agent | Purpose |
|-------|---------|
| `planner` | 4-phase planning with bite-sized execution steps |
| `code-architect` | Architecture design + deep codebase exploration |
| `code-reviewer` | Dual-target review with confidence scoring |
| `security-reviewer` | OWASP Top 10 + 9 code pattern checks |
| `work-verifier` | Comprehensive verification (tests, quality, requirements) |
| `tester` | E2E + unit tests + coverage reporting |

### Skills (8 total, ~800 tokens idle)

| Skill | Invocation |
|-------|------------|
| Systematic Debugging | `/systematic-debugging` |
| TDD | `/tdd` |
| Frontend Design | `/frontend-design` |
| 10/10 Frontend | `/10-10-frontend` |
| Webapp Testing | `/webapp-testing` |
| Feature Development | `/feature-dev` |
| Create New Skill | `/new-skill` |
| Create New Agent | `/new-agent` |

### Commands

| Command | Purpose |
|---------|---------|
| `/commit` | Conventional commit with co-author |
| `/pr` | PR creation with template compliance |
| `/plan` | Architecture-first planning |
| `/code-review` | Parallel code + security review |
| `/prd-init` | Initialize JSON-based PRD |
| `/ralph-loop` | Iterative development loop |

### Hooks

- **PreToolUse**: Security pattern detection (9 vulnerability patterns)
- **PostToolUse**: Auto-formatting, type checking (configured per stack)
- **Stop**: Work verification prompt before session exit

## Idle Context Budget

~1,850 tokens total (8 rules + 8 skill descriptions + 6 agent descriptions). Full content loads only on invocation.

## Evolution Protocol

The system ships lean and grows with your project:

- **Capability Gap Detection**: Claude suggests new agents/skills when it detects a need
- **Institutional Learning**: Mistakes get added to CLAUDE.md, patterns become rules
- **On-Demand Creation**: Use `/new-skill` and `/new-agent` to extend the system

## Supported Stacks

Pre-built profiles for:
- TypeScript + Node.js
- Python + FastAPI
- Next.js + React
- Generic (any stack — customized during setup)

## Customization

See [docs/CUSTOMIZATION.md](docs/CUSTOMIZATION.md) for how to adapt the system to your needs.

See [docs/ADDING-SKILLS.md](docs/ADDING-SKILLS.md) for creating project-specific skills.

## Re-running Setup

Running `/pre-dev-setup` again will:
1. Back up existing CLAUDE.md to `CLAUDE.md.backup`
2. Re-interview you
3. Regenerate everything

## Merging into Existing Projects

```bash
claude-init /path/to/existing-project
# Choose [m] for merge — adds missing files without overwriting existing ones
```

## License

MIT
