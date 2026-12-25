@echo off
cd /d "%~dp0"
where python >nul 2>nul || (echo Install Python 3.10+ from python.org and tick "Add to PATH". & pause & exit /b 1)
python -m venv .venv || (pause & exit /b 1)
.venv\Scripts\python -m pip install -r requirements.txt || (pause & exit /b 1)
where ffmpeg >nul 2>nul || winget install --id Gyan.FFmpeg -e
echo Done. Close this window, then run start.bat. See README.md for ComfyUI and models.
pause
