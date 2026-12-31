@echo off
%SystemRoot%\System32\chcp.com 65001 >nul
cd /d "%~dp0"
if not exist config.json copy codigo\config.exemplo.json config.json >nul
echo Preparando a instalacao. Pode levar alguns minutos.
if not exist .ferramenta\Scripts\python.exe py -m venv .ferramenta
if errorlevel 1 goto erro
.ferramenta\Scripts\python -m pip install --disable-pip-version-check -q uv
if errorlevel 1 goto erro
echo Baixando o Python 3.12 so para o coach...
.ferramenta\Scripts\uv venv --clear --managed-python --python 3.12 .venv
if errorlevel 1 goto erro
.ferramenta\Scripts\uv pip install --python .venv\Scripts\python.exe -r codigo\requirements.txt
if errorlevel 1 goto erro
.venv\Scripts\python -c "import requests, comtypes, vosk, sounddevice, numpy, piper_tts, customtkinter, PIL"
if errorlevel 1 goto erro
echo.
echo INSTALACAO CONCLUIDA. Abra o Coach.exe
if not "%1"=="menu" pause
exit /b 0
:erro
echo.
echo A INSTALACAO FALHOU. Mande uma foto desta janela no chat.
pause
exit /b 1
