@echo off
setlocal enabledelayedexpansion
rem Dark Amber (No-Blue) theme installer for Windows.
rem Copies the extension into every detected VS Code variant's extensions folder.
rem No dependencies required (no vsce / npm).

set "EXT_ID=aneta.dark-amber-theme-1.0.0"
set "SRC_DIR=%~dp0"
if "%SRC_DIR:~-1%"=="\" set "SRC_DIR=%SRC_DIR:~0,-1%"

echo Dark Amber (No-Blue) -- installer
echo Source: %SRC_DIR%
echo.

set /a installed=0

call :install "%USERPROFILE%\.vscode\extensions" 1
call :install "%USERPROFILE%\.vscode-insiders\extensions" 0
call :install "%USERPROFILE%\.vscode-oss\extensions" 0

echo.
if %installed%==0 (
  echo No VS Code installation detected. Nothing was installed.
  exit /b 1
)

echo.
echo Done. To activate:
echo   1. Fully restart VS Code (or run "Developer: Reload Window").
echo   2. Open the Command Palette (Ctrl+Shift+P) and run
echo      "Preferences: Color Theme".
echo   3. Choose "Dark Amber (No-Blue)", "Dark Ember (No-Blue)" or
echo      "Dark Ember Deep (No-Blue)".
echo.
exit /b 0

:install
rem %~1 = extensions base dir, %~2 = force-create (1 = create even if parent missing)
set "BASE=%~1"
for %%I in ("%BASE%\..") do set "PARENT=%%~fI"
if not "%~2"=="1" if not exist "%PARENT%" goto :eof

set "TARGET=%BASE%\%EXT_ID%"
if not exist "%TARGET%\themes" mkdir "%TARGET%\themes"
copy /y "%SRC_DIR%\package.json" "%TARGET%\package.json" >nul
copy /y "%SRC_DIR%\themes\dark-amber-color-theme.json" "%TARGET%\themes\dark-amber-color-theme.json" >nul
copy /y "%SRC_DIR%\themes\dark-ember-color-theme.json" "%TARGET%\themes\dark-ember-color-theme.json" >nul
copy /y "%SRC_DIR%\themes\dark-ember-deep-color-theme.json" "%TARGET%\themes\dark-ember-deep-color-theme.json" >nul
if exist "%SRC_DIR%\README.md" copy /y "%SRC_DIR%\README.md" "%TARGET%\README.md" >nul
rem Copying over existing files leaves the folder's own mtime untouched, and
rem VS Code may key its cached manifest on that. Adding then removing a marker
rem bumps the directory timestamp so an added theme is actually noticed.
copy /y nul "%TARGET%\.stamp" >nul
del /q "%TARGET%\.stamp" >nul
echo   installed -^> %TARGET%
set /a installed+=1
goto :eof
