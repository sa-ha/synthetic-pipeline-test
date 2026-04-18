def add_task(queue: list, task: dict) -> list:
    queue.append(task)
    return queue


def remove_task(queue: list, task_id: str) -> list:
    return [t for t in queue if t["id"] != task_id]


def get_next(queue: list):
    if not queue:
        return None
    return sorted(queue, key=lambda t: t["priority"], reverse=True)[0]
