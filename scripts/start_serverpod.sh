#!/bin/bash

echo "Starting LetsCook Serverpod Server..."
echo

echo "Step 1: Navigating to server directory..."
cd "$(dirname "$0")/../letscook_server/letscook_server_server"

echo "Step 2: Starting database services with Docker..."
docker-compose up -d postgres redis

echo "Step 3: Waiting for database to be ready..."
sleep 10

echo "Step 4: Installing dependencies..."
dart pub get

echo "Step 5: Applying database migrations..."
dart bin/main.dart --apply-migrations

echo "Step 6: Starting the Serverpod server..."
echo
echo "Server will start on:"
echo "- API Server: http://localhost:8080"
echo "- Insights Server: http://localhost:8081"  
echo "- Web Server: http://localhost:8082"
echo
echo "Press Ctrl+C to stop the server"
echo

dart bin/main.dart