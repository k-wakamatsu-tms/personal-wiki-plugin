# scripts/watch.ps1
# raw/ フォルダを監視して未処理の .md ファイルを自動でIngestする
#
# 使い方:
#   .\scripts\watch.ps1              # デフォルト: 120秒ごとにチェック
#   .\scripts\watch.ps1 -Interval 60 # 60秒ごとにチェック
#   Ctrl+C で停止
#
# 注意: FileChangedフック（hooks/hooks.json）が動作する環境ではこのスクリプトは不要です。
#       このスクリプトはフォールバック用です。

param(
    [int]$Interval = 120,
    [string]$ProjectRoot = (Get-Location).Path
)

$processedFile = Join-Path $ProjectRoot ".processed"
$rawDir = Join-Path $ProjectRoot "raw"

# プロジェクトルートに移動（CLAUDE.mdを参照できるように）
Set-Location $ProjectRoot

Write-Host "LLM Wiki Watch started. Checking every $Interval seconds..."
Write-Host "Project root: $ProjectRoot"
Write-Host "Raw dir: $rawDir"
Write-Host "Press Ctrl+C to stop."
Write-Host ""

while ($true) {
    # 処理済みリストを読み込む
    $processed = if (Test-Path $processedFile) {
        Get-Content $processedFile
    } else {
        @()
    }

    # raw/ 以下の未処理 .md ファイルを検索
    $newFiles = Get-ChildItem -Recurse -File -Path $rawDir -Include "*.md" |
        Where-Object { $processed -notcontains $_.FullName }

    if ($newFiles.Count -gt 0) {
        Write-Host "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Found $($newFiles.Count) new file(s)."

        foreach ($file in $newFiles) {
            Write-Host "  Processing: $($file.FullName)"

            # Claude Code に Ingest を依頼
            $prompt = "CLAUDE.mdのIngestワークフローに従って次のファイルを処理してください: $($file.FullName)"
            claude -p $prompt

            # 処理済みリストに追記
            Add-Content -Path $processedFile -Value $file.FullName

            Write-Host "  Done: $($file.Name)"
        }
    } else {
        Write-Host "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] No new files."
    }

    Start-Sleep -Seconds $Interval
}
