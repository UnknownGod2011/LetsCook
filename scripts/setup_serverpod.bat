@echo off
echo Setting up Serverpod backend for LetsCook...

REM Check if Docker is running
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Docker is not running. Please start Docker Desktop first.
    pause
    exit /b 1
)

REM Create backend directory if it doesn't exist
if not exist "letscook_server" (
    echo Creating Serverpod project...
    dart pub global activate serverpod_cli
    serverpod create letscook_server
    cd letscook_server
) else (
    echo Backend directory already exists, entering...
    cd letscook_server
)

REM Start the backend services
echo Starting PostgreSQL and Redis with Docker...
docker-compose up -d

REM Wait for services to be ready
echo Waiting for services to start...
timeout /t 10 /nobreak >nul

REM Generate database tables
echo Setting up database...
dart bin/main.dart --create-database

echo.
echo ✅ Serverpod backend setup complete!
echo.
echo Backend will be available at: http://localhost:8080
echo Database: PostgreSQL on localhost:5432
echo Redis: localhost:6379
echo.
echo To start the server: dart bin/main.dart
echo.
pause