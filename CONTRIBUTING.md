# Contributing

This repository is licensed under Apache-2.0. Contributions are welcome through issues and pull requests when repository access permits. By contributing, you agree that your contribution is submitted under the project license and that you have the necessary rights to contribute it.

1. Check existing issues and describe the problem and alternatives.
2. Preserve the user's approved behavioral design. Keep the always-on core compact and treat `core/AGENTS.md` as canonical.
3. Avoid duplicating contradictory instructions across adapters. Document intentional deviations.
4. Run `python3 tests/validate_repository.py`; for installer edits, run `tests/Test-Installer.ps1` on Windows PowerShell 5.1 and 7 if available.
5. Submit a focused pull request with test evidence and no confidential data.

No AI-generated result should be described as verified unless it was actually tested. Keep security-relevant changes reviewable and explain their risk.
