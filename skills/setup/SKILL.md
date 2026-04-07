---
name: setup
description: Initialize personal wiki structure in the current project. Use when setting up a new wiki or when wiki directories are missing.
---

以下の手順でpersonal wikiをセットアップしてください:

1. 以下のディレクトリを作成する（存在しない場合のみ）:
   - raw/articles/
   - raw/notes/
   - wiki/sources/
   - wiki/entities/
   - wiki/concepts/

2. 以下の初期ファイルを作成する（存在しない場合のみ）:
   - wiki/index.md（全ページカタログ、Sources/Entities/Concepts/Analysesセクションを含む）
   - wiki/log.md（append-onlyログ、initエントリを含む）
   - wiki/overview.md（wiki全体サマリー、統計情報を含む）

3. CLAUDE.mdが存在しない場合は以下の内容で作成する（既存の場合は上書きしない）:
   - ディレクトリルール（raw/は読み取り専用）
   - Ingestワークフロー（7ステップ）
   - Queryワークフロー
   - Lintワークフロー
   - サマリーページフォーマット（wiki/sources/用）
   - ページのYAMLフロントマター規約（tags, sources, updated）

4. .gitignoreに `.processed` を追加する（存在しない場合は作成）

5. セットアップ完了を報告し、次のステップを案内する:
   - raw/articles/ にWebクリップを保存する
   - raw/notes/ にメモを置く
   - /personal-wiki:ingest <ファイルパス> で手動Ingest
   - raw/ にファイルを置くと自動でIngest通知が届く（FileChangedフック）
