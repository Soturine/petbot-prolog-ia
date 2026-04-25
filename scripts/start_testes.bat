REM Atalho para rodar os testes usando o script principal.
@echo off
setlocal
cd /d "%~dp0"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0run_swipl.ps1" testes
exit /b %ERRORLEVEL%
