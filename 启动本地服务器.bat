@echo off
cd /d "%~dp0"
echo 正在启动本地服务器，浏览器将自动打开 http://127.0.0.1:8000/
where python >nul 2>nul
if not errorlevel 1 (
  python server.py
  goto :done
)
where py >nul 2>nul
if not errorlevel 1 (
  py -3 server.py
  goto :done
)
echo 未检测到 Python，请先安装 Python 3 并勾选 "Add to PATH"
pause
:done
