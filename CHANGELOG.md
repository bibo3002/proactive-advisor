# Changelog

## 1.1.0-rc1

- Core cut from 809 to 249 words, focused on measured gaps and consent gates.
- Skill no longer duplicates the core; it holds decision, audit and pre-action methods. `references/` removed.
- All adapters, including both ChatGPT files, now carry the same core.
- Added `tests/run_behavioral.py`, `tests/rule-coverage.md` and scenarios S21-S27; fixed S17.

## 1.0-rc1
- Adopt Apache License 2.0 and prepare private GitHub repository publication.
- Integrates the sixteen agreed decisions.
- Adds permanent core, portable Skill, adapters, reversible preview-first installer and evaluation scenarios.
- Runtime verification pending.
