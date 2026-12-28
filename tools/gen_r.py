#!/usr/bin/env python3
"""Generates R.java from apk/res/values/public.xml."""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PUBLIC = ROOT / "apk" / "res" / "values" / "public.xml"
OUT = ROOT / "build" / "gen" / "com" / "focus" / "launcher" / "R.java"

ITEM = re.compile(r'<public type="([^"]+)" name="([^"]+)" id="(0x[0-9a-fA-F]+)"')
NAME = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*$")


def main():
    by_type = {}
    for type_name, name, value in ITEM.findall(PUBLIC.read_text(encoding="utf-8")):
        field = name.replace(".", "_").replace("-", "_")
        if not NAME.match(field):
            continue
        resource_id = int(value, 16)
        if resource_id >= 0x80000000:
            resource_id -= 0x100000000
        by_type.setdefault(type_name, []).append((field, resource_id))

    lines = ["package com.focus.launcher;", "", "public final class R {"]
    for type_name, entries in sorted(by_type.items()):
        lines.append(f"    public static final class {type_name} {{")
        for field, resource_id in entries:
            lines.append(f"        public static final int {field} = {resource_id};")
        lines.append("    }")
    lines.append("}")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
