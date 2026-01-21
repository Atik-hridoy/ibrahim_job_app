@echo off
echo Pushing to origin (your repo)...
git push origin main
if %errorlevel% neq 0 (
    echo Failed to push to origin
    exit /b %errorlevel%
)

echo.
echo Pushing to client repo...
git push client main
if %errorlevel% neq 0 (
    echo Failed to push to client
    exit /b %errorlevel%
)

echo.
echo Successfully pushed to both repositories!
