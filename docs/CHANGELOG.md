まず、`src/scheduler.py` 内の関数の説明を生成します。そして、その内容に基づいて `docs/CHANGELOG.md` を更新します。

## src/scheduler.py 内の関数の説明

1. **add_task** の説明: 与えられたタスクをキューに追加する。
2. **remove_task** の説明: 指定されたタスクIDを持つ要素からキューを削除する。
3. **get_next** の説明: キュー内のタスクを優先度に基づいてソートし、優先順位が最も高いタスクを返す。

## data/metadata.json 内の関数名と引数

- `add_task(queue, task)`
- `remove_task(queue, task_id)`
- `get_next(queue)`

## docs/CHANGELOG.md の生成

```
# Changelog

## [0.1.0] - {今日の日付(YYYY-MM-DD形式)}
### Added
- add_task: 与えられたタスクをキューに追加する。
- remove_task: 指定されたタスクIDを持つ要素からキューを削除する。
- get_next: キュー内のタスクを優先度に基づいてソートし、優先順位が最も高いタasksを返す。
```

今日の日付は実行時に変更してください。