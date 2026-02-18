#!/bin/bash
# Flutter and Android environment setup script

# Flutter SDK
export PATH="$PATH:/workspaces/flutter/bin"
export FLUTTER_ROOT="/workspaces/flutter"

# Android SDK
export ANDROID_HOME="/workspaces/android-sdk"
export ANDROID_SDK_ROOT="/workspaces/android-sdk"
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin"
export PATH="$PATH:$ANDROID_HOME/platform-tools"
export PATH="$PATH:$ANDROID_HOME/emulator"
export PATH="$PATH:$ANDROID_HOME/build-tools/34.0.0"

echo "✅ Flutter and Android SDK environment configured"
