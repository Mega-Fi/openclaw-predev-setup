# claude-pre-dev-setup

A portable, project-agnostic system that bootstraps any Claude Code project with production-grade infrastructure: CLAUDE.md generation, rules, skills, sub-agents, commands, hooks, and an evolution protocol.

## Quick Start

```bash
# Bootstrap into a new project
./bootstrap.sh /path/to/target-project

# Or use the alias after setup
claude-init .
```

## Architecture

```
claude-pre-dev-setup/
├── bootstrap.sh                    # Main entry point - copies scaffold to target
├── scaffold/                       # Template files copied to target projects
│   └── .claude/
│       ├── rules/                  # Always-loaded rules (~450 tokens)
│       │   ├── coding-style.md
│       │   ├── git-workflow.md
│       │   ├── testing.md
│       │   ├── security.md
│       │   ├── output-format.md
│       │   ├── agents.md
│       │   ├── performance.md
│       │   └── parallel-dispatch.md
│       ├── agents/                 # Sub-agent definitions (~600 tokens idle)
│       │   ├── planner.md
│       │   ├── code-architect.md
│       │   ├── code-reviewer.md
│       │   ├── security-reviewer.md
│       │   ├── work-verifier.md
│       │   └── tester.md
│       ├── skills/                 # On-demand skills
│       │   ├── pre-dev-setup/      # Main setup skill with templates
│       │   ├── systematic-debugging/
│       │   ├── tdd/
│       │   ├── frontend-design/
│       │   ├── 10-10-frontend/
│       │   ├── webapp-testing/
│       │   ├── feature-dev/
│       │   ├── new-skill/
│       │   └── new-agent/
│       ├── commands/               # Slash commands
│       │   ├── commit.md
│       │   ├── pr.md
│       │   ├── plan.md
│       │   ├── code-review.md
│       │   ├── prd-init.md
│       │   └── ralph-loop.md
│       ├── scripts/                # Shell scripts
│       │   └── ralph-loop-headless.sh
│       └── hooks/                  # Pre/Post tool hooks
│           ├── hooks.json
│           └── security_reminder_hook.py
├── docs/
│   ├── CUSTOMIZATION.md
│   └── ADDING-SKILLS.md
└── README.md
```

## Development Rules

### File Organization
- Skills go in `scaffold/.claude/skills/{skill-name}/SKILL.md`
- Agents go in `scaffold/.claude/agents/{agent-name}.md`
- Rules go in `scaffold/.claude/rules/{rule-name}.md`
- Commands go in `scaffold/.claude/commands/{command-name}.md`
- Templates for /pre-dev-setup go in `scaffold/.claude/skills/pre-dev-setup/templates/`
- Stack profiles go in `scaffold/.claude/skills/pre-dev-setup/profiles/`

### Naming Conventions
- Skill directories: kebab-case (`systematic-debugging`, `10-10-frontend`)
- Agent files: kebab-case (`code-reviewer.md`, `work-verifier.md`)
- Rule files: kebab-case (`coding-style.md`, `git-workflow.md`)
- Command files: kebab-case (`code-review.md`, `ralph-loop.md`)

### When Adding New Content
- **New skill**: Create `scaffold/.claude/skills/{name}/SKILL.md` with YAML frontmatter
- **New agent**: Create `scaffold/.claude/agents/{name}.md` with role, triggers, and phases
- **New rule**: Create `scaffold/.claude/rules/{name}.md` (keep under 100 tokens)
- **New command**: Create `scaffold/.claude/commands/{name}.md`
- **New template**: Add to `scaffold/.claude/skills/pre-dev-setup/templates/`
- **New profile**: Add to `scaffold/.claude/skills/pre-dev-setup/profiles/`

### Token Budget
- Rules should be concise (~50-100 tokens each, ~450 total)
- Agent descriptions should be minimal when idle (~100 tokens each)
- Skills load on-demand, so they can be longer
- Total idle context budget target: ~1,850 tokens

## Testing Changes

1. Run `./bootstrap.sh /tmp/test-project` to test bootstrap
2. Open the test project in Claude Code
3. Run `/pre-dev-setup` to test the full flow
4. Verify generated CLAUDE.md and customized files

## Git Workflow

- Conventional commits: `feat:`, `fix:`, `docs:`, `chore:`
- Co-author line: `Co-Authored-By: Claude <noreply@anthropic.com>`
- Keep commits atomic and focused

## Key Files

| File | Purpose |
|------|---------|
| `bootstrap.sh` | Entry point, handles merge/overwrite logic |
| `scaffold/.claude/skills/pre-dev-setup/SKILL.md` | Main setup orchestrator |
| `scaffold/.claude/skills/pre-dev-setup/templates/*.md` | CLAUDE.md template sections |
| `scaffold/.claude/skills/pre-dev-setup/profiles/*.md` | Stack-specific configurations |
