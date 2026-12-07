"""Build Companion's trade reference from the local Folio105 addon."""
import argparse
from collections import Counter
import hashlib
import json
import re
from pathlib import Path


NAME = r'\[("[^"\\]+")\]\s*=\s*'
PRICE_ROW = re.compile(rf"{NAME}\{{\s*(\d+)\s*/\s*(\d+)\s*\}}\s*,?")
RESOURCE_ROW = re.compile(rf"{NAME}\{{\s*(\d+)\s*\}}\s*,?")
ARRAY = r"\{\s*(\d+(?:\s*,\s*\d+)*)\s*\}"
RECIPE_ROW = re.compile(rf"{NAME}\{{\s*{ARRAY}\s*,\s*{ARRAY}\s*\}}\s*,?")
FERTILIZER_ROW = re.compile(rf"^Fertilizer_Specialty\s*=\s*\{{\s*{ARRAY}\s*,\s*{ARRAY}\s*\}}\s*$", re.M)
ZONE = re.compile(
    r'\{\s*text\s*=\s*"([^"]+)",\s*handler\s*=\s*function\(\)\s*'
    r'selectedFromZone\s*=\s*(\d+)\s*fromZoneGroup\s*=\s*\2\s*ShowComboBoxes\("(?:Nuia|Haranya|Auroria)"\)'
)
DESTINATION = re.compile(r"\btoZoneGroup\s*==\s*(\d+)\s+and\s+([A-Z_]+)\s+and\s+\2\[packName\]")


def table_rows(source, name, rule):
    match = re.search(rf"^{re.escape(name)}\s*=\s*\{{\s*\n(.*?)^\}}", source, re.M | re.S)
    if not match:
        raise ValueError(f"Missing table {name}")
    rows = {}
    for line in match.group(1).splitlines():
        line = line.split("--", 1)[0].strip()
        if not line:
            continue
        row = rule.fullmatch(line)
        if not row:
            raise ValueError(f"Unsupported row in {name}: {line}")
        key = json.loads(row[1])
        if key in rows:
            raise ValueError(f"Duplicate {key} in {name}")
        rows[key] = row.groups()[1:]
    if not rows:
        raise ValueError(f"Empty table {name}")
    return rows


def materials(entry, resources):
    counts, ids = (list(map(int, text.split(","))) for text in entry)
    if len(counts) != len(ids) or any(count <= 0 for count in counts):
        raise ValueError(f"Invalid Folio material counts {entry}")
    totals = Counter()
    for count, identifier in zip(counts, ids):
        totals[resources[identifier]] += count
    return sorted(totals.items())


def make_catalog(folio):
    paths = [folio / "Folio105.lua", folio / "Prices.lua", folio / "Packsresources.lua"]
    bodies = [path.read_text(encoding="utf-8-sig") for path in paths]
    runtime, prices, recipes = bodies
    origins = {int(id): name for name, id in ZONE.findall(runtime)}
    destinations = [(int(id), name) for id, name in DESTINATION.findall(runtime)]
    if len(origins) < 30 or len(destinations) != 7 or len({id for id, _ in destinations}) != 7:
        raise ValueError("Unexpected Folio zone or destination mapping")
    zones = {**origins, 33: "Heedmar"}
    resource_rows = table_rows(recipes, "Resources", RESOURCE_ROW)
    resources = {int(row[0]): name for name, row in resource_rows.items()}
    if len(resources) != len(resource_rows):
        raise ValueError("Duplicate Folio material IDs")
    requirements = {}
    for group in ("Nuia_Specialty", "Haranya_Specialty", "Auroria_Specialty"):
        for name, row in table_rows(recipes, group, RECIPE_ROW).items():
            if name in requirements:
                raise ValueError(f"Duplicate material list for {name}")
            requirements[name] = materials(row, resources)
    fertilizer = FERTILIZER_ROW.search(recipes)
    if not fertilizer:
        raise ValueError("Missing Folio fertilizer recipe")
    fertilizer_materials = materials(fertilizer.groups(), resources)

    # Folio's source selectors spell out some areas while pack names use the
    # first word. Match the full label first, then only unique first words.
    first_words = Counter(name.split()[0] for name in origins.values())
    prefixes = {name: id for id, name in origins.items()}
    prefixes.update({
        name.split()[0]: id for id, name in origins.items() if first_words[name.split()[0]] == 1
    })
    longest_first = sorted(prefixes, key=lambda prefix: (-len(prefix), prefix))

    payouts = []
    packs = {}
    for destination, table in destinations:
        if destination not in zones:
            raise ValueError(f"Unknown Folio destination ID {destination}")
        converted = {}
        for name, pair in table_rows(prices, table, PRICE_ROW).items():
            paid, demand = map(int, pair)
            if not paid:
                continue
            if not demand:
                raise ValueError(f"Invalid Folio payout for {name}")
            converted[name] = paid * 100 // demand
            if name not in packs:
                origin = next((prefixes[prefix] for prefix in longest_first if name.startswith(prefix + " ")), None)
                recipe = fertilizer_materials if name.endswith(" Fertilizer Specialty") else requirements.get(name)
                packs[name] = (origin, recipe)
        payouts.append((destination, converted))

    quote = lambda name: json.dumps(name, ensure_ascii=False)
    lines = [
        "-- Generated from Folio105 by tools/build_trade_catalog.py.",
        "-- Payouts are reference copper at 100% demand.",
        *[f"-- {path.name} SHA-256 {hashlib.sha256(body.encode()).hexdigest()}" for path, body in zip(paths, bodies)],
        "RAC.TradeCatalog = {",
        "    zones = {"
    ]
    lines.extend(f"        [{id}] = {quote(name)}," for id, name in sorted(zones.items()))
    lines.extend(["    },", "    packs = {"])
    for name, (origin, recipe) in sorted(packs.items()):
        fields = []
        if origin is not None:
            fields.append(f"origin = {origin}")
        if recipe:
            items = ", ".join(f"{{ name = {quote(material)}, count = {count} }}" for material, count in recipe)
            fields.append(f"materials = {{ {items} }}")
        if fields:
            lines.append(f"        [{quote(name)}] = {{ " + ", ".join(fields) + " },")
    lines.extend(["    },", "    destinations = {"])
    for destination, rows in payouts:
        lines.append(f"        {{ id = {destination}, payouts = {{")
        lines.extend(f"            [{quote(name)}] = {value}," for name, value in sorted(rows.items()))
        lines.append("        } },")
    lines.extend(["    }", "}", ""])
    return "\n".join(lines), len(packs), sum(len(rows) for _, rows in payouts), sum(bool(recipe) for _, recipe in packs.values())


if __name__ == "__main__":
    addon = Path(__file__).resolve().parents[1]
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--workspace", type=Path, default=addon.parent)
    args = parser.parse_args()
    catalog, packs, payouts, recipes = make_catalog(args.workspace / "Folio105")
    (addon / "modules/trade_catalog.lua").write_text(catalog, encoding="utf-8")
    print(f"Folio transfer: {payouts} payout references, {packs} packs, {recipes} material lists.")

