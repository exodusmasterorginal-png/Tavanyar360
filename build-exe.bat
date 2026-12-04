@echo off
setlocal
cd /d "%~dp0"
echo Tavan-Yar 360 - EXE Builder
echo [1/3] npm install...
call npm install
if errorlevel 1 ( echo FAILED & pause & exit /b 1 )
echo [2/3] Next.js desktop static export...
call npm run build:desktop
if errorlevel 1 ( echo FAILED & pause & exit /b 1 )
echo [3/3] electron-builder...
call npx electron-builder --config electron-builder.yml --win --x64
if errorlevel 1 ( echo FAILED & pause & exit /b 1 )
echo Done. Output: dist-exe\TavanYar360-Setup.exe
pause
