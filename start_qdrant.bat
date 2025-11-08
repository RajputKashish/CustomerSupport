@echo off
echo ========================================
echo Starting Qdrant Vector Database
echo ========================================
echo.

REM Check if Docker is available
docker --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker is not installed or not in PATH
    echo.
    echo Please install Docker Desktop from:
    echo https://www.docker.com/products/docker-desktop/
    echo.
    echo After installing Docker Desktop:
    echo 1. Start Docker Desktop
    echo 2. Wait for it to fully start
    echo 3. Run this script again
    echo.
    pause
    exit /b 1
)

echo Docker is installed. Checking if Qdrant is already running...
docker ps | findstr qdrant >nul 2>&1
if not errorlevel 1 (
    echo Qdrant is already running!
    echo.
    echo Qdrant is available at: http://localhost:6333
    echo You can now use memory features in the app.
    echo.
    pause
    exit /b 0
)

echo Starting Qdrant container...
docker run -d -p 6333:6333 -p 6334:6334 --name qdrant qdrant/qdrant

if errorlevel 1 (
    echo.
    echo Checking if container already exists...
    docker start qdrant >nul 2>&1
    if errorlevel 1 (
        echo ERROR: Failed to start Qdrant
        echo Please check Docker Desktop is running
        pause
        exit /b 1
    )
)

echo.
echo ========================================
echo Qdrant started successfully!
echo ========================================
echo.
echo Qdrant is now running at:
echo   - API: http://localhost:6333
echo   - Dashboard: http://localhost:6333/dashboard
echo.
echo You can now restart your Streamlit app
echo to enable memory features.
echo.
echo To stop Qdrant later, run: docker stop qdrant
echo.
pause

