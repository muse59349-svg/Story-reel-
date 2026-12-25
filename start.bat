@echo off
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe (echo Run install.bat first. & pause & exit /b 1)
.venv\Scripts\python -c "import fastapi,uvicorn,requests,psutil" || (echo Run install.bat again. & pause & exit /b 1)
where ffmpeg >nul 2>nul || echo WARNING: FFmpeg not found.
curl -s -m 3 http://127.0.0.1:8188/system_stats >nul || echo WARNING: ComfyUI is not running. Start it before generating.
start "Storyreel" .venv\Scripts\python -m uvicorn app:app --host 127.0.0.1 --port 8000
timeout /t 4 >nul
curl -s -m 5 http://127.0.0.1:8000/ >nul || (echo Backend did not start. Check the Storyreel window. & pause & exit /b 1)
start http://127.0.0.1:8000
