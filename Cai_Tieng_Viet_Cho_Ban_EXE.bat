@echo off
setlocal
set "TARGET=%~1"
if "%TARGET%"=="" (
  set /p "TARGET=Nhap duong dan thu muc pyVideoTrans da giai nen (vd D:\pyVideoTrans): "
)
if not exist "%TARGET%\videotrans" (
  echo [LOI] Khong tim thay thu muc videotrans trong "%TARGET%".
  pause
  exit /b 1
)
copy /Y "%~dp0videotrans\language\vi_VN.json" "%TARGET%\videotrans\language\vi_VN.json"
if exist "%TARGET%\videotrans\webui_languages" (
  copy /Y "%~dp0videotrans\webui_languages\vi_VN.json" "%TARGET%\videotrans\webui_languages\vi_VN.json"
)
python -c "import json, pathlib; p = pathlib.Path(r'%TARGET%\videotrans\cfg.json'); d = json.loads(p.read_text(encoding='utf-8')) if p.exists() else {}; d['lang'] = 'vi_VN'; p.write_text(json.dumps(d, ensure_ascii=False, indent=2), encoding='utf-8'); print('Da cai tieng Viet mac dinh (lang=vi_VN) vao cfg.json')"
echo Xong! Bay gio ban mo sp.exe la giao dien tu dong la Tieng Viet.
pause
