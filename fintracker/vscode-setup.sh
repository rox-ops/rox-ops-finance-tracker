#!/bin/bash
# Complete setup script for VS Code development environment

# Load environment
source /workspaces/rox-ops-finance-tracker/fintracker/setup_flutter.sh

# Clear VS Code caches
echo "🧹 Clearing VS Code caches..."
rm -rf ~/.vscode-server/data/cache 2>/dev/null
rm -rf ~/.vscode-server/extensions/Dart-Code.* 2>/dev/null

echo "✅ Environment ready!"
echo ""
echo "🚀 To start developing:"
echo "1. Close VS Code completely"
echo "2. Run: code /workspaces/rox-ops-finance-tracker/fintracker"
echo "3. Wait for VS Code to fully load (30 seconds)"
echo "4. Open terminal: Ctrl+` (backtick)"
echo "5. Run: source setup_flutter.sh && flutter emulators"
echo ""
echo "💡 Tip: Don't use the Flutter panel - use terminal commands instead"
