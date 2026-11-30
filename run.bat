@echo off
setlocal
cd /d "%~dp0"

rem use the data (templates, umabot.db) from the built exe's folder if it exists, else from this folder
if exist "%~dp0dist\templates" (
    set "UMABOT_HOME=%~dp0dist"
) else if exist "%~dp0dist\umabot\templates" (
    set "UMABOT_HOME=%~dp0dist\umabot"
)
if defined UMABOT_HOME echo Using templates and settings from: %UMABOT_HOME%

uv run python umabotQT.py
if errorlevel 1 pause
