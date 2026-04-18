#!/usr/bin/env python3
"""SYN-002: src/scheduler.py -> data/metadata.json (pipeline/low)"""
import ast
import json
import sys

src = sys.argv[1] if len(sys.argv) > 1 else "src/scheduler.py"
dst = sys.argv[2] if len(sys.argv) > 2 else "data/metadata.json"

with open(src, encoding="utf-8") as f:
    tree = ast.parse(f.read())

functions = []
for node in ast.walk(tree):
    if isinstance(node, ast.FunctionDef):
        args = [a.arg for a in node.args.args]
        ret = ast.unparse(node.returns) if node.returns else None
        functions.append({"name": node.name, "args": args, "return_annotation": ret})

with open(dst, "w", encoding="utf-8") as f:
    json.dump(functions, f, ensure_ascii=False, indent=2)

print(f"[SYN-002] extracted {len(functions)} functions -> {dst}")
