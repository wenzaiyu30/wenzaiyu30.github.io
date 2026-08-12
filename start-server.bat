@echo off
:: 启动网站预览 — 双击运行
:: 浏览器打开 http://localhost:1313/ 查看
:: 关闭此窗口即可停止

echo 🚀 启动网站预览...
echo    地址: http://localhost:1313/
echo    关闭此窗口即可停止
echo.

cd /d %~dp0
%USERPROFILE%\hugo\hugo.exe server -D --bind 127.0.0.1 --port 1313
