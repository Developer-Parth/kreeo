#!/bin/bash

echo "================================================"
echo "   Initializing EAS Project for KreoAssist"
echo "================================================"
echo ""

cd /app/frontend

# Step 1: Initialize EAS project
echo "Step 1: Configuring EAS Build..."
eas build:configure

echo ""
echo "Step 2: Building APK..."
eas build -p android --profile preview

echo ""
echo "================================================"
echo "Build started! Check the output above for the"
echo "download link when build completes."
echo "================================================"
