```markdown
# スケジューラライブラリ - ユーザーガイド

## はじめに

このライブラリは、優先度付きタスクキューを管理するためのPythonモジュールです。AIオーケストレーションシステムの開発者が、タスクの実行順序を制御し、リソースを効率的に割り当てるために使用することを目的としています。`src/scheduler.py` に実装された基本的な関数群を使用して、タスクの追加、削除、および優先度に基づいて次のタスクの取得を行うことができます。

## 基本的な使い方（Pythonコード例必須）

このライブラリは、タスクをキューに追加し、優先度に基づいてタスクを実行するための基本的な機能を提供します。以下は、基本的な使い方を示すPythonコード例です。

```python
from src.scheduler import add_task, remove_task, get_next

# タスクをキューに追加する
task1 = {"id": "task1", "name": "タスク1", "priority": 10, "status": "pending", "task_type": "data_processing"}
task2 = {"id": "task2", "name": "タスク2", "priority": 5, "status": "pending", "task_type": "model_training"}
task3 = {"id": "task3", "name": "タスク3", "priority": 20, "status": "pending", "task_type": "report_generation"}

queue = []
queue = add_task(queue, task1)
queue = add_task(queue, task2)
queue = add_task(queue, task3)

print(f"初期キュー: {queue}")

# 次のタスクを取得する
next_task = get_next(queue)
print(f"次のタスク: {next_task}")

# タスクを削除する
task_id_to_remove = next_task["id"]
queue = remove_task(queue, task_id_to_remove)
print(f"タスク {task_id_to_remove} を削除した後のキュー: {queue}")

# 別のタスクを取得する
next_task = get_next(queue)
print(f"削除後の次のタスク: {next_task}")
```

この例では、最初に3つのタスクをキューに追加し、`get_next`関数を使用してキューから次のタスクを取得します。その後、`remove_task`関数を使用して特定のIDを持つタスクを削除し、再度`get_next`関数を使用してキューから次のタスクを取得します。

**タスク定義:**

タスクは辞書として定義されます。各タスクは以下のキーを持ちます。

*   `id`: タスクのユニークな識別子 (文字列)。
*   `name`: タスクの名前 (文字列)。
*   `priority`: タスクの優先度 (整数、0〜100)。 優先度が高いほど、先に実行されます。
*   `status`: タスクのステータス (文字列)。 例: "pending", "running", "completed", "failed"。
*   `task_type`: タスクの種類 (文字列)。

## API リファレンス

このライブラリは、以下の関数を提供します。

*   `add_task(queue: list, task: dict) -> list`:
    - 説明: キューに新しいタスクを追加します。
    - 引数:
        - `queue`: タスクキュー (リスト)。
        - `task`: 追加するタスク (辞書)。
    - 戻り値: 更新されたタスクキュー (リスト)。
*   `remove_task(queue: list, task_id: str) -> list`:
    - 説明:  IDに基づいてキューからタスクを削除します。
    - 引数:
        - `queue`: タスクキュー (リスト)。
        - `task_id`: 削除するタスクのID (文字列)。
    - 戻り値:  タスクが削除された後の更新されたタスクキュー (リスト)。
*   `get_next(queue: list) -> dict or None`:
    - 説明:  キューで最も優先度の高いタスクを取得します。
    - 引数:
        - `queue`: タスクキュー (リスト)。
    - 戻り値:
        - 最も優先度の高いタスク (辞書)。キューが空の場合は `None`。

**制約事項:**

*   `priority` は整数で、0から100の範囲である必要があります。
*   `task_id` はキュー内で一意である必要があります。
*   キューが空の場合、`get_next` 関数は `None` を返します。
*   タスクの削除は、`task_id` の完全一致のみに基づいて行われます。

## 想定ユーザー

このライブラリは、AIオーケストレーションシステムの開発者が、複数プロジェクトのタスクを横断的に管理するパイプラインに組み込むことを想定しています。  タスクの実行順序を制御し、リソースを効率的に割り当てることで、オーケストレーションシステムの性能を向上させることができます。
```
