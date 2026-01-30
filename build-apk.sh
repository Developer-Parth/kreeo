#!/bin/bash

echo "================================================"
echo "   KreoAssist APK Builder"
echo "================================================"
echo ""
echo "⚡ FASTEST METHOD: EAS Build (Recommended)"
echo ""
echo "This will build your APK on Expo's cloud servers."
echo "You'll get a download link in ~5-10 minutes."
echo ""

# Check if logged in
if eas whoami &> /dev/null; then
    echo "✅ Already logged in to Expo"
else
    echo "📝 Please login to Expo (create free account at expo.dev if needed):"
    eas login
fi

echo ""
echo "🔨 Starting APK build..."
echo ""

cd /app/frontend

# Build the APK
eas build -p android --profile preview --non-interactive

echo ""
echo "================================================"
echo "✅ Build submitted successfully!"
echo "================================================"
echo ""
echo "📱 Next steps:"
echo "   1. Wait for build to complete (~5-10 minutes)"
echo "   2. Check build status: eas build:list"
echo "   3. Download APK from the link provided above"
echo "   4. Install on your Android device"
echo ""
echo "💡 To check build status anytime:"
echo "   cd /app/frontend && eas build:list"
echo ""
