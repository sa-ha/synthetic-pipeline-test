# スケジューラ仕様

## 概要

優先度付きタスクキューを管理するPythonライブラリ。
AIオーケストレーションシステムの開発者が使用する。

## 機能

- add_task: タスクをキューに追加する
- remove_task: IDを指定してタスクを削除する
- get_next: 最高優先度のタスクを返す（キューが空の場合は None）

## 入出力

- 入力: task = {"id": str, "name": str, "priority": int, "status": str, "task_type": str}
- 出力: キュー（list）またはタスク（dict）または None

## 制約

- priority は整数 0〜100
- task_id はキュー内でユニーク
- キューが空の場合 get_next は None を返す
- タスクの削除は id の完全一致のみ

## 想定ユーザー

AIオーケストレーションシステムの開発者。
複数プロジェクトのタスクを横断管理するパイプラインに組み込む。
