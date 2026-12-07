"""Build the API reference from the ArcheRage addon dumps in this workspace."""
import argparse
import hashlib
import re
from pathlib import Path


def signatures(source):
    blocks = {}
    block = None
    section = None
    for line in source.splitlines():
        line = line.strip()
        name = re.fullmatch(r"-- ([\w. -]+)", line)
        if name:
            block = name.group(1)
            blocks.setdefault(block, {"allowed": [], "unverified": []})
            section = None
        elif line == "Allowed functions":
            section = "allowed"
        elif line == "Available/not allowed functions":
            section = "unverified"
        elif line == "Global variables":
            section = None
        elif block and section and line and not line.startswith("--"):
            blocks[block][section].append(line)
    return {name: sections for name, sections in blocks.items() if any(sections.values())}


def events(source):
    block = source.split("UIEVENT_TYPE = {", 1)[1].split("\n}", 1)[0]
    return re.findall(r'^\s*(\w+)\s*=\s*"([^"]+)"', block, re.MULTILINE)


def imports(source):
    api_ids = re.findall(r'^\s*(\w+)\s*=\s*\{\s*id\s*=\s*(\d+),\s*apiname\s*=\s*"([^"]+)"', source, re.MULTILINE)
    object_source = source.split("OBJECT_TYPE = {", 1)[1].split("\n}", 1)[0]
    object_ids = re.findall(r"^\s*(\w+)\s*=\s*(\d+)", object_source, re.MULTILINE)
    return api_ids, object_ids


def code(lines):
    return ["\x60\x60\x60text", *lines, "\x60\x60\x60", ""]


def catalog(workspace, addon):
    sources = (
        workspace / "z_api_functions/api_functions.lua",
        workspace / "z_api_functions/ui_functions.lua",
        addon / "documents/apitypes.lua",
    )
    bodies = [source.read_text(encoding="utf-8-sig") for source in sources]
    namespaces = [signatures(bodies[0]), signatures(bodies[1])]
    declared_events = events(bodies[2])
    api_ids, object_ids = imports(bodies[2])
    if not all([*namespaces, declared_events, api_ids, object_ids]):
        raise ValueError("Expected all three complete source dumps")
    allowed = sum(len(info["allowed"]) for group in namespaces for info in group.values())
    unverified = sum(len(info["unverified"]) for group in namespaces for info in group.values())
    lines = [
        "# ArcheRage addon API catalog",
        "",
        "Generated from the local ArcheRage references by tools/build_api_catalog.py.",
        "This is the inventory of those references. The running client determines which APIs and events an addon can use.",
        "The dumps distinguish declared allowed functions from functions with restricted or unspecified access.",
        "Event declarations identify names. They do not establish payloads, delivery, or permission.",
        "",
        f"Catalog entries: {allowed} declared allowed signatures, {unverified} unverified signatures, "
        f"{len(declared_events)} event declarations, {len(api_ids)} API imports, and {len(object_ids)} object imports.",
        "",
        "Source SHA-256 hashes (normalized line endings)",
        "",
        *[f"- {source.name} {hashlib.sha256(body.encode()).hexdigest()}" for source, body in zip(sources, bodies)],
        "",
        "## API and widget signatures",
        "",
    ]
    for label, group in zip(("Game APIs", "UI widgets"), namespaces):
        lines.extend([f"### {label}", ""])
        for name, sections in group.items():
            lines.extend([f"#### {name}", ""])
            for section, title in (("allowed", "Declared allowed"), ("unverified", "Restricted or unspecified")):
                if sections[section]:
                    lines.extend([title, "", *code(sections[section])])
    lines.extend(["## Event declarations", "", *code([f"{key} = {value}" for key, value in declared_events])])
    lines.extend(["## API import IDs", "", *code([f"{number} {key} ({name})" for key, number, name in api_ids])])
    lines.extend(["## Object import IDs", "", *code([f"{number} {key}" for key, number in object_ids])])
    return "\n".join(lines), allowed, unverified, len(declared_events)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    addon = Path(__file__).resolve().parents[1]
    parser.add_argument("--workspace", type=Path, default=addon.parent)
    args = parser.parse_args()
    reference, allowed, unverified, declarations = catalog(args.workspace, addon)
    result = addon / "docs/API-CATALOG.md"
    result.parent.mkdir(exist_ok=True)
    result.write_text(reference, encoding="utf-8")
    print(f"{allowed} declared allowed calls, {unverified} unverified calls, {declarations} event declarations.")
