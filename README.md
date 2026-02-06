# Flutter TODOアプリ

## 概要
- Flutter(Dart言語)を用いて作成した簡単なTODO管理アプリです。
- Flutterの基本構造(Widget、State管理、UIとロジック分離)を理解することを目的として作成しました。
- Windows環境で開発し、Chrome(FlutterWeb)にて動作確認を行っております。

## 主な機能
- TODOの追加
- TODOの削除
- チェックボックスによる完了／未完了の管理
- 完了済みTODOの一括削除
- 未入力時の入力バリデーション(SnackBar表示)
- 状態に応じたUI制御(完了済みがない場合、TODOがない場合は一括削除ボタン無効化)

## 使用技術
- Flutter
- Dart
- Material Design

## 構成
lib/<br>
 ├─ main.dart<br>
 ├─ models/<br>
 │ └─ todo.dart<br>
 ├─ pages/<br>
 │ └─ todo_page.dart<br>
 └─ widgets/<br>
    └─ todo_item.dart<br>

## 動作環境
- Windows（開発・実行環境）
- Flutter Web（Chrome）
- Flutter Desktop（Windowsアプリ）

## 今後の改善点
- TODOデータをローカルで管理
- 状態管理ライブラリ(Riverpod等)の導入
- UIデザインの改善

## 補足
 本アプリは学習及びポートフォリオ用途として作成しています。<br>
 Flutterの基本的な設計・実装能力を示す事を目的としています。
