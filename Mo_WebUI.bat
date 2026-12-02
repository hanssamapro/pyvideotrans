@echo off
cd /d "%~dp0"
set "PYVIDEOTRANS_LANG=vi_VN"
if not exist "%~dp0.venv\Scripts\python.exe" (
  echo Chua co .venv, dang chay uv sync de cai moi truong lan dau...
  uv sync --no-dev
)
if exist "%~dp0.venv\Scripts\python.exe" (
  "%~dp0.venv\Scripts\python.exe" "%~dp0webui.py"
) else (
  uv run webui.py
)
pause
