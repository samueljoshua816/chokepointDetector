@echo off
cd /d "%~dp0.."

REM only update on main 
for /f %%b in ('git rev-parse --abbrev-ref HEAD') do set BRANCH=%%b
if not "%BRANCH%"=="main" (
    echo Record Update Skipped.
    exit /b 1
)

git pull
python scripts\recordAccess.py || exit /b 1
python scripts\recordFilter.py || exit /b 1

git add data/
REM If nothing changes, nothing gets commited
git diff --cached --quiet && exit /b 0

for /f "delims=" %%t in ('powershell -NoProfile -Command "Get-Date -Format 'yyyy-MM-dd hh:mm tt'"') do set TS=%%t
git commit -m "Record data update via scheduled task (%TS% ET)"
git push