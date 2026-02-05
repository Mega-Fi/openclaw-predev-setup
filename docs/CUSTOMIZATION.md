# Customization Guide

## Customizing Rules

Rules in `.claude/rules/` are loaded into every Claude Code conversation. Edit them directly to match your project's standards.

### Adding a Rule

Create a new `.md` file in `.claude/rules/`:

```markdown
## My Custom Rule

- Rule 1
- Rule 2
```

Keep rules concise — every rule adds to the idle context budget.

### Modifying Existing Rules

Edit any rule file directly. Common customizations:

- **coding-style.md**: Change file/function length limits, naming conventions
- **git-workflow.md**: Change commit format, branch naming, PR process
- **testing.md**: Adjust coverage thresholds, testing strategies
- **security.md**: Add domain-specific security requirements

## Customizing Agents

Agents in `.claude/agents/` are invoked on-demand. Each has placeholders that `/pre-dev-setup` fills in.

### Manual Customization

Replace placeholders in any agent file:
- `{TECH_STACK}` → your tech stack
- `{BUILD_COMMAND}` → your build command
- `{TEST_COMMAND}` → your test command
- `{LINT_COMMAND}` → your lint command
- `{DEPLOY_TARGET}` → your deployment target

### Creating Custom Agents

Use `/new-agent` or create manually:

```markdown
---
name: my-agent
description: |
  What this agent does. When to invoke it.
tools: Read, Grep, Glob, Bash
model: sonnet
---

# My Agent

Instructions for the agent.
```

Save to `.claude/agents/my-agent.md`.

## Customizing Skills

### Adding Skills

Use `/new-skill` for guided creation, or create manually:

```
.claude/skills/my-skill/SKILL.md
```

Follow CSO rules for the description:
- Start with "Use when..."
- List specific trigger conditions
- NEVER summarize the workflow in the description

### Removing Skills

Delete the skill directory from `.claude/skills/`. The skill will no longer be available.

## Customizing Commands

Commands in `.claude/commands/` are invoked via `/command-name`.

### Adding a Command

Create `.claude/commands/my-command.md`:

```markdown
---
description: "What this command does"
allowed-tools: ["Bash(git:*)", "Read", "Write"]
---

Instructions for Claude when this command is invoked.
```

## Customizing Hooks

Edit `.claude/hooks/hooks.json` to add, remove, or modify hooks.

### Disabling a Hook

Remove the hook entry from `hooks.json`.

### Adding PostToolUse Hooks

Common additions:
- Auto-formatter for your language
- Type checker
- Test runner on file save

## Stack-Specific Settings

### settings.local.json

Configure tool permissions in `.claude/settings.local.json`:

```json
{
  "permissions": {
    "allow": ["Bash(npm test)", "Bash(npm run build)"],
    "deny": ["Bash(rm -rf:*)"]
  }
}
```

### MCP Integrations

Copy `.mcp.json.example` to `.mcp.json` and fill in your tokens.
