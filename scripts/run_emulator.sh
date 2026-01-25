#!/bin/bash

echo "LetsCook - Android Emulator Launch"
echo "==================================="

echo ""
echo "Step 1: Launching Android Emulator..."
flutter emulators --launch Medium_Phone_API_36.1

echo ""
echo "Step 2: Waiting for emulator to boot up..."
echo "This may take 1-2 minutes for first launch..."
sleep 30

echo ""
echo "Step 3: Checking device status..."
flutter devices

echo ""
echo "Step 4: Running LetsCook app on emulator..."
echo "Building and installing app..."
flutter run --release