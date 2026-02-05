# Adding Skills Guide

## What is a Skill?

A skill is a set of instructions that Claude follows when a specific scenario is detected or when explicitly invoked via `/skill-name`. Skills live in `.claude/skills/{skill-name}/SKILL.md`.

## Skill Types

| Type | Purpose | Example |
|------|---------|---------|
| **Discipline** | Enforces a methodology | TDD, systematic debugging |
| **Technique** | Teaches a specific approach | Frontend design, API scaffolding |
| **Pattern** | Applies a reusable pattern | Feature development phases |
| **Reference** | Provides information/lookup | API docs, style guides |

## Quick Start

Use `/new-skill` for guided creation with CSO optimization and TDD validation.

## Manual Creation

### 1. Create the Directory

```bash
mkdir -p .claude/skills/my-skill
```

### 2. Write SKILL.md

```markdown
---
name: my-skill
description: |
  Use when [specific trigger conditions].
  Triggers: "keyword1", "keyword2", "keyword3".
  NEVER [common mistake to avoid].
---

# My Skill

## THE RULE
[One-sentence non-negotiable rule]

## THE METHOD
1. Step one
2. Step two
3. Step three

## RATIONALIZATION TABLE
| Excuse | Why It's Wrong | What To Do Instead |
|--------|---------------|-------------------|
| "It's faster to skip step 1" | Missing context leads to wrong fixes | Always complete step 1 first |

## ABSOLUTE PROHIBITION
- NEVER skip directly to implementation
- NEVER guess without evidence
```

### 3. Test the Skill

Invoke it with `/my-skill` in Claude Code and verify:
- Does it trigger on the right keywords?
- Does Claude follow all steps in order?
- Are there loopholes Claude could exploit to skip steps?

## CSO Rules (Claude Search Optimization)

The description in YAML frontmatter determines when Claude auto-detects the skill.

**DO:**
- Start with "Use when..."
- List specific trigger phrases users might say
- Include symptoms that indicate the skill is needed

**DON'T:**
- Summarize the workflow (Claude follows the summary shortcut)
- Use generic language ("helps with development")
- Exceed 3 lines

## Token Budget

Keep skills under 500 words. If longer, the skill is trying to do too much — consider splitting into multiple skills.

## TDD for Skills

Before finalizing, validate with RED-GREEN-REFACTOR:

1. **RED**: Without the skill, would Claude handle the scenario correctly? (Expected: no)
2. **GREEN**: With the skill, does Claude follow the methodology? Verify trigger + body
3. **REFACTOR**: Close rationalization loopholes. Add to RATIONALIZATION TABLE.

## Examples

See the built-in skills for reference:
- `.claude/skills/systematic-debugging/SKILL.md` — Discipline type
- `.claude/skills/frontend-design/SKILL.md` — Technique type
- `.claude/skills/feature-dev/SKILL.md` — Pattern type
- `.claude/skills/tdd/SKILL.md` — Discipline type
