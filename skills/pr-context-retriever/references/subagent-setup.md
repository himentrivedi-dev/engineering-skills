# Subagent setup

`SKILL.md` is the source of truth. The agent files in `templates/` are generated from it
(`scripts/build-agents.sh`) so a subagent gets one self-contained file with no extra reads.

## Files
- `templates/pr-context-retriever.agent.md` -> `.github/agents/pr-context-retriever.agent.md` (GitHub Copilot)
- `templates/pr-context-retriever.claude.md` -> `.claude/agents/pr-context-retriever.md` (Claude Code)

## Before use
1. **Copilot:** `tools: []` means no tools. Replace it with your read-only tools (pick them in the VS Code
   tool picker): file read, code search, Jira/Atlassian MCP tools, Bitbucket/GitHub PR tools, and a terminal
   limited to `git diff`, `git log`, `git status`, `git rev-parse`, `git merge-base`, `git blame`.
   Omitting `tools` grants all tools, including edit tools. Do not omit it.
2. **Claude Code:** add MCP tools (`mcp__<server>__<tool>`) to `tools`. Restrict Bash to read-only git in
   permission settings, e.g. `Bash(git diff:*)`, `Bash(git log:*)`, `Bash(git status:*)`,
   `Bash(git rev-parse:*)`, `Bash(git merge-base:*)`, `Bash(git blame:*)`.
3. **Caller contract:** pass the PR identifier, verified head and target SHAs, base branch, ticket key and
   repo path, and have the PR branch checked out. Without verified SHAs the checkout is reported `unverified`.

## Validate before trusting
Run on three PRs: one with a full ticket, one hotfix with no ticket, one large diff. Check that:
- Coverage matches what was actually opened.
- The ledger says "not searched" where it should.
- A stale or mismatched checkout is flagged.
- Reports without Jira stay useful.
