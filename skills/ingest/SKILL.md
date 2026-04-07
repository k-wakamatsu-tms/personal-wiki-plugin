---
name: ingest
description: Ingest a source file into the wiki. Use when user provides a file path to process, or when a new file appears in raw/.
---

指定されたファイルを読み取り、wikiに取り込みます。

## 対象ファイル

$ARGUMENTS

## 前提確認

- CLAUDE.md が存在しない場合は「先に /personal-wiki:setup を実行してください」と案内して終了する。
- wiki/index.md が存在しない場合も同様。

## Ingestワークフロー

1. **ソースファイルを読む** — 対象ファイルの内容を全文読み取る。
2. **既存wikiを確認** — wiki/index.md を読み、重複や関連ページがないか確認する。
3. **ソースページ作成** — `wiki/sources/` に元記事のサマリーページを作成する。
4. **エンティティ抽出** — 人名・組織・ツール等を特定し、`wiki/entities/` に新規作成または既存ページを更新する。
5. **コンセプト抽出** — 概念・技術・手法を特定し、`wiki/concepts/` に新規作成または既存ページを更新する。
6. **相互リンク** — 作成・更新したページ間にMarkdownリンクを張る。
7. **index.md 更新** — 新規ページをカタログに追加する。
8. **log.md 追記** — 処理内容を append-only で記録する（日時、ファイル名、作成/更新したページ）。
9. **overview.md 更新** — 統計情報（総ページ数等）を更新する。

## 出力テンプレート

### wiki/sources/ （元記事サマリー）

```markdown
---
tags: [tag1, tag2]
sources: [元ファイルパス or URL]
updated: YYYY-MM-DD
---

# タイトル

## 要約
1〜3文の要約。

## 要点
- ポイント1
- ポイント2

## 関連
- [[関連エンティティ or コンセプトへのリンク]]
```

### wiki/entities/ （人・組織・ツール等）

```markdown
---
tags: [entity, type]
sources: [情報元ページへのパス]
updated: YYYY-MM-DD
---

# 名前

## 概要
このエンティティの説明。

## 関連
- [[関連コンセプトやソースへのリンク]]
```

### wiki/concepts/ （概念・技術・手法）

```markdown
---
tags: [concept, domain]
sources: [情報元ページへのパス]
updated: YYYY-MM-DD
---

# コンセプト名

## 定義
このコンセプトの説明。

## 関連
- [[関連エンティティやソースへのリンク]]
```

## 注意事項

- `raw/` には書き込まない（読み取り専用の入力ソース）。
- 既存ページと内容が重複する場合は、新規作成ではなく既存ページを更新する。
- テンプレートの必須フィールドは埋めつつ、収まらない情報は自由記述セクションとして追加してよい。
