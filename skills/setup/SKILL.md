---
name: setup
description: Initialize personal wiki structure in the current project. Use when setting up a new wiki, when wiki directories are missing, or when CLAUDE.md for the wiki schema needs to be generated.
---

以下の手順でpersonal wikiをセットアップしてください:

1. 以下のディレクトリを作成する（存在しない場合のみ）:
   - raw/articles/
   - raw/notes/
   - raw/meetings/
   - raw/documents/
   - wiki/sources/
   - wiki/entities/
   - wiki/concepts/

2. 以下の初期ファイルを作成する（存在しない場合のみ）:
   - wiki/index.md（全ページカタログ、Sources/Entities/Concepts セクションを含む）
   - wiki/log.md（append-onlyログ、initエントリを含む）
   - wiki/overview.md（wiki全体サマリー、統計情報を含む）

3. CLAUDE.md が存在しない場合は以下の内容で作成する（既存の場合は上書きしない）:

```markdown
# Personal Wiki Schema

このファイルはwikiのディレクトリルールとページスキーマを定義します。
ワークフロー（Ingest/Query/Lint等）はプラグインのスキルに定義されています。

## ディレクトリルール

- `raw/` — 読み取り専用の入力ソース。書き込み禁止。
- `wiki/sources/` — 元記事のサマリーページ。
- `wiki/entities/` — 人・組織・ツール等のエンティティページ。
- `wiki/concepts/` — 概念・技術・手法のコンセプトページ。
- `wiki/index.md` — 全ページのカタログ。
- `wiki/log.md` — 操作ログ（append-only）。
- `wiki/overview.md` — wiki全体の統計サマリー。

## ページスキーマ

全wikiページは以下のYAMLフロントマターを持つこと:

- `tags` — ページの分類タグ（配列）
- `sources` — 情報元のファイルパスまたはURL（配列）
- `updated` — 最終更新日（YYYY-MM-DD）

## リンク規約

ページ間の参照には `[[ページ名]]` 形式のWikiリンクを使用する。
```

4. .gitignore に `.processed` を追加する（存在しない場合は作成）

5. mcp.json の wiki パスを設定する:
   - mcp.json 内の `{{WIKI_PATH}}` をカレントプロジェクトの `wiki/` ディレクトリの絶対パスに置換する
   - 例: `C:\Users\user\project\wiki` や `/home/user/project/wiki`

6. セットアップ完了を報告し、次のステップを案内する:
   - raw/articles/ にWebクリップを保存する
   - raw/notes/ にメモを置く
   - raw/meetings/ に会議トランスクリプト（.vtt, .txt, .docx）を置く
   - raw/documents/ にPDF等のドキュメントを置く
   - `/personal-wiki:ingest <ファイルパス>` で手動Ingest
   - raw/ にファイルを置くと自動でIngest通知が届く（FileChangedフック）
   - `/personal-wiki:obsidian-setup` でObsidian連携を設定できる
   - MCP サーバーが設定済みであること（外部エージェントから wiki を参照可能）
