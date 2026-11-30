#!/usr/bin/env python3
"""Check SUSE Best Practices AsciiDoc sources for common errors.

Usage:
    check-adoc.py [FILE.adoc ...]

Without arguments, the script checks every adoc/*.adoc file under the current
directory. Run it from the repository root. It reports findings as:

    path:line: rule: fix

Exit code 0 means no findings, 1 means at least one finding, and 2 means a
usage error.
"""

from __future__ import annotations

import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

MAX_CODE_LINE = 80
MAX_HEADING_DEPTH = 3
TITLE_RANGE = (29, 55)
DESCRIPTION_RANGE = (120, 155)
SOCIAL_MAX = 55
ABSTRACT_RANGE = (40, 80)


def finding(path: Path, line: int, rule: str, fix: str) -> tuple:
    return path, line, rule, fix


def check_docinfo(docinfo: Path, anchor: str | None) -> list[tuple]:
    findings: list[tuple] = []
    raw = docinfo.read_text(encoding="utf-8")

    try:
        ET.fromstring("<root>" + raw + "</root>")
    except ET.ParseError as exc:
        findings.append(finding(docinfo, 0, f"docinfo is not well-formed: {exc}",
                                "Fix the XML fragment."))
        return findings

    for name, limits in (
        ("title", TITLE_RANGE),
        ("description", DESCRIPTION_RANGE),
        ("social-descr", (0, SOCIAL_MAX)),
    ):
        match = re.search(rf'<meta name="{name}">(.*?)</meta>', raw, re.S)
        if not match:
            findings.append(finding(docinfo, 0, f"missing meta {name}",
                                    "Add the metadata entry."))
            continue
        value = " ".join(match.group(1).split())
        low, high = limits
        if not low <= len(value) <= high:
            findings.append(finding(
                docinfo, 0, f"meta {name} has {len(value)} characters",
                f"Use {low} to {high} characters."))

    abstract = re.search(r"<abstract>.*?<para>\s*(.*?)\s*</para>", raw, re.S)
    if abstract:
        words = len(" ".join(abstract.group(1).split()).split())
        low, high = ABSTRACT_RANGE
        if not low <= words <= high:
            findings.append(finding(
                docinfo, 0, f"abstract has {words} words",
                f"Use {low} to {high} words."))
    else:
        findings.append(finding(docinfo, 0, "missing abstract",
                                "Add the abstract and the disclaimer."))

    if "Disclaimer" not in raw:
        findings.append(finding(
            docinfo, 0, "missing disclaimer",
            "Add the Best Practices disclaimer to the abstract."))

    revision = re.search(r'<revhistory xml:id="([^"]+)"', raw)
    if anchor:
        expected = "rh-" + anchor
        if not revision:
            findings.append(finding(docinfo, 0, "missing revhistory id",
                                    f"Use xml:id=\"{expected}\"."))
        elif revision.group(1) != expected:
            findings.append(finding(
                docinfo, 0,
                f"revhistory id is {revision.group(1)}, expected {expected}",
                "Match the article anchor."))

    return findings


def check_adoc(path: Path) -> list[tuple]:
    findings: list[tuple] = []
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()

    in_block = False
    for number, line in enumerate(lines, 1):
        if line.strip() == "----":
            in_block = not in_block
            continue
        if in_block:
            if len(line) > MAX_CODE_LINE:
                findings.append(finding(
                    path, number,
                    f"code line has {len(line)} characters",
                    f"Wrap it to {MAX_CODE_LINE} characters or fewer."))
            continue
        heading = re.match(r"^(={2,6}) ", line)
        if heading and len(heading.group(1)) - 1 > MAX_HEADING_DEPTH:
            findings.append(finding(
                path, number, "heading deeper than level 3",
                "Restructure the section instead of adding a deeper heading."))
        if line.strip().startswith("|") and re.search(r"\|\s*\|", line):
            findings.append(finding(
                path, number, "empty table cell",
                "Fill the cell, or write N/A."))

    if ":doctype:" in text:
        findings.append(finding(
            path, 0, "doctype set in the source",
            "Set ADOC_TYPE in the DC file instead."))

    identifiers = re.findall(r"\[#([^\]]+)\]", text)
    for identifier in identifiers:
        if not re.fullmatch(r"[a-z0-9-]+", identifier):
            findings.append(finding(
                path, 0, f"invalid identifier: {identifier}",
                "Use lowercase letters, digits, and hyphens only."))

    for reference in re.findall(r"<<([^>]+)>>", text):
        if reference not in identifiers:
            findings.append(finding(
                path, 0, f"unresolved cross-reference: {reference}",
                "Add the target identifier, or fix the reference."))

    anchor_match = re.search(r"\[#(art-[a-z0-9-]+)\]", text)
    anchor = anchor_match.group(1) if anchor_match else None
    docinfo = path.with_name(path.stem + "-docinfo.xml")
    if docinfo.exists():
        findings.extend(check_docinfo(docinfo, anchor))
    else:
        findings.append(finding(
            docinfo, 0, "missing docinfo file",
            f"Create {docinfo.name} and declare :docinfo: in the root document."))

    return findings


def main(argv: list[str]) -> int:
    if argv:
        paths = [Path(arg) for arg in argv]
    else:
        paths = sorted(Path.cwd().glob("adoc/*.adoc"))

    if not paths:
        print("No AsciiDoc files found. Run the script from the repository root.",
              file=sys.stderr)
        return 2

    findings: list[tuple] = []
    for path in paths:
        if not path.is_file():
            print(f"Not a file: {path}", file=sys.stderr)
            return 2
        findings.extend(check_adoc(path))

    for path, line, rule, fix in findings:
        print(f"{path}:{line}: {rule}: {fix}")

    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
