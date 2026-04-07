# personal-wiki

Claude Code プラグイン — LLMが維持するパーソナルナレッジベース。

記事やノートをIngestしてwikiに蓄積し、質問して、健全性を保ちます。

## インストール

```bash
# ローカルでテスト
claude --plugin-dir ./personal-wiki-plugin

# GitHubからクローンして使う
git clone https://github.com/k-wakamatsu/personal-wiki-plugin
claude --plugin-dir ./personal-wiki-plugin
```

## セットアップ

プロジェクトで初めて使う場合:

```
/personal-wiki:setup
```

これにより以下が作成されます:
- `raw/articles/` — Webクリップ保存先
- `raw/notes/` — メモ保存先
- `wiki/` — LLMが管理するwikiページ群
- `CLAUDE.md` — wikiスキーマ（操作ルール定義）

## スキル一覧

| スキル | 用途 |
|-------|------|
| `/personal-wiki:setup` | wiki構造を初期化（初回のみ） |
| `/personal-wiki:ingest raw/notes/foo.md` | ファイルを手動でwikiに取り込む |
| `/personal-wiki:query 機械学習について` | wikiに質問する |
| `/personal-wiki:lint` | wikiの健全性チェック |
| `/personal-wiki:scan` | raw/の未処理ファイルを一括Ingest |
| `/personal-wiki:obsidian-setup` | Obsidianインストール・Vault設定（Windows） |

## ワークフロー

**基本的な使い方（FileChangedフック自動通知）:**

1. `raw/articles/` にWebクリップ（Obsidian Web Clipperなど）を保存する
   → Claude Code が自動で「Ingestしますか？」と通知
2. 承認するとwikiに取り込まれる
3. `/personal-wiki:query <質問>` でwikiに聞く
4. 定期的に `/personal-wiki:lint` で健全性を確認する

**手動でIngestする場合:**

```
/personal-wiki:ingest raw/articles/article.md
```

## ファイル監視

`raw/` 以下の `.md` ファイルが追加・変更されると、FileChangedフックにより Claude Code が自動でIngestを提案します。

**フォールバック（FileChangedフックが動作しない環境）:**

`/personal-wiki:scan` で未処理ファイルを一括Ingestできます。定期実行したい場合はWindowsタスクスケジューラに登録できます:

```powershell
# 10分ごとにscanを実行（パスは環境に合わせて変更）
schtasks /create /tn "PersonalWikiScan" /sc minute /mo 10 /tr "cmd /c cd /d C:\path\to\your\wiki && claude -p /personal-wiki:scan"

# 登録の確認
schtasks /query /tn "PersonalWikiScan"

# 不要になったら削除
schtasks /delete /tn "PersonalWikiScan" /f
```

## インスピレーション

このプラグインは [Andrej Karpathy の LLM-maintained personal wiki](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) にインスパイアされています。

## ライセンス

MIT
