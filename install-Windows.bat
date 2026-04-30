@echo off
chcp 65001 > nul
setlocal

echo ============================================================
echo   Claude Code Setup ^(Windows^)  -  k2-toolbox
echo ============================================================
echo.
echo This installer will:
echo   1. Download and install Claude Code via the official installer
echo   2. Create %%USERPROFILE%%\.claude\skills\ for your Skill library
echo.
echo Press Ctrl+C to abort, or
pause

echo.
echo [1/2] Running official Claude Code installer...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { irm https://claude.ai/install.ps1 ^| iex } catch { Write-Host 'Installer failed:' $_.Exception.Message -ForegroundColor Red; exit 1 }"
if errorlevel 1 (
  echo.
  echo Installation FAILED. See manual\05_troubleshooting.md
  pause
  exit /b 1
)

echo.
echo [2/2] Preparing %%USERPROFILE%%\.claude\skills\ ...
if not exist "%USERPROFILE%\.claude\skills" (
  mkdir "%USERPROFILE%\.claude\skills"
  echo   Created: %USERPROFILE%\.claude\skills
) else (
  echo   Already exists: %USERPROFILE%\.claude\skills
)

echo.
echo ============================================================
echo   DONE.
echo ============================================================
echo.
echo Next steps:
echo   1. Close this window
echo   2. Open a NEW Command Prompt or PowerShell
echo   3. Run:  claude
echo   4. Sign in to your Anthropic account when prompted
echo.
echo See manual\03_first_run.md for the first-run flow.
echo.
pause
endlocal
