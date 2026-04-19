def add_task(queue: list, task: dict) -> list:
    """タスクをキューに追加する。

    Args:
        queue: タスクを格納するリスト。
        task: 追加するタスクを表す辞書。

    Returns:
        タスクを追加した後のキューのリスト。
    """
    queue.append(task)
    return queue


def remove_task(queue: list, task_id: str) -> list:
    """指定したIDのタスクをキューから削除する。

    Args:
        queue: タスクを格納するリスト。
        task_id: 削除するタスクのID文字列。

    Returns:
        指定したIDのタスクを除いた新しいリスト。
    """
    return [t for t in queue if t["id"] != task_id]


def get_next(queue: list):
    """キュー内で最も優先度の高いタスクを返す。

    Args:
        queue: タスクを格納するリスト。各タスクは "priority" キーを持つ辞書。

    Returns:
        優先度が最も高いタスクの辞書。キューが空の場合は None。
    """
    if not queue:
        return None
    return sorted(queue, key=lambda t: t["priority"], reverse=True)[0]


def get_all_by_priority(queue: list) -> list:
    return sorted(queue, key=lambda t: t["priority"], reverse=True)


def validate_task(task: dict) -> bool:
    if not all(k in task for k in ("id", "name", "priority")):
        return False
    if not isinstance(task["priority"], int) or not (0 <= task["priority"] <= 100):
        return False
    if task["id"] == "":
        return False
    return True
