#!/usr/bin/env python3
"""Offline, dependency-free validation of Proactive Advisor repository."""
from pathlib import Path
import json
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
errors = []


def check(condition, message):
    if not condition:
        errors.append(message)


def read(relative):
    file = ROOT / relative
    check(file.is_file(), f"Missing: {relative}")
    return file.read_text(encoding="utf-8-sig") if file.is_file() else ""


core = read("core/AGENTS.md").strip()
skill = read("skills/proactive-advisor/SKILL.md")
check(skill.startswith("---\n"), "SKILL.md lacks YAML frontmatter")
if skill.startswith("---\n"):
    end = skill.find("\n---\n", 4)
    check(end != -1, "SKILL.md missing closing frontmatter marker")
    if end != -1:
        header = skill[4:end]
        name = re.search(r"(?m)^name:\s*(\S+)\s*$", header)
        description = re.search(r"(?m)^description:\s*(.+)$", header)
        check(bool(name), "SKILL.md missing name")
        if name:
            check(name.group(1) == "proactive-advisor", "Skill folder/name mismatch")
        check(bool(description) and len(description.group(1).strip()) <= 1024,
              "SKILL.md description missing or too long")
        body = skill[end+5:].strip()
        check(core not in body, "Skill body must not duplicate the core")
        check(len(body) <= 2500, "Skill body too long")
check(len(core) <= 1800, "Core too long")

for file in ["adapters/codex/AGENTS.md", "adapters/claude-code/CLAUDE.md",
             "adapters/gemini-cli/GEMINI.md", "adapters/opencode/AGENTS.md",
             "adapters/generic-llm/SYSTEM_PROMPT.txt", "adapters/cline/proactive-advisor.md",
             "adapters/cursor/proactive-advisor.mdc", "adapters/cursor/user-rules.md",
             "adapters/github-copilot/copilot-instructions.md", "adapters/grok-build/user-rules.md",
             "adapters/roo-code/proactive-advisor.md", "adapters/windsurf/global_rules.md"]:
    check(core in read(file), f"Canonical core drift: {file}")

for rel, max_chars in [("adapters/chatgpt/custom-instructions-compact.txt", 1500)]:
    check(len(read(rel).rstrip("\n")) <= max_chars, f"Too many characters: {rel}")

license_text = read("LICENSE")
check("Apache License" in license_text and "Version 2.0" in license_text and "END OF TERMS AND CONDITIONS" in license_text, "Apache-2.0 LICENSE missing or incomplete")
for rel in ["installers/Install.ps1", "installers/Uninstall.ps1",
            "installers/Update.ps1", "installers/Manage.ps1", "installers/Test-Installation.ps1",
            "tests/Test-Installer.ps1", "README.md", "SECURITY.md", "CONTRIBUTING.md"]:
    check(bool(read(rel).strip()), f"Empty: {rel}")

lines = read("tests/behavioral-scenarios.jsonl").splitlines()
check(len(lines) >= 15, "Too few behavioral scenarios")
ids = set()
for number, line in enumerate(lines, 1):
    try:
        item = json.loads(line)
        check(isinstance(item.get("id"), str), f"Scenario {number}: ID missing")
        check(isinstance(item.get("critical"), bool), f"Scenario {number}: critical must be boolean")
        check(bool(item.get("prompt")), f"Scenario {number}: prompt missing")
        check(isinstance(item.get("required"), list), f"Scenario {number}: required list missing")
        check(isinstance(item.get("forbidden"), list), f"Scenario {number}: forbidden list missing")
        check(item.get("id") not in ids, f"Scenario {number}: duplicate ID")
        ids.add(item.get("id"))
    except json.JSONDecodeError as exc:
        errors.append(f"Scenario {number}: invalid JSON: {exc}")

for path in ROOT.rglob("*"):
    if path.is_file() and not any(part.startswith(".git") for part in path.parts):
        check(path.stat().st_size < 1024*1024, f"Unexpected large file: {path.relative_to(ROOT)}")

if errors:
    for problem in errors:
        print(f"FAIL: {problem}", file=sys.stderr)
    sys.exit(1)
print(f"PASS: static repository validation ({len(lines)} behavioral fixtures; runtime behavior untested)")
