# Contributing & Battle-Testing Feedback

These skills are **reference proposals** for [Intention Loop](https://github.com/djordjep/intention-loop). Real agent behavior shifts across models, context sizes, and codebases, so empirical reports are far more valuable than theoretical prompt expansions.

## What makes a great issue or PR

1. **Concrete failure trace:** Describe the task, model/harnesses used (Cursor, Claude Code, Codex, local runner), what the skill instructed, and how the agent misbehaved (e.g., *"created an intention page for a 3-line bug"*, *"asked 14 interview questions instead of checking the schema itself"*, *"marked Layer 4 PASS without a runtime log"*).
2. **Token discipline:** Keep every `SKILL.md` under 200 lines. When adding guidance, prefer deleting vague prose or moving reference tables into a one-level-deep sibling file.
3. **Zero cross-skill lock-in:** Never assume the user installed all six skills. Each skill must check whether optional files (`BDR.md`, `adr/`, `intention/`, `misuse/`, `owasp/`) exist and degrade cleanly when absent.
