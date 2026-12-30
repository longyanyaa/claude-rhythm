#!/usr/bin/env python3
"""Validate claude-rhythm plugin manifest, assets, rules, and privacy hygiene."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

ALLOWED_TOP_KEYS = {
    "name",
    "displayName",
    "description",
    "logo",
    "suggestedPrompts",
    "version",
    "author",
    "homepage",
    "repository",
    "disabled",
}

FORBIDDEN_PATTERNS = [
    (re.compile(r"/Users/[A-Za-z0-9._-]+/"), "Hardcoded macOS home path"),
    (re.compile(r"C:\\\\Users\\\\[A-Za-z0-9._-]+\\\\", re.IGNORECASE), "Hardcoded Windows home path"),
    (re.compile(r"sk-ant-[A-Za-z0-9_-]{16,}"), "Anthropic API key pattern"),
    (re.compile(r"ghp_[A-Za-z0-9]{20,}"), "GitHub token pattern"),
]


def main() -> int:
    manifest_path = ROOT / "plugin.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    unknown = set(manifest.keys()) - ALLOWED_TOP_KEYS
    if unknown:
        print("ERROR: Unknown top-level keys in plugin.json:", sorted(unknown))
        return 1
    if manifest.get("name") != "claude-rhythm":
        print("ERROR: plugin.json name must be 'claude-rhythm'")
        return 1

    logo_rel = manifest.get("logo")
    if not logo_rel or not (ROOT / logo_rel).is_file():
        print("ERROR: logo file missing:", logo_rel)
        return 1

    rules_path = ROOT / "rules" / "AGENTS.md"
    if not rules_path.is_file() or not rules_path.read_text(encoding="utf-8").strip():
        print("ERROR: rules/AGENTS.md is missing or empty")
        return 1

    scanned = 0
    leaks = []
    for path in sorted(ROOT.rglob("*")):
        if not path.is_file():
            continue
        rel = path.relative_to(ROOT)
        if ".git" in rel.parts or rel.as_posix() == "scripts/validate.py":
            continue
        scanned += 1
        text = path.read_text(encoding="utf-8", errors="ignore")
        for regex, label in FORBIDDEN_PATTERNS:
            for match in regex.finditer(text):
                leaks.append("{}: {} ({})".format(rel.as_posix(), label, match.group(0)[:40]))

    if leaks:
        print("PRIVACY CHECK FAILED:")
        for item in leaks:
            print("  -", item)
        return 1

    print("VALIDATION PASSED (manifest, logo, rules OK; {} files scanned, 0 leaks).".format(scanned))
    return 0


if __name__ == "__main__":
    sys.exit(main())
