@echo off
cd /d "%~dp0build\web"
python -m http.server 8001 --bind 127.0.0.1
