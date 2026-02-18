#!/bin/bash
# Force VS Code Flutter extension to reload and recognize Android SDK

echo "🔄 Reloading Flutter/Dart extension configuration..."

# Set environment variables
export ANDROID_HOME=/workspaces/android-sdk
export ANDROID_SDK_ROOT=/workspaces/android-sdk
export PATH="$PATH:/workspaces/flutter/bin:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools"

# Reconfigure Flutter
echo "📱 Configuring Flutter with Android SDK..."
flutter config --android-sdk /workspaces/android-sdk

# Clear Flutter cache
echo "🧹 Clearing Flutter tool cache..."
flutter config --clear-features
flutter config --enable-linux-desktop
flutter config --enable-web
flutter config --enable-android

# Show current configuration
echo ""
echo "📋 Current Flutter Configuration:"
flutter doctor -v

echo ""
echo "📱 Available Emulators:"
flutter emulators

echo ""
echo "✅ Configuration complete!"
echo ""
echo "⚠️  IMPORTANT: You must now RELOAD VS Code for changes to take effect:"
echo "   1. Press: Ctrl+Shift+P (or Cmd+Shift+P on Mac)"
echo "   2. Type: 'Developer: Reload Window'"
echo "   3. Press Enter"
echo ""
echo "   Or close and reopen VS Code completely."
