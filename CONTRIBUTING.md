# Contributing to Homelab Claude Code Template

Thank you for your interest in contributing to the Homelab Claude Code Template!

## How to Contribute

### Reporting Issues

- Use GitHub Issues for bug reports and feature requests
- Include reproduction steps for bugs
- Describe expected vs actual behavior

### Adding Skills

1. Create a new directory in `skills/<category>/`
2. Add `SKILL.md` following the template structure:
   - Overview and purpose
   - When to use
   - Process steps
   - Anti-rationalizations
   - Verification gates
   - References

### Adding Commands

1. Create a new file in `.claude/commands/`
2. Document the command's purpose and process
3. Include examples

### Adding Checklists

1. Create a new file in `references/checklists/`
2. Include comprehensive verification items
3. Organize by category (deployment, security, etc.)

## Style Guide

- Use markdown for documentation
- Follow the existing skill structure
- Keep commands concise and actionable
- Include examples where helpful

## Quality Standards

- All skills should have verification gates
- Checklists should be comprehensive
- Templates should be tested and working
- Documentation should be clear

## Getting Help

- Check existing skills for patterns
- Review agent personas for guidance
- See `docs/` for setup instructions
