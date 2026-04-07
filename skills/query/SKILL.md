---
name: query
description: Query the personal wiki to answer questions. Use when user asks questions about accumulated knowledge.
---

wikiの蓄積された知識をもとに質問に回答します。

## 質問

$ARGUMENTS

## 前提確認

- wiki/index.md が存在しない場合は「先に /personal-wiki:setup を実行してください」と案内して終了する。

## Queryワークフロー

1. **index.md を読む** — wiki/index.md からページカタログを取得し、質問に関連しそうなページを特定する。
2. **関連ページを読む** — 特定したページを読み、質問に対する情報を収集する。必要に応じてリンク先のページも辿る。
3. **回答を生成する** — 収集した情報をもとに質問に回答する。
4. **出典を明示する** — 回答に使用したwikiページへのパスを記載する。

## 回答フォーマット

```
[回答本文]

**出典:**
- wiki/sources/xxx.md
- wiki/concepts/yyy.md
```

## 注意事項

- wikiに情報がない場合は「wikiにこの情報はありません」と正直に回答する。推測で補わない。
- 部分的にしか情報がない場合は、分かる範囲で回答し、不足している部分を明示する。
- wikiの内容を変更しない（読み取りのみ）。
