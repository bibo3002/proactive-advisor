# Proactive Advisor

**Portable, always-on working rules for AI agents — with an optional Agent Skill.**

A short set of rules: decide before building when a major choice is open, get on with routine work, confirm before consequential actions, and report truthfully. The core is written in English; agents should respond in the user's language.

> **Version 1.0.0.** Behavior has been evaluated with Claude Sonnet only, in text-only runs; the other adapters are untested templates. No rules guarantee that a model or product will obey them, and compatibility varies by host. No automatic installation is attempted when you clone this repository.

## Why both instructions and a Skill?

A standard `SKILL.md` is discovered when relevant; its full content is not guaranteed to load for every turn. For truly persistent guidance, install **`core/AGENTS.md` through your agent's native user-wide instructions**. The `skills/proactive-advisor/` Skill does not repeat the core: it adds on-demand methods for weighing a decision, auditing work and preparing a hard-to-undo action, where the agent supports Agent Skills.

## Quick start — Windows

Download or clone the repository, examine scripts and run an isolated smoke test before applying changes:

```powershell
.\tests\Test-Installer.ps1
.\installers\Install.ps1 -Agent Codex,Claude,Gemini,OpenCode
# After reviewing the preview, choose your agents:
.\installers\Install.ps1 -Agent Codex,Claude -Apply
.\installers\Test-Installation.ps1 -Agent Codex,Claude
```

By default the installer **only previews** changes. It does not require administrator rights or network access. Existing instructions are preserved and backed up; uninstall removes the managed block, not unrelated instructions. Read [full French installation guide](docs/INSTALLATION.fr.md) for important caveats, paths and recovery instructions. Do not publish any backups or your personal instructions.

## Modes and safeguards

Say `QUICK` for less ceremony, `DEEP` for more exploration or `AUDIT` for a review without changes. None of them skips a confirmation.

## Compatibility

The installer targets user-level instruction files for **Codex CLI, Claude Code, Gemini CLI and OpenCode**. Other adapters in `adapters/` are templates for manual configuration (Cursor, Copilot, ChatGPT, Windsurf, Cline, Roo Code, Grok Build and generic LLM APIs). Host products can change their instruction-loading locations and limits; inspect what actually loaded before relying on it.

## Repository layout

| Directory | Purpose |
| --- | --- |
| `core/` | Canonical, always-on instruction text |
| `skills/proactive-advisor/` | Agent Skills-compatible `SKILL.md` |
| `adapters/` | Host-specific instruction templates |
| `installers/` | Preview-first Windows install, update, uninstall and checks |
| `templates/` | Optional decision, project-rule and audit templates |
| `tests/` | Static validator, isolated PowerShell tests, behavioral scenarios |
| `docs/` | Installation and publishing guidance |
| `.github/` | CI, issue/PR templates and Dependabot updates |

## Validate

```sh
python3 tests/validate_repository.py
```

On Windows, additionally run `tests/Test-Installer.ps1` using Windows PowerShell 5.1 and/or PowerShell 7. GitHub Actions is configured to run static checks on Linux and PowerShell smoke tests on Windows when pushed. **CI does not execute real LLM behavioral evaluations.** Run them with `python tests/run_behavioral.py --arm core=core/AGENTS.md --out results.json` (uses your Claude account; see `tests/evaluation-rubric.md`). Latest results: `tests/validation-report.md`.

## Security and project status

- No privilege escalation, network access or external installation is required by the PowerShell scripts.
- Always inspect changes before `-Apply`; no universal guarantee of operational safety is implied.
- Report security concerns via [SECURITY.md](SECURITY.md), not a public exploit issue.
- **License:** [Apache License 2.0](LICENSE). The repository is initially private; licensing does not change its visibility.
- Contributors: [CONTRIBUTING.md](CONTRIBUTING.md). Publication: [docs/PUBLISHING.md](docs/PUBLISHING.md).

## References

- [Agent Skills specification](https://agentskills.io/specification)
- [GitHub Actions security](https://docs.github.com/en/actions/reference/security/secure-use)

## License

Copyright 2026 Proactive Advisor contributors. Licensed under the [Apache License, Version 2.0](LICENSE). See [LICENSE-STATUS.md](LICENSE-STATUS.md) for licensing and third-party provenance notes.
