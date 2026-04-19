#!/usr/bin/env bash
# P1完了判定スクリプト（2A-2 E2E検証時に使用）
# Usage: bash scripts/verify_p1.sh <TASK_ID>

set -euo pipefail
TASK=$1

ok() { echo "[PASS] $1"; }
fail() { echo "[FAIL] $1"; exit 1; }

case $TASK in
  SYN-001)
    [ -f data/tasks.json ] || fail "data/tasks.json not found"
    COUNT=$(python3 -c "import json; d=json.load(open('data/tasks.json')); print(len(d))")
    [ "$COUNT" -ge 1 ] || fail "tasks.json is empty"
    TYPE=$(python3 -c "import json; d=json.load(open('data/tasks.json')); print(type(d[0]['priority']).__name__)")
    [ "$TYPE" = "int" ] || fail "priority is not int: $TYPE"
    ok "SYN-001 all checks passed"
    ;;
  SYN-002)
    [ -f data/metadata.json ] || fail "data/metadata.json not found"
    COUNT=$(python3 -c "import json; d=json.load(open('data/metadata.json')); print(len(d))")
    [ "$COUNT" -eq 3 ] || fail "expected 3 functions, got $COUNT"
    python3 -c "import json; d=json.load(open('data/metadata.json')); assert 'name' in d[0] and 'args' in d[0]" || fail "metadata schema invalid"
    ok "SYN-002 all checks passed"
    ;;
  SYN-003)
    [ -f docs/CHANGELOG.md ] || fail "docs/CHANGELOG.md not found"
    grep -q "^# Changelog" docs/CHANGELOG.md || fail "missing '# Changelog' header"
    grep -q "^## \[0\.1\.0\]" docs/CHANGELOG.md || fail "missing '## [0.1.0]' version header"
    grep -q "^### Added" docs/CHANGELOG.md || fail "missing '### Added' section"
    ok "SYN-003 all checks passed"
    ;;
  SYN-004)
    [ -f docs/data-dictionary.md ] || fail "docs/data-dictionary.md not found"
    grep -q "^| カラム名" docs/data-dictionary.md || fail "missing table header"
    COUNT=$(grep -c "^|" docs/data-dictionary.md)
    [ "$COUNT" -ge 7 ] || fail "expected 7+ table rows, got $COUNT"
    for col in id name priority status task_type; do
      grep -q "$col" docs/data-dictionary.md || fail "missing column: $col"
    done
    ok "SYN-004 all checks passed"
    ;;
  SYN-005)
    [ -f docs/user-guide.md ] || fail "docs/user-guide.md not found"
    grep -q "^## はじめに" docs/user-guide.md || fail "missing '## はじめに'"
    grep -q "^## 基本的な使い方" docs/user-guide.md || fail "missing '## 基本的な使い方'"
    grep -q "^## API リファレンス" docs/user-guide.md || fail "missing '## API リファレンス'"
    grep -q '```python' docs/user-guide.md || fail "missing python code example"
    ok "SYN-005 P1 format checks passed (content review via approval gate)"
    ;;
  SYN-006)
    [ -f data/constraints.json ] || fail "data/constraints.json not found"
    COUNT=$(python3 -c "import json; print(len(json.load(open('data/constraints.json'))))")
    [ "$COUNT" -ge 1 ] || fail "constraints.json is empty"
    python3 -c "import json; d=json.load(open('data/constraints.json')); assert 'id' in d[0] and 'text' in d[0]" || fail "schema invalid"
    python3 -c "import json; d=json.load(open('data/constraints.json')); assert d[0]['id'].startswith('C')" || fail "ID does not start with C"
    ok "SYN-006 all checks passed"
    ;;
  SYN-007)
    [ -f docs/design-notes.md ] || fail "docs/design-notes.md not found"
    grep -q "scheduler.py" docs/design-notes.md || fail "no reference to scheduler.py"
    grep -q "^## " docs/design-notes.md || fail "no section headers found"
    COUNT=$(grep -c "^## " docs/design-notes.md)
    [ "$COUNT" -ge 2 ] || fail "expected 2+ sections, got $COUNT"
    grep -qi "改善" docs/design-notes.md || fail "no improvement suggestions found"
    LINES=$(wc -l < docs/design-notes.md)
    [ "$LINES" -ge 10 ] || fail "too short: $LINES lines"
    ok "SYN-007 P1 format checks passed (content review via approval gate)"
    ;;
  SYN-008)
    [ -f docs/business-spec.md ] || fail "docs/business-spec.md not found"
    for sec in "^## 目的" "^## 機能一覧" "^## 制約条件" "^## 例外ケース"; do
      grep -q "$sec" docs/business-spec.md || fail "missing section: $sec"
    done
    grep -q "^|" docs/business-spec.md || fail "missing table in 機能一覧"
    ok "SYN-008 P1 format checks passed (content review via approval gate)"
    ;;
  SYN-009)
    grep -q "def validate_task" src/scheduler.py || fail "validate_task not found"
    COUNT=$(grep -c "^def " src/scheduler.py)
    [ "$COUNT" -eq 4 ] || fail "expected 4 functions, got $COUNT"
    python3 -c "import ast; ast.parse(open('src/scheduler.py').read())" || fail "syntax error in scheduler.py"
    ok "SYN-009 P1 static checks passed (pytest required for full validation)"
    ;;
  SYN-010)
    python3 -c "import ast; ast.parse(open('src/scheduler.py').read())" || fail "syntax error"
    COUNT=$(grep -c '"""' src/scheduler.py)
    [ "$COUNT" -ge 6 ] || fail "expected 6+ docstring delimiters, got $COUNT"
    grep -q "Args:" src/scheduler.py || fail "missing Args: section"
    grep -q "Returns:" src/scheduler.py || fail "missing Returns: section"
    ok "SYN-010 P1 checks passed (run pytest separately to confirm no regression)"
    ;;
  SYN-011)
    grep -q "def get_all_by_priority" src/scheduler.py || fail "get_all_by_priority not found"
    python3 -c "import ast; ast.parse(open('src/scheduler.py').read())" || fail "syntax error in scheduler.py"
    COUNT=$(grep -c "^def " src/scheduler.py)
    [ "$COUNT" -eq 5 ] || fail "expected 5 functions, got $COUNT"
    grep -q "test_get_all_by_priority_sorted" tests/test_scheduler.py || fail "test_get_all_by_priority_sorted not found"
    grep -q "test_get_all_by_priority_empty" tests/test_scheduler.py || fail "test_get_all_by_priority_empty not found"
    ok "SYN-011 all checks passed (run pytest separately to confirm)"
    ;;
  *)
    echo "Usage: $0 <SYN-001..SYN-011>"
    exit 1
    ;;
esac
