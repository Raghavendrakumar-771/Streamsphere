@echo off
echo Starting StreamSphere Backend Server...
cd /d "D:\FSAD\StreamSphere\streamsphere-backend"
echo Current directory: %cd%
echo.
echo Starting Spring Boot application on port 8081...
"D:\apache-maven-3.9.9\bin\mvn.cmd" spring-boot:run
pause