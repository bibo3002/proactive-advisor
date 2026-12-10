# Validation report — 1.0-rc1

## Static and reference-model checks

32 PASS. Python executed these checks on the generated package. Marker tests model the regex and content preservation; they do not execute the PowerShell implementation.

- PASS — Adapter parity: adapters/claude-code/CLAUDE.md
- PASS — Adapter parity: adapters/cline/proactive-advisor.md
- PASS — Adapter parity: adapters/codex/AGENTS.md
- PASS — Adapter parity: adapters/cursor/proactive-advisor.mdc
- PASS — Adapter parity: adapters/cursor/user-rules.md
- PASS — Adapter parity: adapters/gemini-cli/GEMINI.md
- PASS — Adapter parity: adapters/generic-llm/SYSTEM_PROMPT.txt
- PASS — Adapter parity: adapters/github-copilot/copilot-instructions.md
- PASS — Adapter parity: adapters/grok-build/user-rules.md
- PASS — Adapter parity: adapters/opencode/AGENTS.md
- PASS — Adapter parity: adapters/roo-code/proactive-advisor.md
- PASS — Adapter parity: adapters/windsurf/global_rules.md
- PASS — Skill name matches directory
- PASS — Description length and presence
- PASS — Canonical core embedded in Skill
- PASS — Skill reference exists: references/decision-protocol.md
- PASS — Skill reference exists: references/verification-protocol.md
- PASS — ChatGPT compact character limit
- PASS — ChatGPT full character limit
- PASS — 20 unique complete behavioral cases
- PASS — Marker round-trip model 1
- PASS — Marker round-trip model 2
- PASS — Marker round-trip model 3
- PASS — Marker round-trip model 4
- PASS — Marker round-trip model 5
- PASS — Marker round-trip model 6
- PASS — Marker model preserves outside edits
- PASS — Edited managed body fails hash model
- PASS — Installer entry point exists: Install
- PASS — Installer entry point exists: Uninstall
- PASS — Installer entry point exists: Update
- PASS — Installer entry point exists: Test-Installation

## Not run

- PowerShell parsing or execution (PowerShell unavailable here).
- Windows installation, update and removal smoke test.
- Live agent context loading and behavioral tests (20 scenarios supplied, 0 run).
- Manual adapters in their target applications.

No installation or modification of the user’s PC was performed.
