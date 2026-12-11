# Intention Skills

**Modular, opt-in agent skills for [Intention Loop (Intention Driven Delivery)](https://github.com/djordjep/intention-loop).**

> **Status — Reference Proposal (Needs Battle-Testing):**  
> These six skills are **sane starting defaults** distilled from best practices and the [Intention Loop open specification](https://github.com/djordjep/intention-loop) — **not** battle-hardened shrink-wrap. Two (`intention-page` and `transcript-decisions`) evolve from earlier standalone use; the remaining four (`grill-intention`, `agentic-spike`, `layered-review`, `lock-three-doors`) are newly packaged proposals meant to be tested, measured, and tuned against real repositories and model releases. Treat every `SKILL.md` as editable source code for your team.

---

## Shop À La Carte (Zero Lock-In)

Every skill is independent. Install **one** skill that solves today's bottleneck, or compose **all six** to close the full loop. If neighboring artifacts (`BDR.md`, `intention/`, or `.logs/runs/*.jsonl`) are absent in a repository, each skill degrades gracefully rather than forcing the rest of the ceremony.

```mermaid
flowchart LR
  T["transcript-decisions (BDR.md)"] --> I["intention-page (PR-frozen HTML or MD)"]
  I --> G["grill-intention (Codebase grounding)"]
  G -.->|"Unknown tech limit?"| S["agentic-spike (15-min throwaway probe)"]
  S -.-> I
  G --> R["layered-review (Isolated Layers x Lenses)"]
  R -.->|"Escaped bug later"| L["lock-three-doors (Test + Gate + Catalog)"]
```

| Skill | Loop Stage | What it does | Standalone value? |
|---|---|---|---|
| **[`intention-page`](skills/intention-page/SKILL.md)** | Steps 1–2 | Triages first (skips 5-min fixes & clear bugs), authors PR-frozen `intention/NNN-slug.{html,md}` with deterministic hooks (`#goals`, `#non-goals`, `#constraints`, `#journeys`), and explains *why* each section exists. | **Yes** — immediate clarity on non-obvious features. |
| **[`transcript-decisions`](skills/transcript-decisions/SKILL.md)** | Step 2 | Distills call transcripts, chat exports, or owner-authored intention pages into proposed `BDR.md` entries (`Current` / `Open` / `Superseded`) behind a human approval gate, plus one `AGENTS.md` check line. | **Yes** — stops Intent Debt even without intention pages. |
| **[`grill-intention`](skills/grill-intention/SKILL.md)** | Step 3 | Pre-build codebase grounding: cross-checks a draft proposal against live repo interfaces, schemas, `BDR.md`, and `adr/`, interviewing the human in short rounds before any code is generated. | **Yes** — catches broken assumptions on any spec or PR plan. |
| **[`agentic-spike`](skills/agentic-spike/SKILL.md)** | Step 3 | Runs a timeboxed (~15-min) disposable probe on a throwaway branch/script against real dependencies to replace architectural guessing with one observed constraint, then deletes the spike code. | **Yes** — works on any repo hitting an empirical API/DB/CSS unknown. |
| **[`layered-review`](skills/layered-review/SKILL.md)** | Step 7 | Runs capability preflight (`UNVERIFIED` vs `PASS`) and slices narrow Parnas-isolated contexts across **Layers 0–5 × 4 Lenses** (Correctness, Security, History, Reversibility) for independent/specialized review seats. | **Yes** — upgrades PR review even before full loop adoption. |
| **[`lock-three-doors`](skills/lock-three-doors/SKILL.md)** | Step 9 | Post-mortem bug reinforcer: pairs an escaped bug's trace with its original intention/ledger to add (1) a provenance-tagged regression test, (2) a zero-token Layer-1 or review rule, and (3) a purpose-scoped catalog scenario (`misuse/`, `owasp/`, etc.). | **Yes** — turns any production bug into compounding immunity. |

---

## Quick Install (Cursor, Claude Code, or Generic Agents)

Clone once and copy only the skill folders you want — zero runtime dependencies, zero CLI daemons:

```bash
git clone https://github.com/djordjep/intention-skills.git /tmp/intention-skills
```

### Option A — Pick one skill (e.g., `grill-intention`)

```bash
# Personal skill (available in all projects):
cp -R /tmp/intention-skills/skills/grill-intention ~/.cursor/skills/          # Cursor
cp -R /tmp/intention-skills/skills/grill-intention ~/.claude/skills/          # Claude Code

# Or project-scoped skill (committed in Git for your team):
mkdir -p .cursor/skills && cp -R /tmp/intention-skills/skills/grill-intention .cursor/skills/
```

### Option B — Install selected skills (or `all`) via helper script

```bash
# Install two skills into the current repository for Cursor:
/tmp/intention-skills/scripts/install.sh --cursor --project . intention-page grill-intention

# Install all six as personal Cursor skills:
/tmp/intention-skills/scripts/install.sh --cursor all

# Install all six for Claude Code in a target repo:
/tmp/intention-skills/scripts/install.sh --claude --project /path/to/repo all
```

---

## Design Principles Behind These Defaults

1. **Protect human flow first:** Skills explicitly push back against ceremony on 5-minute fixes (`intention-page`), cap interview/review loops (`grill-intention`, `layered-review`), and require human approval before mutating durable ledgers (`transcript-decisions`).
2. **Concise context budgets:** Every `SKILL.md` stays compact (<170 lines) and loads supporting templates or matrices one level deep only when needed, avoiding prompt bloat.
3. **Honest capability reporting:** `layered-review` marks missing inputs (`BDR.md`, runtime `.jsonl` traces, independent model endpoints) as `UNVERIFIED` rather than fabricating green checkmarks.
4. **Format & surface flexibility:** `intention-page` supports both static HTML (visual collaboration canvas) and Markdown + Mermaid (native Git-host rendering); `lock-three-doors` adapts catalog targets to the project's actual surface (API-only `owasp/` vs. full-stack `misuse/`).

---

## Help Battle-Test Them

Found a prompt edge case where an agent over-asks, misses a boundary, or leaks builder context into review? Open an issue or PR — see [`CONTRIBUTING.md`](CONTRIBUTING.md).

Licensed under [MIT](LICENSE).
