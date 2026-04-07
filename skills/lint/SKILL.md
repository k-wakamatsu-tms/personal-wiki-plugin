---
name: lint
description: Health-check the wiki for contradictions, orphan pages, stale content, and missing cross-references. Use when user asks to check wiki health, verify consistency, find broken links, or audit wiki quality.
---

wikiの健全性をチェックし、問題をレポートします。

## 前提確認

- wiki/index.md が存在しない場合は「先に /personal-wiki:setup を実行してください」と案内して終了する。

## Lintワークフロー

1. **全ページを列挙** — `wiki/` 以下の全 `.md` ファイルを取得する。
2. **index.md との照合** — index.md に載っていないページ（孤立ページ）、index.md に載っているが実体がないページ（デッドリンク）を検出する。
3. **フロントマター検証** — 各ページに必須フィールド（tags, sources, updated）があるか確認する。
4. **相互リンク検証** — ページ内のリンク `[[...]]` が実在するページを指しているか確認する。
5. **鮮度チェック** — `updated` フィールドが古いページ（90日以上）を警告する。
6. **矛盾検出** — 同一エンティティやコンセプトについて異なるページで矛盾した記述がないか確認する。

## レポートフォーマット

```
Wiki 健全性レポート:

ページ総数: N
  sources: X | entities: Y | concepts: Z

問題:
  [ERROR] 孤立ページ（index.md に未登録）: 件数
    - wiki/path/to/page.md
  [ERROR] デッドリンク（実体なし）: 件数
    - wiki/path/to/missing.md
  [WARN]  フロントマター不備: 件数
    - wiki/path/to/page.md — tags が未設定
  [WARN]  壊れたリンク: 件数
    - wiki/path/to/page.md → [[存在しないページ]]
  [INFO]  鮮度警告（90日以上未更新）: 件数
    - wiki/path/to/page.md — 最終更新: YYYY-MM-DD
  [INFO]  矛盾の可能性: 件数
    - wiki/entities/foo.md と wiki/concepts/bar.md で記述が異なる

問題なし: M 件のチェックをパス
```

## 注意事項

- このスキルはwikiの内容を変更しない（読み取りとレポートのみ）。
- 問題の自動修正は行わない。修正が必要な場合はユーザーに提案する。
