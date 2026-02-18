# FinTracker - Quick Reference

## 🎯 One-Line Commands

### Start Emulator & Run App
```bash
source setup_flutter.sh && ./start_emulator.sh && sleep 30 && flutter run
```

### Just Run (if emulator already running)
```bash
source setup_flutter.sh && flutter run
```

### Start Emulator via Flutter
```bash
source setup_flutter.sh && flutter emulators --launch flutter_emulator
```

---

## 📝 Common Tasks

| Task | Command |
|------|---------|
| Setup environment | `source setup_flutter.sh` |
| Start emulator | `./start_emulator.sh` |
| Run app | `./run_android.sh` |
| Check status | `flutter doctor` |
| List devices | `flutter devices` |
| List emulators | `flutter emulators` |
| Check running devices | `adb devices` |
| Kill emulator | `adb emu kill` |
| Hot reload | Press `r` in flutter run |
| Hot restart | Press `R` in flutter run |
| Quit app | Press `q` in flutter run |

---

## 🔍 Debugging

```bash
# View logs
flutter logs

# Verbose run
flutter run -v

# Clear cache
flutter clean && flutter pub get

# Restart ADB
adb kill-server && adb start-server
```

---

## 📦 Build Commands

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# App Bundle (for Play Store)
flutter build appbundle --release
```

Output location: `build/app/outputs/`

---

## 🎨 Code Quality

```bash
# Analyze code
flutter analyze

# Format code
flutter format lib/

# Check outdated packages
flutter pub outdated
```

---

## ⚡ Performance Tips

1. Use `--release` mode for better performance
2. Close unnecessary apps/tabs in the emulator
3. Use `flutter run --profile` for profiling
4. Monitor with: `flutter run --observe`

---

## 🆘 Emergency Fixes

### Emulator Won't Start
```bash
adb kill-server
adb start-server
emulator -list-avds
```

### App Won't Install
```bash
flutter clean
flutter pub get
adb uninstall com.example.fintracker
flutter run
```

### Environment Issues
```bash
source setup_flutter.sh
echo $ANDROID_HOME  # Should show /workspaces/android-sdk
echo $PATH | grep flutter  # Should show flutter in path
```

---

## 🌟 VS Code Shortcuts

- `F5` - Start debugging
- `Ctrl+F5` - Run without debugging
- `Shift+F5` - Stop debugging
- `Ctrl+Shift+P` → "Flutter: Hot Reload" - Reload app
- `Ctrl+Shift+P` → "Flutter: Hot Restart" - Restart app

---

## 📱 Emulator Info

- **Name**: flutter_emulator
- **Device**: Pixel 5
- **Android Version**: 14 (API 34)
- **Architecture**: x86_64
- **Location**: `~/.android/avd/flutter_emulator.avd`

---

**Tip**: Add `source setup_flutter.sh` to your terminal startup for automatic setup!
