#!/bin/bash

echo "Setting up Serverpod backend for LetsCook..."

# Check if Docker is running
if ! docker info >/dev/null 2>&1; then
    echo "Error: Docker is not running. Please start Docker first."
    exit 1
fi

# Create backend directory if it doesn't exist
if [ ! -d "letscook_server" ]; then
    echo "Creating Serverpod project..."
    dart pub global activate serverpod_cli
    serverpod create letscook_server
    cd letscook_server
else
    echo "Backend directory already exists, entering..."
    cd letscook_server
fi

# Start the backend services
echo "Starting PostgreSQL and Redis with Docker..."
docker-compose up -d

# Wait for services to be ready
echo "Waiting for services to start..."
sleep 10

# Generate database tables
echo "Setting up database..."
dart bin/main.dart --create-database

echo ""
echo "✅ Serverpod backend setup complete!"
echo ""
echo "Backend will be available at: http://localhost:8080"
echo "Database: PostgreSQL on localhost:5432"
echo "Redis: localhost:6379"
echo ""
echo "To start the server: dart bin/main.dart"
echo ""