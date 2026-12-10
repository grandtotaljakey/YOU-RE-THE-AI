@echo off
cd /d "%~dp0"
where py >nul 2>&1
if not errorlevel 1 (
  py -3 game.py
) else (
  where python >nul 2>&1
  if errorlevel 1 (
    echo Install Python 3.10 or newer from python.org first.
  ) else (
    python game.py
  )
)
pause
