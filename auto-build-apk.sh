#!/bin/bash

echo "================================================"
echo "   KreoAssist APK Builder - Quick Start"
echo "================================================"
echo ""
echo "🔐 Logging in to Expo with your credentials..."
echo ""

cd /app/frontend

# Method 1: Try with environment variable
export EXPO_TOKEN=""
export EXPO_NO_TELEMETRY=1

# Create a login script
cat > /tmp/eas_login.sh << 'EOFSCRIPT'
#!/bin/bash
cd /app/frontend
printf "parththukral876@gmail.com\nItsSecret@9205\n" | eas login
EOFSCRIPT

chmod +x /tmp/eas_login.sh

# Try to login
bash -i /tmp/eas_login.sh

# Check if logged in
if eas whoami &> /dev/null; then
    echo "✅ Successfully logged in!"
    echo ""
    echo "🔨 Starting APK build..."
    echo ""
    
    # Configure EAS if not already done
    if [ ! -f "eas.json" ]; then
        echo "Configuring EAS Build..."
        eas build:configure -p android
    fi
    
    # Start the build
    eas build -p android --profile preview --non-interactive
    
    echo ""
    echo "================================================"
    echo "✅ Build submitted successfully!"
    echo "================================================"
    echo ""
    echo "📱 Your APK will be ready in 5-10 minutes"
    echo ""
    echo "To check build status:"
    echo "   eas build:list"
    echo ""
else
    echo "❌ Login failed. Please login manually:"
    echo ""
    echo "   cd /app/frontend"
    echo "   eas login"
    echo ""
    echo "Then run the build:"
    echo "   eas build -p android --profile preview"
    echo ""
fi
