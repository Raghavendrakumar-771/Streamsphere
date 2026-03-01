@echo off
echo Starting StreamSphere Full Stack Application...
echo.
echo Starting Backend...
start cmd /k "cd /d d:\FSAD\StreamSphere\streamsphere-backend && ./mvnw spring-boot:run"
echo.
echo Waiting 10 seconds for backend to start...
timeout /t 10 /nobreak >nul
echo.
echo Starting Frontend...
start cmd /k "cd /d d:\FSAD\StreamSphere\streamsphere-frontend && npm install && npm run dev"
echo.
echo Both services are starting...
echo Backend: http://localhost:8080
echo Frontend: http://localhost:5173
echo.
pause