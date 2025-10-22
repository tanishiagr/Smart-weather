@echo off
echo Compiling Smart Weather Dashboard...
echo.

REM Create classes directory
if not exist "classes" mkdir classes

REM Compile all Java files
javac -d classes -cp "lib/*" src/main/java/model/*.java src/main/java/db/*.java src/main/java/service/*.java src/main/java/controller/*.java src/main/java/view/*.java

if %errorlevel% neq 0 (
    echo Error: Compilation failed
    pause
    exit /b 1
)

echo Compilation successful!
echo.
echo To run the application:
echo java -cp "classes;lib/*" view.WeatherDashboard
echo.
pause
