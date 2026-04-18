#!/usr/bin/env bash
# E2Eテスト前リセットスクリプト
# synthetic-pipeline-test を初期状態に戻す
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

echo "[reset] git reset --hard HEAD"
git reset --hard HEAD

echo "[reset] removing untracked generated files"
git clean -fd docs/ 2>/dev/null || true
rm -f data/constraints.json

echo "[reset] done"
