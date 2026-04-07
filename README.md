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

## ワークフロー

1. `raw/articles/` にWebクリップ（Obsidian Web Clipperなど）を保存する
2. `/personal-wiki:ingest raw/articles/article.md` で取り込む
3. `/personal-wiki:query <質問>` でwikiに聞く
4. 定期的に `/personal-wiki:lint` で健全性を確認する

## ファイル監視（FileChangedフック）

`raw/` にファイルを置くと自動でIngest通知が届きます。
FileChangedフックが動作しない環境では `scripts/watch.ps1` をフォールバックとして使用できます:

```powershell
.\scripts\watch.ps1 -ProjectRoot C:\path\to\your\wiki
```

## ライセンス

MIT
