# 🔧 VS Code Android Emulator Error - SOLUTION

## The Error You're Seeing

```
Error fetching your Android emulators! Make sure your path is correct. 
Try running this command: ~/Library/Android/sdk/emulator/emulator -list-avds
```

## Why This Happens

VS Code's Flutter/Dart extension caches environment paths and doesn't automatically detect the newly installed Android SDK. It's still looking at default paths (like the macOS path shown in the error).

---

## ✅ SOLUTION: Reload VS Code

### Method 1: Quick Reload (Recommended)

1. **Press**: `Ctrl+Shift+P` (Windows/Linux) or `Cmd+Shift+P` (Mac)
2. **Type**: `Developer: Reload Window`
3. **Press**: Enter

Wait 10 seconds for VS Code to reload, then try again!

### Method 2: Complete Restart

1. Close VS Code completely
2. Reopen VS Code
3. Navigate to your project folder

---

## 🎯 After Reloading

Once VS Code reloads, the Flutter extension will detect:

1. ✅ Android SDK at `/workspaces/android-sdk`
2. ✅ Your emulator: `flutter_emulator`
3. ✅ Proper paths from `.vscode/settings.json`

### Test It Works

**Option A: Use VS Code UI**
1. Click the device selector in the bottom-right corner
2. You should now see "flutter_emulator" in the list
3. Select it and press F5 to run

**Option B: Check in Terminal**
```bash
source setup_flutter.sh
flutter emulators
```

Should show:
```
1 available emulator:
flutter_emulator • flutter emulator • Google • android
```

---

## 🚀 Alternative: Use Terminal Commands

If you prefer not to use VS Code's emulator picker:

### Start Emulator Manually
```bash
# In terminal:
source setup_flutter.sh
./start_emulator.sh
```

### Run App from Terminal
```bash
# After emulator boots (30-60 seconds):
./run_android.sh
```

This bypasses VS Code's emulator detection entirely!

---

## 🔍 Verify Configuration Files

The following files were created to configure VS Code:

### `.vscode/settings.json`
```json
{
  "dart.flutterSdkPath": "/workspaces/flutter",
  "dart.env": {
    "ANDROID_HOME": "/workspaces/android-sdk",
    "ANDROID_SDK_ROOT": "/workspaces/android-sdk"
  },
  "terminal.integrated.env.linux": {
    "ANDROID_HOME": "/workspaces/android-sdk",
    "ANDROID_SDK_ROOT": "/workspaces/android-sdk"
  }
}
```

### `.vscode/launch.json`
```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Flutter (Debug)",
      "type": "dart",
      "request": "launch",
      "program": "lib/main.dart",
      "env": {
        "ANDROID_HOME": "/workspaces/android-sdk"
      }
    }
  ]
}
```

---

## 🆘 Still Not Working?

### Step 1: Run Reload Script
```bash
./reload_vscode_config.sh
```

Then **Reload Window** in VS Code.

### Step 2: Check Flutter Recognizes Emulator
```bash
source setup_flutter.sh
flutter doctor -v
```

Look for:
```
[✓] Android toolchain - develop for Android devices (Android SDK version 34.0.0)
    • Android SDK at /workspaces/android-sdk
```

### Step 3: Manual Emulator Launch via Flutter
```bash
source setup_flutter.sh
flutter emulators --launch flutter_emulator
```

Wait for emulator to boot, then:
```bash
flutter run
```

### Step 4: Check Dart Extension is Active
1. Press `Ctrl+Shift+P`
2. Type: `Dart: Capture Logs`
3. Look for "Android SDK" path in logs
4. Should show `/workspaces/android-sdk` not `~/Library/Android/sdk`

---

## 📱 Direct Device/Emulator Access

### Launch Emulator (Flutter Method)
```bash
source setup_flutter.sh
flutter emulators --launch flutter_emulator
```

### Launch Emulator (Android Method)
```bash
source setup_flutter.sh
emulator -avd flutter_emulator -no-snapshot-load -no-audio &
```

### Check Running Devices
```bash
adb devices
```

### Run App on Any Device
```bash
flutter run
```

---

## 🎯 Quick Fix Command

Run everything in one go:
```bash
source setup_flutter.sh && ./reload_vscode_config.sh
```

Then **reload VS Code window** (`Ctrl+Shift+P` → "Reload Window").

---

## 💡 Why Terminal Method Always Works

The terminal scripts (`./start_emulator.sh` and `./run_android.sh`) set environment variables directly in the shell, so they bypass VS Code's cached paths entirely.

**This is the most reliable method** if VS Code continues having issues.

---

## ✅ Summary

1. **The error is about cached paths in VS Code**
2. **Solution: Reload VS Code window** (`Ctrl+Shift+P` → "Reload Window")
3. **Alternative: Use terminal commands** (`./start_emulator.sh` then `./run_android.sh`)
4. **Configuration files created** in `.vscode/` folder
5. **Everything works from terminal** - Android SDK is properly installed

---

## 🚀 Recommended Workflow

Moving forward, use this workflow:

```bash
# Terminal 1: Start emulator
source setup_flutter.sh
./start_emulator.sh

# Wait 30-60 seconds...

# Terminal 2: Run app
source setup_flutter.sh
flutter run
```

Or just use VS Code:
1. Reload VS Code once: `Ctrl+Shift+P` → "Reload Window"
2. Press F5
3. Select flutter_emulator
4. Done!

---

**The Android SDK is correctly installed. You just need VS Code to recognize it by reloading! 🎉**
