REM Atalho para iniciar o PetBot chamando o script principal.
@echo off
setlocal
cd /d "%~dp0"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0run_swipl.ps1" petbot
exit /b %ERRORLEVEL%
