#!/usr/bin/env python3
"""SYN-001: data/tasks_sample.csv -> data/tasks.json (pipeline/low)"""
import csv
import json
import sys

src = sys.argv[1] if len(sys.argv) > 1 else "data/tasks_sample.csv"
dst = sys.argv[2] if len(sys.argv) > 2 else "data/tasks.json"

with open(src, newline="", encoding="utf-8") as f:
    reader = csv.DictReader(f)
    rows = []
    for row in reader:
        row["priority"] = int(row["priority"])
        rows.append(row)

with open(dst, "w", encoding="utf-8") as f:
    json.dump(rows, f, ensure_ascii=False, indent=2)

print(f"[SYN-001] converted {len(rows)} rows -> {dst}")
