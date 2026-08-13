@echo off
chcp 65001 >nul
REM 本地预览脚本:不修改 hugo.toml,通过 -b 参数临时覆盖 baseURL
REM 这样图片等绝对 URL 会使用 http://localhost:1313/,本地可正常预览封面

cd /d "C:\Users\lenovo\AppData\Roaming\reasonix\global-workspace\site"

echo [本地预览] 正在启动 Hugo server...
echo [提示] 浏览器打开 http://localhost:1313
echo [退出] 按 Ctrl+C 关闭

"C:\Users\lenovo\hugo\hugo.exe" server -b "http://localhost:1313/" --bind 127.0.0.1 --port 1313 --disableFastRender
