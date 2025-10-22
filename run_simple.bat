@echo off
echo Starting Smart Weather Dashboard (Simple Version)...
echo.

REM Check if Java is installed
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Java is not installed or not in PATH
    echo Please install Java 17 or higher
    pause
    exit /b 1
)

REM Create classes directory if it doesn't exist
if not exist "classes" mkdir classes

REM Compile the application
echo Compiling application...
javac -d classes src/main/java/model/*.java src/main/java/db/*.java src/main/java/service/*.java src/main/java/controller/*.java src/main/java/view/*.java

if %errorlevel% neq 0 (
    echo Error: Compilation failed
    echo Note: This version uses mock database connection
    echo For full functionality, please set up MySQL database
    pause
    exit /b 1
)

echo Compilation successful!
echo.
echo Starting application...
echo Note: Database features will be disabled without MySQL setup
echo.

java -cp classes view.WeatherDashboard

pause
