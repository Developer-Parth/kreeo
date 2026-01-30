# KreoAssist - APK Build Instructions

## Method 1: Using EAS Build (FASTEST - 5 minutes) ⚡

This is the recommended method as it's fast and doesn't require local Android SDK setup.

### Steps:

1. **Install EAS CLI** (if not already installed):
```bash
npm install -g eas-cli
```

2. **Login to Expo** (create free account at expo.dev if needed):
```bash
eas login
```

3. **Configure the project**:
```bash
cd /app/frontend
eas build:configure
```

4. **Build the APK**:
```bash
eas build -p android --profile preview
```

5. **Download APK**:
   - The build will start on Expo's servers
   - You'll get a link to download the APK when it's ready (~5-10 minutes)
   - Install it directly on your Android device

**Benefits:**
- No Android SDK required
- Builds in the cloud
- Can build from any machine
- Get a direct download link

---

## Method 2: Using Expo Development Build (INSTANT TESTING)

For immediate testing without waiting for builds:

1. **Install Expo Go** on your Android device from Play Store

2. **Scan the QR code** shown in the terminal/preview

3. **The app runs instantly** on your device

**Note:** This requires active internet connection and the backend server to be accessible.

---

## Method 3: Build Locally with Android Studio (Advanced)

If you have Android SDK installed on your local machine:

1. **Prebuild the native Android project**:
```bash
cd /app/frontend
npx expo prebuild -p android
```

2. **Build the APK with Gradle**:
```bash
cd android
./gradlew assembleRelease
```

3. **Find your APK**:
```
android/app/build/outputs/apk/release/app-release.apk
```

---

## Quick Start with EAS Build (Copy-Paste Commands)

```bash
# Step 1: Login to Expo
eas login

# Step 2: Navigate to project
cd /app/frontend

# Step 3: Build APK
eas build -p android --profile preview

# Wait for build to complete and download the APK from the provided link
```

---

## What's Included in the APK

✅ KreoAssist Caregiver Monitoring App
✅ All 3 screens (Home, Alert, Event Log)
✅ Emergency alert system with demo controls
✅ High-contrast UI (Red/Yellow/Green status)
✅ Auto-refresh and pull-to-refresh
✅ MongoDB backend integration
✅ Connection status monitoring

---

## Configuration Files Created

- `eas.json` - EAS Build configuration
- `app.json` - Updated with KreoAssist branding
  - Package: com.kreoassist.app
  - App name: KreoAssist
  - Version: 1.0.0

---

## Alternative: Download Pre-exported Bundle

The JavaScript bundle has been exported to `/app/dist` directory. This can be used with:
- Custom React Native shell app
- Expo Development Client
- Over-the-air (OTA) updates

**Bundle size:** 5.9 MB
**Location:** `/app/dist`

---

## Troubleshooting

**Error: "Not authenticated"**
- Run `eas login` and enter your Expo credentials
- Create free account at https://expo.dev if needed

**Error: "Android SDK not found"**
- Use Method 1 (EAS Build) instead
- Or install Android Studio with SDK on your local machine

**Want to test immediately?**
- Use Expo Go app and scan the QR code
- No build required for instant testing

---

## Support

For more information:
- Expo documentation: https://docs.expo.dev/build/setup/
- EAS Build: https://docs.expo.dev/build/introduction/
