#!/usr/bin/env python3
"""Cross-platform builder (Linux/macOS/Windows) for dv_bagu.html."""

import json
import pathlib
import sys

BASE_DIR = pathlib.Path(__file__).resolve().parent
DATA_DIR = BASE_DIR / "data"
TEMPLATE_PATH = BASE_DIR / "template.html"
OUT_HTML = BASE_DIR / "dv_bagu.html"

MODULE_FILES = [
    "01_sv.json",
    "02_uvm.json",
    "03_digital_verilog.json",
    "04_bus_protocol.json",
    "05_linux_eda.json",
]


def main() -> int:
    questions = []
    seen = set()
    for fname in MODULE_FILES:
        items = json.loads((DATA_DIR / fname).read_text(encoding="utf-8"))
        for q in items:
            if q["id"] in seen:
                raise ValueError(f"Duplicate id: {q['id']}")
            seen.add(q["id"])
            questions.append(q)

    payload = json.dumps(questions, ensure_ascii=False).replace("</", "<\\/")
    template = TEMPLATE_PATH.read_text(encoding="utf-8")
    OUT_HTML.write_text(template.replace("__QUESTIONS_JSON__", payload), encoding="utf-8")
    print(f"Generated {OUT_HTML} ({len(questions)} questions)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
