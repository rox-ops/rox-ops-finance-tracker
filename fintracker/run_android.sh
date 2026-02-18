#!/bin/bash
# Run the FinTracker app on Android emulator

# Set up environment
export PATH="$PATH:/workspaces/flutter/bin"
export ANDROID_HOME=/workspaces/android-sdk
export PATH=$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools

cd /workspaces/rox-ops-finance-tracker/fintracker

echo "📱 Running FinTracker on Android..."
echo ""

flutter run
