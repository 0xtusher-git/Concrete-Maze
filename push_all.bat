@echo off

:: Auto‑stage all changes
git add -A

:: Create a timestamped commit message
for /f "tokens=1-3 delims=/ " %%a in ("%date%") do set DATE=%%c-%%a-%%b
set TIME=%time:~0,8%
set MSG=Auto commit %DATE% %TIME%

:: Commit (skip if nothing to commit)
git diff-index --quiet HEAD || git commit -m "%MSG%"

:: Push to the main branch
git push origin main

:: End of script
exit /b 0
