---
name: scan
description: Scan raw/ for unprocessed files and ingest them all. Use when user has manually added files and wants to batch-process them into the wiki.
---

raw/ フォルダを走査し、まだwiki化されていないファイルを一括で処理します。

## 引数 (オプション)

- `$ARGUMENTS` が空の場合: `raw/` 全体をスキャンする。
- `$ARGUMENTS` にパスが指定された場合: そのディレクトリのみをスキャンする。

## 前提確認

- CLAUDE.md が存在しない場合は「先に /personal-wiki:setup を実行してください」と案内して終了する。

## Scanワークフロー

1. **未処理ファイルの検出**
   - `raw/` 以下の全 `.md` ファイルを列挙する。
   - `.processed` ファイルが存在すれば読み込み、処理済みリストを取得する。
   - `wiki/` 内の既存ページも確認し、同名・同内容で既にwiki化済みのものを除外する。
   - 上記いずれにも該当しない `.md` ファイルを「未処理」として抽出する。

2. **結果レポート**
   - 未処理ファイルが 0 件なら「すべてのファイルは処理済みです」と報告して終了。
   - 未処理ファイルが見つかった場合、一覧を表示する:
     ```
     未処理ファイル (N 件):
       - raw/example1.md
       - raw/example2.md
     ```

3. **一括 Ingest**
   - 各未処理ファイルに対して、ingestスキルと同じワークフローで処理する:
     - ソースファイル読み取り → 既存wiki確認 → ソースページ作成 → エンティティ/コンセプト抽出 → 相互リンク → index/log/overview更新
   - 1ファイル処理するごとに進捗を報告する（例: `[2/5] raw/example2.md を処理中...`）。
   - 処理完了したファイルのフルパスを `.processed` に追記する。

4. **完了サマリー**
   ```
   scan 完了:
     処理済み: N 件
     スキップ: M 件 (既にwiki化済み)
     エラー:   E 件
   ```
   - エラーがあった場合はファイル名と理由を列挙する。
