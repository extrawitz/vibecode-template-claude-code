# Skills Directory

This directory contains structured workflows for AI coding agents.

## Skill Anatomy

Each skill follows this structure:

```
skills/<category>/<skill-name>/
├── SKILL.md           # Main entry point (overview + process)
├── references/        # Supporting references (loaded on demand)
│   ├── steps.md       # Detailed steps
│   ├── checklists.md  # Verification checklists
│   └── templates/     # Code/config templates
└── rationalizations/  # Common anti-patterns to avoid
```

## Skill Categories

### define/
Skills for cataloging and inventorying homelab infrastructure.

### plan/
Skills for planning deployments, scaling, and architecture decisions.

### build/
Skills for building, deploying, and configuring services.

### verify/
Skills for validating deployments and running tests.

### review/
Skills for security auditing and quality checks.

### ship/
Skills for release management and rollback procedures.

## Skill Template

```
---
name: skill-name
description: One-line description of the skill
type: define|plan|build|verify|review|ship
---

# Skill Name

Brief overview of what this skill does and when to use it.

## When to Use

- Use this skill when...
- Do not use when...

## Process

### Step 1: [Action]

[Detailed instructions]

### Step 2: [Action]

[Detailed instructions]

## Anti-Rationalizations

| Excuse | Response |
|--------|----------|
| "I'll just do it manually" | Manual changes aren't reproducible |
| "It works on my machine" | Homelab needs consistency |

## Verification Gates

- [ ] Checklist item 1
- [ ] Checklist item 2

## References

- [Related skill](../related-skill/SKILL.md)
- [Tool documentation](https://example.com)
```
