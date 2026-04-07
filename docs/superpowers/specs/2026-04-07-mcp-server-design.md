# Personal Wiki MCP Server — Design Spec

## Overview

personal-wiki プラグインが管理する wiki を、MCP サーバーとして外部 LLM エージェントに公開する。読み取り専用。

## Motivation

- Claude Code 以外の LLM エージェント（Cursor、Copilot、別セッション等）から wiki を参照したい
- 複数プロジェクトに跨って、1つの wiki を共有ナレッジとして使いたい

## Architecture

2つの成果物に分かれる:

1. **personal-wiki-mcp**（別リポジトリ、npm パッケージとして publish）
   - MCP サーバー本体。wiki ディレクトリのパスを受け取り、読み取り専用のツールを提供する。
2. **personal-wiki-plugin の変更**（このリポジトリ）
   - `mcp.json` の追加と `setup` スキルの更新。

## MCP Server: personal-wiki-mcp

### Tools

| Tool | Input | Output |
|------|-------|--------|
| `search` | `query: string` | キーワードでページを検索。マッチしたページのパス・スニペットの配列 |
| `get_page` | `path: string` | 指定パスのページ内容（Markdown テキスト） |
| `list_pages` | `category?: "sources" \| "entities" \| "concepts"` | ページ一覧（パス + frontmatter の配列）。category で絞り込み可 |
| `query` | `question: string` | index.md からキーワードマッチで関連ページを特定し、それらの内容をまとめて返す。回答生成はクライアント側 LLM に委ねる |

### Transport

- **デフォルト**: stdio — `npx personal-wiki-mcp --wiki /path/to/wiki`
- **オプション**: HTTP — `npx personal-wiki-mcp --wiki /path/to/wiki --http --port 3000`

### Tech Stack

- `@modelcontextprotocol/sdk` — MCP プロトコル実装
- `gray-matter` — frontmatter パース
- TypeScript + tsup でビルド

### Repository Structure

```
personal-wiki-mcp/
├── src/
│   ├── index.ts          — エントリポイント（CLI 引数パース、トランスポート選択）
│   ├── server.ts         — MCP サーバー定義（ツール登録）
│   ├── tools/
│   │   ├── search.ts
│   │   ├── get-page.ts
│   │   ├── list-pages.ts
│   │   └── query.ts
│   └── wiki/
│       └── reader.ts     — wiki 読み取りユーティリティ（ページ取得、frontmatter パース、検索）
├── package.json          — name: "personal-wiki-mcp", bin: "personal-wiki-mcp"
├── tsconfig.json
└── tsup.config.ts
```

## Plugin Changes: personal-wiki-plugin

### mcp.json（新規）

```json
{
  "mcpServers": {
    "personal-wiki": {
      "command": "npx",
      "args": ["personal-wiki-mcp", "--wiki", "{{WIKI_PATH}}"]
    }
  }
}
```

### setup スキル変更

既存ワークフローの末尾に追加:
- `mcp.json` の `{{WIKI_PATH}}` をカレントプロジェクトの `wiki/` 絶対パスに置換
- 完了報告に MCP サーバー設定済みの旨を追加

### settings.json 変更

以下を permissions.allow に追加:
- `Write(mcp.json)`
- `Edit(mcp.json)`

## Scope Boundary

- 書き込み操作（ingest, update_page）は対象外。書き込みはプラグインのスキル経由で行う。
- 検索は index.md + テキストマッチベース。ベクトル検索は将来の拡張とする。
- MCP サーバーは LLM を内蔵しない。自然言語での回答生成はクライアント側に委ねる。
