#!/usr/bin/env python3
"""Fail closed if publishable attendance source contains likely member PII."""
from pathlib import Path
import json
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
TEXT_FILES = [
    ROOT / "app.js",
    ROOT / "index.html",
    ROOT / "README.md",
    ROOT / "USER_GUIDE.md",
    ROOT / "MOBILE_USER_GUIDE.md",
    ROOT / "ideas.md",
    ROOT / "manifest.webmanifest",
]
PHONE = re.compile(r"(?<!\d)(?:\+?84|0)(?:[ .()-]?\d){9,10}(?!\d)")
NATIONAL_ID = re.compile(r"(?<!\\d)(?:\\d[ .-]?){8}\\d(?![\\d-])|(?<!\\d)(?:\\d[ .-]?){11}\\d(?![\\d-])")
ROSTER = re.compile(r"const\s+defaultPeople\s*=\s*(\[.*?\]);", re.S)

app_path = ROOT / "app.js"
app = app_path.read_text(encoding="utf-8")
match = ROSTER.search(app)
if not match:
    sys.exit("PRIVACY CHECK FAILED: cannot locate defaultPeople roster.")
try:
    people = json.loads(match.group(1))
except json.JSONDecodeError as exc:
    sys.exit(f"PRIVACY CHECK FAILED: roster JSON is invalid: {exc}")

if not people:
    sys.exit("PRIVACY CHECK FAILED: default roster is empty.")
for person in people:
    name = person.get("name", "")
    if not re.fullmatch(r"TV-\d{3}", name):
        sys.exit(
            "PRIVACY CHECK FAILED: roster contains a non-anonymized name. "
            "Replace member names with TV-### before pushing."
        )

findings = []
for path in TEXT_FILES:
    if not path.is_file():
        continue
    content = path.read_text(encoding="utf-8")
    for label, pattern in (("Vietnamese phone candidate", PHONE),
                           ("national ID candidate", NATIONAL_ID)):
        for match in pattern.finditer(content):
            line = content.count("\n", 0, match.start()) + 1
            # Never echo the suspected value into CI logs.
            findings.append(f"{path.relative_to(ROOT)}:{line}: {label} detected")

if findings:
    print("PRIVACY CHECK FAILED. Potential member contact/identity data found:")
    print("\n".join(findings))
    print("Remove or mask these values locally, then run the check again.")
    sys.exit(1)

print(f"PRIVACY CHECK PASSED: {len(people)} roster entries use TV-### aliases; no likely phone/ID values found in checked source files.")
