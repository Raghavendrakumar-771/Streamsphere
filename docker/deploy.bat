@echo off
REM StreamSphere Docker Deployment Script for Windows

echo 🚀 StreamSphere Docker Deployment Script
echo =========================================

REM Check if Docker is installed
docker --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Docker is not installed. Please install Docker Desktop first.
    pause
    exit /b 1
)

REM Check if Docker Compose is installed
docker-compose --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Docker Compose is not installed. Please install Docker Compose first.
    pause
    exit /b 1
)

REM Navigate to docker directory
cd /d "%~dp0"

echo 📁 Current directory: %cd%

:menu
echo.
echo Choose an option:
echo 1^) 🏗️  Build and start all services
echo 2^) 🚀 Start existing containers
echo 3^) ⏹️  Stop all services
echo 4^) 🔄 Restart all services
echo 5^) 📊 Show container status
echo 6^) 📋 Show logs
echo 7^) 🧹 Clean up (remove containers, volumes, images)
echo 8^) 🛠️  Start with database tools (Adminer)
echo 9^) 📈 Monitor resources
echo 0^) ❌ Exit

set /p choice="Enter your choice: "

if "%choice%"=="1" goto build_and_start
if "%choice%"=="2" goto start_services
if "%choice%"=="3" goto stop_services
if "%choice%"=="4" goto restart_services
if "%choice%"=="5" goto show_status
if "%choice%"=="6" goto show_logs
if "%choice%"=="7" goto cleanup
if "%choice%"=="8" goto start_with_tools
if "%choice%"=="9" goto monitor_resources
if "%choice%"=="0" goto exit

echo ❌ Invalid option. Please try again.
goto menu

:build_and_start
echo 🏗️ Building and starting StreamSphere services...
docker-compose down --remove-orphans
docker-compose build --no-cache
docker-compose up -d
call :show_status
goto menu

:start_services
echo 🚀 Starting StreamSphere services...
docker-compose up -d
call :show_status
goto menu

:stop_services
echo ⏹️ Stopping StreamSphere services...
docker-compose down
goto menu

:restart_services
echo 🔄 Restarting StreamSphere services...
docker-compose restart
call :show_status
goto menu

:show_status
echo 📊 Container Status:
docker-compose ps
echo.
echo 🌐 Access URLs:
echo    Frontend: http://localhost:3000
echo    Backend API: http://localhost:8081
echo    Database: localhost:5432
echo    Adminer (if enabled): http://localhost:8080
goto :eof

:show_logs
echo 📋 Recent logs:
docker-compose logs --tail=50 -f
goto menu

:cleanup
echo 🧹 Cleaning up Docker resources...
set /p confirm="This will remove all containers, volumes, and images. Continue? (y/N): "
if /i "%confirm%"=="y" (
    docker-compose down -v --rmi all --remove-orphans
    docker system prune -f
    echo ✅ Cleanup completed!
) else (
    echo ❌ Cleanup cancelled.
)
goto menu

:start_with_tools
echo 🛠️ Starting StreamSphere with database tools...
docker-compose --profile tools up -d
call :show_status
goto menu

:monitor_resources
echo 📈 Monitoring resources (Press Ctrl+C to stop):
docker stats
goto menu

:exit
echo 👋 Goodbye!
pause
exit /b 0