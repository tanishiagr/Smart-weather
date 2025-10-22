@echo off
echo ========================================
echo Smart Weather Dashboard - Test Script
echo ========================================
echo.

echo Testing application compilation and execution...
echo.

REM Check if Java is installed
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java is not installed or not in PATH
    echo Please install Java 17 or higher
    pause
    exit /b 1
)

echo [INFO] Java version check passed
echo.

REM Create classes directory if it doesn't exist
if not exist "classes" mkdir classes

REM Compile the application
echo [INFO] Compiling application...
javac -d classes src/main/java/model/*.java src/main/java/db/*.java src/main/java/service/*.java src/main/java/controller/*.java src/main/java/view/*.java

if %errorlevel% neq 0 (
    echo [ERROR] Compilation failed
    pause
    exit /b 1
)

echo [SUCCESS] Compilation completed successfully!
echo.

echo ========================================
echo Application Test Instructions
echo ========================================
echo.
echo The Smart Weather Dashboard will now start.
echo Please test the following features:
echo.
echo 1. HOME TAB:
echo    - Search for cities: Chennai, Delhi, Mumbai, Bangalore
echo    - Verify weather data displays correctly
echo    - Check that weather icons appear
echo    - Verify temperature, humidity, wind speed, precipitation
echo.
echo 2. FORECAST TAB:
echo    - After searching a city, switch to Forecast tab
echo    - Check 24-Hour Forecast table
echo    - Check 10-Day Forecast table
echo    - Verify data is populated correctly
echo.
echo 3. HISTORY TAB:
echo    - Switch to History tab
echo    - Verify that searched cities appear in the table
echo    - Test Refresh button
echo    - Test Clear History button (optional)
echo.
echo 4. SOS TAB:
echo    - Test Emergency Alert button
echo    - Test Test Alert System button
echo    - Check alert log functionality
echo.
echo 5. DATABASE VERIFICATION:
echo    - Each weather search should save to database
echo    - History tab should show all previous searches
echo    - Data should persist between application restarts
echo.
echo ========================================
echo Starting Application...
echo ========================================
echo.

REM Start the application
java -cp classes view.WeatherDashboard

echo.
echo ========================================
echo Test Completed
echo ========================================
echo.
echo If you encountered any issues:
echo 1. Check console output for error messages
echo 2. Verify MySQL database is running (for full functionality)
echo 3. Check database credentials in DatabaseConnection.java
echo.
pause
