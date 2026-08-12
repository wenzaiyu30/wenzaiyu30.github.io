# deploy.ps1 — Windows 手动部署到 GitHub Pages (gh-pages 分支)
# 用法: .\deploy.ps1
# 前提: 已在 GitHub 创建 <用户名>.github.io 仓库并添加了 remote

param(
  [string]$Remote = "origin",
  [string]$Branch = "gh-pages"
)

$ErrorActionPreference = "Stop"
$hugo = "$env:USERPROFILE\hugo\hugo.exe"

Write-Host "=== 1. 构建站点 ===" -ForegroundColor Cyan
Push-Location $PSScriptRoot
& $hugo --minify
if ($LASTEXITCODE -ne 0) { throw "Hugo build failed" }

Write-Host "=== 2. 推送到 $Branch 分支 ===" -ForegroundColor Cyan

# 把 public/ 推送到 gh-pages 分支
$publicDir = Join-Path $PSScriptRoot "public"
Push-Location $publicDir

git init
git checkout -B $Branch
git add -A
$commitMsg = "Deploy $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
git commit -m $commitMsg
git push -f "https://github.com/你的GitHub用户名/你的GitHub用户名.github.io.git" "$($Branch):$($Branch)"

Pop-Location
Pop-Location

Write-Host "=== 完成! ===" -ForegroundColor Green
Write-Host "访问 https://你的GitHub用户名.github.io/ 查看站点"
Write-Host "(首次部署可能需要等待 1-2 分钟)"
