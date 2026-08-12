# 启动网站预览
# 用法：双击这个文件，或在 VS Code 终端中运行 .\start-server.ps1
# 浏览器打开 http://localhost:1313/ 查看
# 按 Ctrl+C 停止

$hugo = "$env:USERPROFILE\hugo\hugo.exe"
$site = "$PSScriptRoot"

Write-Host "🚀 启动网站预览..." -ForegroundColor Cyan
Write-Host "   地址: http://localhost:1313/" -ForegroundColor Green
Write-Host "   按 Ctrl+C 停止" -ForegroundColor DarkGray
Write-Host ""

Set-Location $site
& $hugo server -D --bind 127.0.0.1 --port 1313
