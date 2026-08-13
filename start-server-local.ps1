# 本地预览脚本:不修改 hugo.toml,通过 -b 参数临时覆盖 baseURL
# 这样图片等绝对 URL 会使用 http://localhost:1313/,本地可正常预览封面

Set-Location "C:\Users\lenovo\AppData\Roaming\reasonix\global-workspace\site"

Write-Host "[本地预览] 正在启动 Hugo server..." -ForegroundColor Cyan
Write-Host "[提示] 浏览器打开 http://localhost:1313" -ForegroundColor Cyan
Write-Host "[退出] 按 Ctrl+C 关闭" -ForegroundColor Cyan

& "C:\Users\lenovo\hugo\hugo.exe" server -b "http://localhost:1313/" --bind 127.0.0.1 --port 1313 --disableFastRender
