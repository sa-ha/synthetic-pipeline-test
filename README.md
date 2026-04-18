# synthetic-pipeline-test

openclaw-dev-pipeline の E2E 配管検証用合成プロジェクト。

このリポジトリはパイプラインの動作確認専用であり、実用的なアプリケーションではない。

## 構成

```
src/scheduler.py          # 3関数のミニPythonライブラリ
tests/test_scheduler.py   # 既存テスト（dev タスクの完了判定に使用）
data/tasks_sample.csv     # パイプライン検証用サンプルCSV
data/spec.md              # 仕様書（doc_process タスクの入力）
docs/                     # タスクの出力先（空）
```

## 検証タスク

| ID | task_type | cost | executor | exec_mode |
|----|-----------|------|----------|-----------|
| SYN-001 | pipeline | low | script | autonomous |
| SYN-002 | pipeline | low | script | autonomous |
| SYN-003 | text_gen | low | qwen2.5:3b | autonomous |
| SYN-004 | text_gen | low | qwen2.5:3b | autonomous |
| SYN-005 | text_gen | medium | qwen2.5:3b | approval_required |
| SYN-006 | doc_process | low | qwen2.5:3b | autonomous |
| SYN-007 | doc_process | medium | qwen2.5:3b | approval_required |
| SYN-008 | doc_process | medium | gemma3:4b | approval_required |
| SYN-009 | dev | medium | ClaudeCode | approval_required |
| SYN-010 | dev | medium | ClaudeCode | approval_required |
