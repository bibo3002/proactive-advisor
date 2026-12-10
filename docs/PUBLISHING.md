# GitHub publication checklist

## Repository creation

Suggested name: `proactive-advisor`. Choose **Private** until the private validation and disclosure review are complete. Do not initialize the GitHub repository with a README/license/gitignore; these are already in the package.

From the unpacked project directory (GitHub CLI installed and authenticated):

```powershell
git init -b main
git add .
git commit -m "chore: prepare proactive-advisor release candidate"
gh repo create proactive-advisor --private --source . --remote origin --push
```

Alternatively, create an empty private repository in GitHub's UI, then:

```powershell
git init -b main
git add .
git commit -m "chore: prepare proactive-advisor release candidate"
git remote add origin https://github.com/YOUR-ACCOUNT/proactive-advisor.git
git push -u origin main
```

Replace `YOUR-ACCOUNT` with your real GitHub login. Verify your GitHub account and intended owner before pushing. Never include personal settings, credentials or installer backups in commits.

## Settings after creation

- Confirm repository is private; examine files and licensing, then decide when to make public.
- Enable branch protection or a ruleset for `main`: pull request review, required `Validate` checks, block force-pushes and deletions where supported.
- Enable private vulnerability reporting, secret scanning and Dependabot alerts if available.
- Review GitHub Actions permissions and keep `GITHUB_TOKEN` read-only by default.
- Set description/topics (`agent-skills`, `ai-agents`, `system-prompt`, `powershell`, `codex`, `claude-code`).
- Make a release only after CI passes and Windows tests have actually run; use a prerelease tag for RC versions.
- Apache-2.0 is already provided in `LICENSE`; review provenance and third-party notices before making the repository public.

CI validates syntax/consistency and exercises the Windows installer in isolated temporary directories. It does not prove every agent loads the instructions or follows them. Run the behavioral cases with actual models before claiming such compatibility.
