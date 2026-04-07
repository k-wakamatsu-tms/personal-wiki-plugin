---
name: obsidian-setup
description: Install Obsidian and configure this project folder as a vault. Use when user wants to browse wiki in Obsidian, set up Web Clipper integration, or open the project as a vault. Windows only.
---

このプロジェクトフォルダをObsidian Vaultとしてセットアップします（Windows前提）。

- Windows 以外の環境で呼び出された場合は、その旨を伝えて終了する。

## 手順

1. **Obsidianのインストール確認**
   - `winget list Obsidian.Obsidian` を実行する。
   - インストール済みならステップ2へスキップ。
   - 未インストールなら `winget install Obsidian.Obsidian` を実行してインストールする。

2. **Vaultの確認**
   - プロジェクトルートに `.obsidian` フォルダが存在するか確認する。
   - 存在すれば「既にVaultとして認識されています」と報告してステップ3へ。
   - 存在しなければ、ユーザーに以下を案内する:
     - Obsidianを起動し「Open folder as vault」でこのプロジェクトフォルダを選択する
     - またはコマンドで開く: `start "obsidian://open?path=<プロジェクトルートの絶対パス>"`

3. **Web Clipperの案内**
   - 以下を案内する（ブラウザ拡張のため自動化不可）:
     - Obsidian Web Clipper をブラウザにインストールする（Chrome/Firefox/Edge対応）
     - Web Clipperの保存先を `raw/articles/` に設定する
     - これにより、WebクリップがFileChangedフック経由で自動Ingest対象になる

4. **完了報告**
   - セットアップ状態をまとめて報告する:
     ```
     Obsidian セットアップ:
       Obsidian: インストール済み / 新規インストール
       Vault:    認識済み / 手動設定が必要
       Web Clipper: 手動インストールが必要（案内済み）
     ```
   - まだ `/personal-wiki:setup` を実行していない場合はその旨も案内する。
