import sys
import os
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))

from src.scheduler import add_task, remove_task, get_next, validate_task


def test_add_task():
    queue = []
    task = {"id": "T001", "name": "test", "priority": 50}
    result = add_task(queue, task)
    assert len(result) == 1
    assert result[0]["id"] == "T001"


def test_remove_task():
    queue = [
        {"id": "T001", "name": "task1", "priority": 50},
        {"id": "T002", "name": "task2", "priority": 70},
    ]
    result = remove_task(queue, "T001")
    assert len(result) == 1
    assert result[0]["id"] == "T002"


def test_get_next_returns_highest_priority():
    queue = [
        {"id": "T001", "name": "low", "priority": 30},
        {"id": "T002", "name": "high", "priority": 80},
        {"id": "T003", "name": "mid", "priority": 50},
    ]
    result = get_next(queue)
    assert result["id"] == "T002"


def test_get_next_empty_queue():
    assert get_next([]) is None


def test_validate_task_valid():
    task = {"id": "T001", "name": "task", "priority": 50}
    assert validate_task(task) is True


def test_validate_task_invalid():
    task = {"id": "", "name": "task", "priority": 50}
    assert validate_task(task) is False
