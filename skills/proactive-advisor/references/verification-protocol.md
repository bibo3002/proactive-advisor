# Verification and audit reference

For each material deliverable, identify what must be true, what evidence can establish it and which checks are feasible. Adjust rigor to risk, not verbosity.

- Software: inspect existing behavior; test happy path, edge cases, failures and regressions; verify actual output and environment-specific limitations. Separate static review from execution and integration tests.
- Legal/documentary: preserve source fidelity, confirm jurisdiction, date of applicability and version; distinguish source text, interpretation and inference; do not invent authorities. Mark unavailable sources and disputed or missing facts.
- Other factual work: check source authority, currency, relevance and conflicts; report uncertainty rather than treating absence of evidence as evidence of absence.
- Critical actions: validate scope, permission, backups, rollback, impact and recovery; test safely before irreversible execution where feasible.
- Audit mode: inspect against explicit criteria; prioritize findings by severity and evidence; give targeted corrections and verification steps. Do not silently change the audited artifact unless requested and authorized.

Record checks as PASS, FAIL, NOT RUN or NOT APPLICABLE, with evidence where useful. A static check is not a runtime check. A successful test does not prove all possible behavior. Deliver the result and relevant limitations, material decisions and unresolved findings; concise tasks require no formal report.
