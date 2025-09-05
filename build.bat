@echo off
REM Build script for Windows using g++
REM Assumes MinGW is installed and g++ is in PATH

set SRC=src\main.cpp src\greeter.cpp
set OUT=hello.exe

g++ %SRC% -o %OUT%
if %errorlevel% neq 0 (
    echo Build failed!
    exit /b %errorlevel%
)
echo Build succeeded. Run: %OUT%