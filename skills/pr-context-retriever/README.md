# PR Context Retriever Skill

Read-only, advisory skill and subagent that reconstructs and verifies pull request context when ticket acceptance criteria are missing or weak, and assesses blast radius.

## Entry point
- [SKILL.md](SKILL.md) — two-phase workflow (gather evidence, then verify), claim tags, budget and output contract.
- [Subagent setup](references/subagent-setup.md) — wiring it into GitHub Copilot or Claude Code and validating it.

## Supporting assets
- `templates/` contains the platform frontmatter and the generated, self-contained agent files for Copilot and Claude Code.
- `scripts/build-agents.sh` regenerates those agent files from `SKILL.md`. Edit `SKILL.md`, then run it.

The output is advisory context for a human reviewer, not an approval decision.
