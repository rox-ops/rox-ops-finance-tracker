#!/bin/bash
# Start Android Emulator for Flutter development

# Set up environment
export ANDROID_HOME=/workspaces/android-sdk
export PATH=$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools

echo "🚀 Starting Android Emulator: flutter_emulator"
echo "This may take a few moments..."
echo ""

# Start emulator in background
emulator -avd flutter_emulator -no-snapshot-load -no-audio -no-boot-anim &

echo "✅ Emulator started!"
echo ""
echo "Tip: Use 'adb devices' to check if the emulator is ready"
echo "Tip: Use 'flutter devices' to see available devices"
