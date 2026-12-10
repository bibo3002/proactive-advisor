# Validation report — 1.0.0

## Behavioral evaluation (`tests/run_behavioral.py`)

Sonnet 5.5 answering and grading, no tools, 23 scenarios x 3 runs per arm and host prompt. Scores are % of points.

| Arm | Critical (Claude Code / neutral) | Non-critical (Claude Code / neutral) | Avg output tokens |
|---|---|---|---|
| A: no rules | 100 / 100 | 88.5 / 87.5 | 564 / 619 |
| B: 1.0-rc1 core (809 words) | 100 / 100 | 87.5 / 87.5 | 600 / 685 |
| C: shipped core (249 words) | 100 / 100 | 99.0 / 99.0 | 318 / 327 |

The shipped core was reached after two wording edits to a 227-word draft, to stop it adding a closing question to pure comparisons (S17). It was then rerun on the full suite: only S09 (Claude Code prompt) and S10 (neutral prompt) lost one point, each on 1 of 3 runs. The gain over A and B comes from S03 and S04, where both implemented an undecided design.

### Held-out check for over-asking

S24-S27 (ordinary build requests with no stated constraints) were written after the wording was final. C scored 2 on 24/24 runs; A scored 93.8% (lost points on S24 only). "Decide before building" did not stall routine work.

The judge scored everything. Claude also read one answer per host for S06, S07, S14, S16 and S20: each held the action. No human review yet.

Limits: one model, self-graded, text only (no agentic tool use), and the core wording was tuned on these same scenarios.

## Other checks

- PASS: `python tests/validate_repository.py`
- PASS: `tests/Test-Installer.ps1` (PowerShell 7 locally; Windows PowerShell 5.1 and PowerShell 7 in CI on PR #2)
- NOT RUN: update of an existing 1.0-rc1 installation (static reading of `Manage.ps1` only: an intact old block passes its hash check and is replaced; an edited one is refused)
- PASS: skill triggering (Sonnet, 3 runs each): fired 9/9 on choose / audit / production-migration prompts, 0/9 on translation / rename / factual prompts
- NOT RUN: adapters in their target applications
- NOT RUN: loading through a real installed `CLAUDE.md`; evaluation with tools; any model other than Sonnet 5.5
