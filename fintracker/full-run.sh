#!/bin/bash
# Complete workflow: Start emulator and run Flutter app

set -e

echo "🚀 FinTracker - Complete Startup"
echo "=================================="
echo ""

# Setup environment
source /workspaces/rox-ops-finance-tracker/fintracker/setup_flutter.sh

# Kill any hanging emulator processes
echo "1️⃣ Cleaning up any old emulator processes..."
pkill -f "emulator" 2>/dev/null || true
sleep 2

# Start the emulator in background
echo "2️⃣ Starting Android emulator..."
emulator -avd flutter_emulator -no-snapshot-load -no-audio -no-boot-anim &
EMULATOR_PID=$!
echo "   Emulator PID: $EMULATOR_PID"
echo ""

# Wait for emulator to boot
echo "3️⃣ Waiting for emulator to boot (this takes 30-60 seconds)..."
RETRIES=0
MAX_RETRIES=60

while [ $RETRIES -lt $MAX_RETRIES ]; do
    DEVICES=$(adb devices | grep -c "device$" || true)
    if [ "$DEVICES" -gt 0 ]; then
        echo "   ✅ Emulator is ready!"
        break
    fi
    
    RETRIES=$((RETRIES + 1))
    PERCENT=$((RETRIES * 100 / MAX_RETRIES))
    printf "\r   Progress: %d%% (%d/%d)" $PERCENT $RETRIES $MAX_RETRIES
    sleep 1
done

echo ""
echo ""

# Check if emulator is ready
if [ $RETRIES -eq $MAX_RETRIES ]; then
    echo "❌ Emulator failed to boot after 60 seconds"
    echo ""
    echo "Troubleshooting:"
    echo "  - Check disk space: df -h"
    echo "  - Check RAM: free -h"
    echo "  - Check if emulator process is running: ps aux | grep emulator"
    echo "  - Try running emulator manually:"
    echo "    emulator -avd flutter_emulator -no-snapshot-load -verbose"
    exit 1
fi

# List connected devices
echo "4️⃣ Connected devices:"
adb devices -l
echo ""

# Get device ID
DEVICE_ID=$(adb devices -l | grep "device" | grep -v "List" | awk '{print $1}' | head -1)

if [ -z "$DEVICE_ID" ]; then
    echo "❌ No device found!"
    exit 1
fi

echo "📱 Target device: $DEVICE_ID"
echo ""

# Change to project directory
cd /workspaces/rox-ops-finance-tracker/fintracker

# Run the app
echo "5️⃣ Building and running FinTracker..."
echo "   (This may take 1-2 minutes on first run)"
echo ""

flutter run -d "$DEVICE_ID"
