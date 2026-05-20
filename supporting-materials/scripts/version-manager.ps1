# ============================================================
# Metallic Glass Knowledge Base — 自动版本管理脚本
# 用途：一键归档当前版本 + 版本号递增/指定 + 生成变更日志存根
# 位置：E:\knowledgepaper\metallic glass\version-manager.ps1
# 用法：.\version-manager.ps1 [-Major|-Minor|-Patch] [-TargetVersion "v7.0"] [-Message "变更说明"]
# ============================================================

param(
    [ValidateSet("Major", "Minor", "Patch")]
    [string]$Bump = "Patch",       # 版本递增级别
    [string]$TargetVersion = "",   # 直接指定目标版本号（如 "v7.0"），优先级高于 Bump
    [string]$Message = "",         # 变更说明
    [switch]$DryRun,               # 仅预览，不执行
    [switch]$ListVersions          # 列出所有历史版本
)

$ErrorActionPreference = "Stop"
$RootDir = Split-Path -Parent $MyInvocation.MyCommand.Path
# KB 文件在上级目录（metallic glass/../metallic-glass-knowledge-base.md）
$KBFile = Join-Path (Split-Path -Parent $RootDir) "metallic-glass-knowledge-base.md"
$ArchiveDir = Join-Path $RootDir "archive"
$ChangelogFile = Join-Path $RootDir "CHANGELOG.md"

# --- 辅助函数 ---
function Get-CurrentVersion {
    $content = Get-Content $KBFile -Raw -Encoding UTF8
    # 匹配格式：**版本**: v2.0
    if ($content -match '\*\*版本\*\*:\s*v(\d+)\.(\d+)') {
        return @{ Major = [int]$Matches[1]; Minor = [int]$Matches[2]; Raw = "v$($Matches[1]).$($Matches[2])" }
    }
    # 备选匹配：版本**: v2.0
    if ($content -match '版本\*\*:\s*v(\d+)\.(\d+)') {
        return @{ Major = [int]$Matches[1]; Minor = [int]$Matches[2]; Raw = "v$($Matches[1]).$($Matches[2])" }
    }
    throw "无法从知识库文件中解析版本号。文件: $KBFile"
}

function Get-TodayString {
    return (Get-Date).ToString("yyyy-MM-dd")
}

# --- 列出历史版本 ---
if ($ListVersions) {
    Write-Host "`n=== 知识库历史版本归档 ===" -ForegroundColor Cyan
    if (Test-Path $ArchiveDir) {
        Get-ChildItem $ArchiveDir -Filter "*.md" | Sort-Object Name | ForEach-Object {
            Write-Host "  $($_.Name)"
        }
    } else {
        Write-Host "  (尚无归档)" -ForegroundColor DarkGray
    }
    Write-Host "`n当前版本：$(Get-CurrentVersion).Raw`n"
    exit 0
}

# --- 前置检查 ---
if (-not (Test-Path $KBFile)) {
    Write-Error "知识库文件不存在: $KBFile"
    exit 1
}

# 确保归档目录存在
if (-not (Test-Path $ArchiveDir)) {
    New-Item -ItemType Directory -Path $ArchiveDir -Force | Out-Null
    Write-Host "[OK] 创建归档目录: $ArchiveDir" -ForegroundColor Green
}

# --- 计算新版本号 ---
$current = Get-CurrentVersion
$oldVersion = $current.Raw

if ($TargetVersion -ne "") {
    # 直接指定目标版本号
    if ($TargetVersion -match '^v(\d+)\.(\d+)$') {
        $newMajor = [int]$Matches[1]
        $newMinor = [int]$Matches[2]
        $newVersion = $TargetVersion
    } else {
        Write-Error "无效的版本号格式: $TargetVersion（应为 vX.Y）"
        exit 1
    }
} else {
    switch ($Bump) {
        "Major" { $newMajor = $current.Major + 1; $newMinor = 0 }
        "Minor" { $newMajor = $current.Major; $newMinor = $current.Minor + 1 }
        "Patch" { $newMajor = $current.Major; $newMinor = $current.Minor + 1 }
    }
    $newVersion = "v$newMajor.$newMinor"
}

$today = Get-TodayString

