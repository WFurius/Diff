@echo off
rem Conserto e abertura pelo Coach.exe
cd /d "%~dp0.."
if not exist .venv\Scripts\pythonw.exe goto instalar
.venv\Scripts\python -c "import customtkinter, piper_tts, PIL" 2>nul
if not errorlevel 1 goto abrir
echo Atualizando o coach, leva poucos segundos...
.ferramenta\Scripts\uv pip install --python .venv\Scripts\python.exe -r codigo\requirements.txt
if not errorlevel 1 goto abrir
:instalar
call instalar.bat menu
if errorlevel 1 exit /b 1
:abrir
start "" .venv\Scripts\pythonw.exe codigo\abrir.py
