@echo off
echo Starting Online Exam Portal...
echo.

echo Checking if MongoDB is running...
tasklist /FI "IMAGENAME eq mongod.exe" 2>NUL | find /I /N "mongod.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo MongoDB is running
) else (
    echo WARNING: MongoDB is not running!
    echo Please start MongoDB first with: mongod
    echo.
)

echo Starting Backend Server...
start cmd /k "cd server && npm start"

timeout /t 3 /nobreak >nul

echo Starting Frontend Client...
start cmd /k "cd client && npm run dev"

echo.
echo Both servers are starting...
echo Backend: http://localhost:5000
echo Frontend: http://localhost:5173
echo.
pause
