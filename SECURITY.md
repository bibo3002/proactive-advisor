# Security policy

## Supported versions

The current release candidate is the only maintained version until a stable release is announced.

## Reporting a vulnerability

**Do not publish exploitable vulnerability details in a public issue.** Use GitHub's **Report a vulnerability** / private security advisory feature if enabled for this repository. If it is not enabled, contact the repository maintainer privately through their published GitHub contact method. Do not send confidential files or credentials.

Potential issues include unexpected modification of existing agent instructions, insecure backup handling, command injection, unexpected outbound transfers and unsafe privilege escalation.

## Scope

The installer must not require administrator access, network downloads, or destructive modifications. Its default mode is preview-only. Please test with a disposable home directory before reporting installation problems.
