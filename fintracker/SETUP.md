# FinTracker Development Guide

## ✅ Environment Setup Complete

Flutter and Android SDK have been successfully installed and configured!

### What's Installed

✅ **Flutter SDK** (v3.41.1) at `/workspaces/flutter/`  
✅ **Android SDK** at `/workspaces/android-sdk/`  
✅ **Android Emulator** named `flutter_emulator` (Pixel 5, Android 14)  
✅ **Project dependencies** installed  

---

## 🚀 Quick Start

### Option 1: Use Helper Scripts (Recommended)

```bash
# Set up environment
source setup_flutter.sh

# Start the Android emulator
./start_emulator.sh

# Wait for emulator to boot (30-60 seconds), then run the app
./run_android.sh
```

### Option 2: Manual Commands

```bash
# Set up environment
export PATH="$PATH:/workspaces/flutter/bin"
export ANDROID_HOME=/workspaces/android-sdk
export PATH=$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools

# Start emulator in background
emulator -avd flutter_emulator -no-snapshot-load &

# Wait for emulator to boot, then run
cd /workspaces/rox-ops-finance-tracker/fintracker
flutter run
```

---

## 📱 Working with the Emulator

### Start the Emulator

```bash
./start_emulator.sh
```

Or manually:
```bash
export ANDROID_HOME=/workspaces/android-sdk
$ANDROID_HOME/emulator/emulator -avd flutter_emulator &
```

### Check Emulator Status

```bash
adb devices
```

You should see something like:
```
List of devices attached
emulator-5554   device
```

### List Available AVDs

```bash
emulator -list-avds
```

### Stop the Emulator

```bash
adb emu kill
```

---

## 🛠️ Common Flutter Commands

```bash
# Set up environment (run first in each terminal session)
source setup_flutter.sh

# Check Flutter/Android status
flutter doctor

# Check for available devices
flutter devices

# Get/update dependencies
flutter pub get

# Run the app (auto-selects running device)
flutter run

# Run with hot reload enabled (default)
flutter run

# Run in release mode
flutter run --release

# Analyze code for issues
flutter analyze

# Format code
flutter format lib/

# Build release APK
flutter build apk --release

# Build app bundle
flutter build appbundle --release

# Clean build files
flutter clean
```

---

## 🎨 Development Tips

### Hot Reload

When running `flutter run`, you can:
- Press `r` to hot reload (fast refresh)
- Press `R` to hot restart (full restart)
- Press `q` to quit

### Debugging

- Add breakpoints in VS Code
- Use `print()` statements
- Check logs: `flutter logs`

### VS Code Integration

1. Open the project in VS Code
2. Press F5 or click Run > Start Debugging
3. Select the device when prompted
4. The app will build and launch automatically

---

## 📂 Project Structure

```
fintracker/
├── lib/
│   ├── main.dart                      # App entry with theme
│   ├── models/
│   │   └── transaction.dart           # Transaction model
│   ├── services/
│   │   └── database_service.dart      # SQLite database
│   └── screens/
│       ├── dashboard_screen.dart      # Main dashboard
│       ├── transactions_screen.dart   # All transactions
│       └── add_transaction_screen.dart # Add transaction
├── android/                           # Android platform files
├── ios/                               # iOS platform files (requires macOS)
├── setup_flutter.sh                   # Environment setup
├── start_emulator.sh                  # Start Android emulator
└── run_android.sh                     # Run app on Android
```

---

## 🔧 Troubleshooting

### Emulator Not Starting

```bash
# Check if emulator exists
emulator -list-avds

# Try starting with verbose output
emulator -avd flutter_emulator -verbose
```

### Flutter Can't Find Devices

```bash
# Restart ADB
adb kill-server
adb start-server

# Check devices
adb devices
flutter devices
```

### Environment Not Set

Every new terminal session needs:
```bash
source setup_flutter.sh
```

Or add to your current session:
```bash
export PATH="$PATH:/workspaces/flutter/bin"
export ANDROID_HOME=/workspaces/android-sdk
export PATH=$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools
```

### Build Errors

```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### Slow Emulator

The emulator runs without hardware acceleration in containers, so it may be slower than normal. Consider:
- Using a physical Android device via USB (requires USB passthrough)
- Building and testing on a local machine instead
- Using `flutter run --release` for better performance

---

## 🎯 Next Steps

1. **Start developing**: Edit files in `lib/` and see changes with hot reload
2. **Add features**: Modify screens, add new models, enhance the UI
3. **Test thoroughly**: Use the emulator to test all functionality
4. **Build release**: Create production APK with `flutter build apk --release`

---

## 📊 Flutter Doctor Output

Last check:
```
[✓] Flutter (Channel stable, 3.41.1)
[✓] Android toolchain (Android SDK version 34.0.0)
[✓] Connected device (1 available)
[✓] Network resources
```

---

## 💡 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Material Design 3](https://m3.material.io/)
- [SQLite for Flutter](https://pub.dev/packages/sqflite)

---

**Happy Coding! 🚀**