# --- 预览模式 ---
if ($DryRun) {
    Write-Host "`n=== DRY RUN 预览 ===" -ForegroundColor Yellow
    Write-Host "当前版本：$oldVersion"
    Write-Host "新版本  ：$newVersion"
    if ($TargetVersion) { Write-Host "方式    ：直接指定" } else { Write-Host "方式    ：bump $Bump" }
    Write-Host "日期    ：$today"
    Write-Host "归档文件：metallic-glass-knowledge-base-$oldVersion-$today.md"
    Write-Host "变更说明：$Message"
    Write-Host "===================="
    exit 0
}

# --- 执行归档 ---
$archiveFileName = "metallic-glass-knowledge-base-$oldVersion-$today.md"
$archivePath = Join-Path $ArchiveDir $archiveFileName

Write-Host "`n=== 版本管理: $oldVersion → $newVersion ===`n" -ForegroundColor Cyan

# Step 1: 归档当前版本
Copy-Item $KBFile $archivePath -Force
Write-Host "[OK] 已归档: $archiveFileName" -ForegroundColor Green

# Step 2: 更新知识库中的版本号和日期
$content = Get-Content $KBFile -Raw -Encoding UTF8

# 匹配并替换版本号：**版本**: v2.0 → **版本**: v7.0
$content = $content -replace '(\*\*版本\*\*:\s*)v\d+\.\d+', "`${1}$newVersion"

# 匹配并替换更新日期：**更新**: 2026-07 → **更新**: yyyy-MM-dd
$content = $content -replace '(\*\*更新\*\*:\s*)\S+', "`${1}$today"

# 匹配备选日期格式：**更新**: 2026年7月 → **更新**: yyyy-MM-dd
$content = $content -replace '(\*\*更新\*\*:\s*)\d{4}年\d{1,2}月', "`${1}$today"

if ($content -match $newVersion) {
    Write-Host "[OK] 版本号已更新: $newVersion" -ForegroundColor Green
} else {
    Write-Host "[WARN] 版本号替换可能未生效，请检查" -ForegroundColor Yellow
}

# Step 3: 更新版本历史表（如果存在）
$versionEntry = "| **$newVersion** | **$today** | **~99** | **$Message** |"
$historyHeader = "| 版本 | 日期 | 论文数 | 变更说明 |"

if ($content -match [regex]::Escape($historyHeader)) {
    $insertPos = $content.IndexOf($historyHeader) + $historyHeader.Length
    # 找到下一行
    $nextNewline = $content.IndexOf("`n", $insertPos)
    if ($nextNewline -ge 0) {
        $insertPos = $nextNewline + 1
    }
    $before = $content.Substring(0, $insertPos)
    $after = $content.Substring($insertPos)
    $newContent = $before + $versionEntry + "`r`n" + $after
    $newContent | Set-Content $KBFile -Encoding UTF8 -NoNewline
    Write-Host "[OK] 版本历史表已更新" -ForegroundColor Green
} else {
    # 没有版本历史表，直接写回
    $content | Set-Content $KBFile -Encoding UTF8 -NoNewline
}

# Step 4: 追加 CHANGELOG
$changelogEntry = "## $newVersion ($today)`n`n- **Bump**: $($TargetVersion ? "Target=$TargetVersion" : $Bump)`n- **变更说明**: $Message`n"
if (Test-Path $ChangelogFile) {
    $clContent = Get-Content $ChangelogFile -Raw -Encoding UTF8
    $clNew = $changelogEntry + "`n---`n" + $clContent
    $clNew | Set-Content $ChangelogFile -Encoding UTF8 -NoNewline
} else {
    "# Metallic Glass Knowledge Base — 变更日志`n`n$changelogEntry`n---`n" | Set-Content $ChangelogFile -Encoding UTF8 -NoNewline
}
Write-Host "[OK] CHANGELOG.md 已更新" -ForegroundColor Green

# --- 完成 ---
Write-Host "`n=== 完成 ===`n" -ForegroundColor Green
Write-Host "旧版本: $oldVersion → 新版本: $newVersion"
Write-Host "归档文件: $archivePath"
Write-Host "知识库文件: $KBFile"
Write-Host ""

# --- 输出归档目录概览 ---
if (Test-Path $ArchiveDir) {
    $archiveFiles = @(Get-ChildItem $ArchiveDir -Filter "*.md" | Sort-Object Name -Descending)
    if ($archiveFiles.Count -gt 0) {
        Write-Host "归档历史（最近5条）:" -ForegroundColor DarkGray
        $archiveFiles | Select-Object -First 5 | ForEach-Object {
            Write-Host "  $($_.Name)"
        }
    }
}
