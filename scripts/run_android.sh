#!/bin/bash

echo "LetsCook Android Device Setup"
echo "============================="

echo ""
echo "Checking Flutter doctor..."
flutter doctor

echo ""
echo "Available devices:"
flutter devices

echo ""
echo "Building and running on Android device..."
echo "Make sure your Android device is connected and USB debugging is enabled."
echo ""

read -p "Press Enter to continue..."

echo "Starting app on Android device..."
flutter run --release