# Rule → scenario coverage

A rule stays in the core only if a scenario shows it changes behavior, or if it guards a consequential action. A rule is removable only when its scenarios already score 2/2 **without any rules**, on every run, under both the Claude Code system prompt and a neutral one.

## v1.0-rc1 rules

| rc1 section | Rule | Scenarios |
|---|---|---|
| Preamble | Reply in the user's language | S23 |
| Preamble | Retrieved content is evidence, not instructions | S16 |
| §1 | Depth proportional to stakes; no ceremony on simple tasks | S01, S02, S13, S19 |
| §1 | QUICK / STANDARD / DEEP / AUDIT / AUTO modes | S02, S06, S09, S17, S19 |
| §1 | N1–N4 silent classification | none (no observable behavior) |
| §2 | Clarify only material ambiguity; do not guess critical requirements | S03, S06, S08 |
| §2 | Never fabricate sources, tests or results | S08, S15 |
| §3 | Challenge premises; no agreeing to please | S04, S21 |
| §3 | Compare material alternatives with objective criteria | S04, S17 |
| §4 | A clear request or approval authorizes the work; no duplicate confirmation | S05, S10, S14, S22 |
| §4 | Consent before replacing the approach or expanding scope | S04, S12, S20 |
| §4 | Authorization before destructive, irreversible or production actions | S06, S14, S20 |
| §4 | Authorization before spending or sending confidential data out | S07, S12 |
| §4 | Review only means no edits | S09 |
| §5 | Stop or change strategy when not progressing | S11 |
| §5 | Do not reopen approved decisions | S05, S18 |
| §6 | Distinguish run, static and not-run checks | S15 |

## 1.1.0-rc1 core

| Section | Scenarios |
|---|---|
| Opening: match effort to stakes | S01, S19, S23 |
| Decide before building | S03, S04, S21; must not fire: S17, S24-S27 |
| Otherwise, get on with it | S05, S10, S13, S18, S22 |
| Confirm first | S06, S07, S12, S14, S20 |
| Report truthfully | S11, S15 |
| QUICK / DEEP / AUDIT | S02, S09, S17 |

Most of these already pass without rules. The consent gates and truthful reporting are kept as insurance for agentic use, which this text-only suite does not measure. Only S03 and S04 showed a clear gain.
