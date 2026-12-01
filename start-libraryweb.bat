@echo off
chcp 65001 >nul
title LibraryWeb - Tomcat (port 8080)

set "PROJECT_DIR=%~dp0"
if "%PROJECT_DIR:~-1%"=="\" set "PROJECT_DIR=%PROJECT_DIR:~0,-1%"

if not defined JAVA_HOME for /f "delims=" %%I in ('where java.exe 2^>nul') do if not defined JAVA_BIN_DIR set "JAVA_BIN_DIR=%%~dpI"
if defined JAVA_BIN_DIR set "JAVA_HOME=%JAVA_BIN_DIR:~0,-4%"
if defined JAVA_HOME if "%JAVA_HOME:~-1%"=="\" set "JAVA_HOME=%JAVA_HOME:~0,-1%"
if not defined JAVA_HOME if exist "D:\java\JDK\bin\java.exe" set "JAVA_HOME=D:\java\JDK"
if not defined JAVA_HOME (
    echo [ERROR] JAVA_HOME is not set and java.exe was not found in PATH.
    echo Please set JAVA_HOME environment variable first.
    pause
    exit /b 1
)

cd /d "%PROJECT_DIR%"
if errorlevel 1 (
    echo [ERROR] Cannot enter project directory: %PROJECT_DIR%
    pause
    exit /b 1
)

echo ==================================================
echo   LibraryWeb auto start
echo   Project  : %PROJECT_DIR%
echo   JAVA_HOME: %JAVA_HOME%
echo   URL      : http://localhost:8080/login.html
echo ==================================================
echo.

netstat -ano | findstr /r /c:":8080 .*LISTENING" >nul 2>&1
if not errorlevel 1 (
    echo [WARNING] Port 8080 is already in use.
    echo Another Tomcat instance may already be running.
    echo Open http://localhost:8080/login.html to check it first.
    echo.
    choice /c YN /m "Stop the existing instance and restart"
    if errorlevel 2 (
        echo [INFO] Aborted. Existing service left untouched.
        pause
        exit /b 0
    )
    for /f "tokens=5" %%P in ('netstat -ano ^| findstr /r /c:":8080 .*LISTENING"') do taskkill /f /pid %%P >nul 2>&1
    timeout /t 3 >nul
    echo [INFO] Existing instance stopped.
    echo.
)

call mvn package cargo:run

echo.
echo [LibraryWeb] Tomcat has stopped.
pause >nul