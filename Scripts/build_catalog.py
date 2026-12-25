#!/usr/bin/env python3
"""Generate the deterministic 4D catalog for Stemwise."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "Project" / "Sources" / "catalog.4DCatalog"

TABLES = [
    {
        "id": 1, "name": "Occasions",
        "fields": [
            ("ID", 4, {"unique": "true", "autosequence": "true", "not_null": "true"}),
            ("occasionName", 10, {"limiting_length": "120"}),
            ("venueName", 10, {"limiting_length": "120"}),
            ("occasionDate", 8, {}),
            ("clientName", 10, {"limiting_length": "120"}),
            ("statusLabel", 10, {"limiting_length": "40"}),
            ("occasionNote", 14, {}),
        ],
    },
    {
        "id": 2, "name": "FlowerRecipes",
        "fields": [
            ("ID", 4, {"unique": "true", "autosequence": "true", "not_null": "true"}),
            ("recipeName", 10, {"limiting_length": "120"}),
            ("recipeSubtitle", 10, {"limiting_length": "160"}),
            ("storyNote", 14, {}),
            ("bloomColor", 10, {"limiting_length": "16"}),
            ("leafColor", 10, {"limiting_length": "16"}),
            ("accentColor", 10, {"limiting_length": "16"}),
            ("recipeOrder", 4, {}),
        ],
    },
    {
        "id": 3, "name": "StockItems",
        "fields": [
            ("ID", 4, {"unique": "true", "autosequence": "true", "not_null": "true"}),
            ("itemName", 10, {"limiting_length": "100"}),
            ("itemCategory", 10, {"limiting_length": "40"}),
            ("unitLabel", 10, {"limiting_length": "20"}),
            ("onHandQty", 4, {}),
            ("parLevel", 4, {}),
            ("colorHex", 10, {"limiting_length": "16"}),
        ],
    },
    {
        "id": 4, "name": "StemLines",
        "fields": [
            ("ID", 4, {"unique": "true", "autosequence": "true", "not_null": "true"}),
            ("recipeID", 4, {}),
            ("stockItemID", 4, {}),
            ("stemsEach", 4, {}),
            ("roleLabel", 10, {"limiting_length": "40"}),
            ("sortOrder", 4, {}),
        ],
    },
    {
        "id": 5, "name": "EventOrders",
        "fields": [
            ("ID", 4, {"unique": "true", "autosequence": "true", "not_null": "true"}),
            ("occasionID", 4, {}),
            ("recipeID", 4, {}),
            ("arrangementQty", 4, {}),
            ("dueDate", 8, {}),
            ("orderStatus", 10, {"limiting_length": "40"}),
            ("orderNote", 14, {}),
        ],
    },
    {
        "id": 6, "name": "PrepSteps",
        "fields": [
            ("ID", 4, {"unique": "true", "autosequence": "true", "not_null": "true"}),
            ("occasionID", 4, {}),
            ("stepLabel", 10, {"limiting_length": "160"}),
            ("isDone", 1, {}),
            ("sortOrder", 4, {}),
        ],
    },
    {
        "id": 7, "name": "AppMeta",
        "fields": [
            ("ID", 4, {"unique": "true", "autosequence": "true", "not_null": "true"}),
            ("metaKey", 10, {"limiting_length": "60"}),
            ("metaText", 14, {}),
        ],
    },
]

RELATIONS = [
    # (id, nto1, 1ton, source table id, source field, destination table id, destination field)
    (1, "recipe", "stemLines", 4, "recipeID", 2, "ID"),
    (2, "stockItem", "stemLines", 4, "stockItemID", 3, "ID"),
    (3, "occasion", "orders", 5, "occasionID", 1, "ID"),
    (4, "recipe", "orders", 5, "recipeID", 2, "ID"),
    (5, "occasion", "prepSteps", 6, "occasionID", 1, "ID"),
]

INDEXES = [
    # (table id, field, unique)
    (1, "ID", True),
    (2, "ID", True),
    (3, "ID", True),
    (4, "ID", True),
    (5, "ID", True),
    (6, "ID", True),
    (7, "ID", True),
    (4, "recipeID", False),
    (4, "stockItemID", False),
    (5, "occasionID", False),
    (5, "recipeID", False),
    (6, "occasionID", False),
    (1, "occasionName", False),
    (3, "itemName", True),
    (7, "metaKey", True),
]


def uid(prefix: str, index: int) -> str:
    return f"{prefix}{index:031X}"[:32]


def table_uuid(tid: int) -> str:
    return f"A{tid:03d}" + "0" * 28


def field_uuid(tid: int, fid: int) -> str:
    return f"F{tid:03d}{fid:04d}" + "0" * 24


def dbg(name: str) -> str:
    return name.replace("&", "&amp;").replace('"', "&quot;")


def render() -> str:
    lines = [
        '<?xml version="1.0" encoding="UTF-8"?>',
        '<!DOCTYPE base SYSTEM "http://www.4d.com/dtd/2007/base.dtd" >',
        '<base name="Stemwise" uuid="B0000000000000000000000000000001" collation_locale="en-gb">',
        '  <schema name="DEFAULT_SCHEMA"/>',
        '',
    ]
    for table in TABLES:
        tid = table["id"]
        lines.append(f'  <table name="{table["name"]}" uuid="{table_uuid(tid)}" id="{tid}">')
        fid_by_name = {}
        for fid, (name, ftype, extra) in enumerate(table["fields"], start=1):
            fid_by_name[name] = fid
            attr = [f'name="{name}"', f'uuid="{field_uuid(tid, fid)}"', f'type="{ftype}"']
            attr += [f'{k}="{v}"' for k, v in extra.items()]
            attr.append(f'id="{fid}"')
            lines.append(f'    <field {" ".join(attr)}/>')
        pk_uuid = field_uuid(tid, 1)
        lines.append(f'    <primary_key field_name="ID" field_uuid="{pk_uuid}"/>')
        lines.append('  </table>')
    lines.append('')
    for rid, nto1, onetom, stid, sfield, dtid, dfield in RELATIONS:
        stname = next(t["name"] for t in TABLES if t["id"] == stid)
        dtname = next(t["name"] for t in TABLES if t["id"] == dtid)
        sfid = next(i for i, (n, _, _) in enumerate(next(t for t in TABLES if t["id"] == stid)["fields"], start=1) if n == sfield)
        dfid = next(i for i, (n, _, _) in enumerate(next(t for t in TABLES if t["id"] == dtid)["fields"], start=1) if n == dfield)
        lines += [
            f'  <relation name_Nto1="{nto1}" name_1toN="{onetom}" uuid="{uid("D", rid)}"',
            '    auto_load_Nto1="false" auto_load_1toN="false" integrity="reject" state="1">',
            '    <related_field kind="source">',
            f'      <field_ref uuid="{field_uuid(stid, sfid)}" name="{sfield}">',
            f'        <table_ref uuid="{table_uuid(stid)}" name="{stname}"/>',
            '      </field_ref>',
            '    </related_field>',
            '    <related_field kind="destination">',
            f'      <field_ref uuid="{field_uuid(dtid, dfid)}" name="{dfield}">',
            f'        <table_ref uuid="{table_uuid(dtid)}" name="{dtname}"/>',
            '      </field_ref>',
            '    </related_field>',
            '  </relation>',
        ]
    lines.append('')
    for n, (tid, field, unique) in enumerate(INDEXES, start=1):
        tname = next(t["name"] for t in TABLES if t["id"] == tid)
        fid = next(i for i, (name, _, _) in enumerate(next(t for t in TABLES if t["id"] == tid)["fields"], start=1) if name == field)
        # Index UUID is deterministic from table/field, independent of the declaration order.
        iuid = f"C{tid:03d}{fid:04d}" + "0" * 24
        lines += [
            f'  <index kind="regular" unique_keys="{str(unique).lower()}" uuid="{iuid}" type="1">',
            f'    <field_ref uuid="{field_uuid(tid, fid)}" name="{field}">',
            f'      <table_ref uuid="{table_uuid(tid)}" name="{tname}"/>',
            '    </field_ref>',
            '  </index>',
        ]
    lines += [
        '',
        '  <base_extra>',
        '    <journal_file journal_file_enabled="true"/>',
        '  </base_extra>',
        '</base>',
        '',
    ]
    return "\n".join(lines)


if __name__ == "__main__":
    OUT.write_text(render(), encoding="utf-8")
    print(OUT)
