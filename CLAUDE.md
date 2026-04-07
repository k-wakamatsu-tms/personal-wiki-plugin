# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Claude Code プラグイン「personal-wiki」。LLMが維持するパーソナルナレッジベースを提供する。ユーザーが `raw/` にMarkdownを置くと、Claude Codeがwikiページとして整理・蓄積する。

## Architecture

このリポジトリはClaude Codeプラグインそのものであり、ビルドやテストのステップはない。

```
.claude-plugin/plugin.json  — プラグインメタデータ（name, version, description）
settings.json               — 権限設定（wiki/**, CLAUDE.md へのWrite/Edit許可）
hooks/hooks.json            — FileChangedフック（raw/**/*.md 検知 → Ingest提案）
skills/                     — スキル定義（各 SKILL.md がスキルのプロンプト）
  setup/SKILL.md            — wiki構造の初期化
  ingest/SKILL.md           — ソースファイルをwikiに取り込む
  query/SKILL.md            — wikiに質問する
  lint/SKILL.md             — wiki健全性チェック
  scan/SKILL.md             — raw/ の未処理ファイルを一括Ingest
scripts/watch.ps1           — FileChangedフック非対応環境用のポーリング監視
```

## Key Design Decisions

- **スキルはCLAUDE.mdに委譲する**: ingest/query/lintスキルは、デプロイ先プロジェクトの `CLAUDE.md` に定義されたワークフローに従う。このリポジトリのCLAUDE.mdではなく、setupスキルが生成するCLAUDE.mdのこと。
- **settings.json の権限**: `wiki/**` と `CLAUDE.md` への書き込みのみ許可。`raw/` への書き込みは意図的に含まれていない（raw/は読み取り専用の入力ソース）。
- **`.processed` ファイル**: watch.ps1とscanスキルが処理済みファイルを追跡するためのフラットリスト。

## Development

プラグインのローカルテスト:
```bash
claude --plugin-dir ./personal-wiki-plugin
```

スキルの追加・変更は `skills/<name>/SKILL.md` を作成・編集する。SKILL.mdのフロントマター（name, description）がスキルの登録情報になる。
