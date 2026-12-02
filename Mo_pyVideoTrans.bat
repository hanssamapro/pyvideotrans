@echo off
cd /d "%~dp0"
if not exist "%~dp0.venv\Scripts\pythonw.exe" (
  echo Chua co .venv, dang chay uv sync de cai moi truong lan dau...
  uv sync --no-dev
)
if exist "%~dp0.venv\Scripts\pythonw.exe" (
  start "" "%~dp0.venv\Scripts\pythonw.exe" "%~dp0sp.py"
) else (
  uv run sp.py
)
