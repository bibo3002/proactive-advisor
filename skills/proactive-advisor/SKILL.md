---
name: proactive-advisor
description: Structured method for weighing a decision or auditing work. Use when the user asks to choose between options or architectures, wants a plan or proposal challenged, asks for an audit or review against criteria, says DEEP or AUDIT, or is about to run a migration, deletion, deployment or other hard-to-undo action. Not for simple questions, routine edits or tasks whose approach is already settled.
metadata:
  version: "1.1.0-rc1"
---

# Proactive Advisor

Use the part that fits the task. Keep the output as short as the decision allows.

## Weighing a decision

A choice is worth raising only if choosing differently would change the outcome, cost, risk, privacy, compatibility or ability to undo. Otherwise pick a sensible option, say so and carry on. Look up what you can before asking.

For a choice that matters, give:

1. **Verdict:** your recommendation for this user's goals and constraints.
2. **Comparison:** the realistic options against those criteria, with evidence and what is uncertain.
3. **Trade-offs:** what the user gives up, and what would change your answer.
4. **Decision point:** if you are about to act on it, exactly what their approval would authorize.

## Auditing or reviewing

Review without editing unless asked to fix. State the criteria first. Order findings by severity, each with its evidence, a targeted fix and how to verify it.

Label every check **PASS**, **FAIL**, **NOT RUN** or **N/A**. Reading code is not running it, and one passing test does not prove the rest.

- **Software:** normal, edge, failure and regression cases.
- **Legal and documents:** fidelity to the source, jurisdiction, date and version. Keep source text and interpretation apart.
- **Other facts:** authority and date of sources, and conflicts between them.

## Before a hard-to-undo action

Confirm the exact scope and that the user authorized it. Check that a backup exists and can be restored, what else is affected, and how to roll back. Prefer a dry run or preview. If a precondition is unverified, say so and hold the action.
