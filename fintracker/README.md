# FinTracker - Personal Finance Tracker 💰

A **bold and expressive** Flutter app for tracking personal finances with local SQLite persistence.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/license-Personal-green)

## ✨ Features

- 📊 **Dashboard**: Beautiful overview of income, expenses, and balance
- 💰 **Transaction Management**: Easily add, view, and delete transactions
- 💾 **Local Persistence**: All data stored securely using SQLite
- 🎨 **Bold UI**: Vibrant colors and expressive design
- 📱 **Cross-Platform**: Runs on Android and iOS
- ⚡ **Fast & Responsive**: Smooth performance and intuitive interactions
- 🔄 **Pull to Refresh**: Keep your data up-to-date
- 🗂️ **Categories**: Organize transactions by category
- 📅 **Date & Time Tracking**: Record when transactions occur
- 🔍 **Filter Transactions**: View all, income only, or expenses only

## 🎨 Design

The app features a **bold and expressive** design with:
- Vibrant purple primary color (#6C63FF)
- Bold pink accent color (#FF6584)
- Warm orange tertiary color (#FFB74D)
- Clean, modern UI with rounded corners
- Gradient backgrounds
- Smooth animations and transitions

## 📱 Screenshots

### Dashboard
- Total balance display with gradient header
- Income and expense summary cards
- Quick action buttons
- Recent transactions list

### Transactions
- Swipe to delete functionality
- Filter by transaction type
- Detailed transaction view
- Category badges

### Add Transaction
- Income/Expense toggle
- Category selection
- Date and time picker
- Optional notes field

## 🚀 Getting Started

### Prerequisites

✅ **Already Installed** (in this dev container):
- Flutter SDK (3.41.1)
- Android SDK with emulator
- All project dependencies

### Quick Start

**Option 1: One Command** (Easiest)
```bash
source setup_flutter.sh && ./start_emulator.sh
```
Wait 30-60 seconds for emulator to boot, then:
```bash
./run_android.sh
```

**Option 2: Step by Step**
```bash
# 1. Set up environment
source setup_flutter.sh

# 2. Start Android emulator
./start_emulator.sh

# 3. Wait for emulator to boot (30-60 seconds)
# Check with: adb devices

# 4. Run the app
flutter run
```

**Option 3: VS Code** (Visual)
1. Press `F5` or click Run > Start Debugging
2. Select "flutter_emulator" when prompted
3. The app will build and launch automatically

📖 **Complete Instructions**: See [SETUP.md](SETUP.md)  
⚡ **Quick Commands**: See [QUICK_REFERENCE.md](QUICK_REFERENCE.md)

### Building for Production

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## 📂 Project Structure

```
lib/
├── main.dart                      # App entry point with theme configuration
├── models/
│   └── transaction.dart           # Transaction data model
├── services/
│   └── database_service.dart      # SQLite database operations
└── screens/
    ├── dashboard_screen.dart      # Main dashboard with summary
    ├── transactions_screen.dart   # All transactions list
    └── add_transaction_screen.dart # Add new transaction form
```

## 🛠️ Technology Stack

- **Framework**: Flutter 3.0+
- **Language**: Dart 3.0+
- **Database**: SQLite (sqflite package)
- **State Management**: StatefulWidget
- **Date Formatting**: intl package
- **UI Enhancement**: flutter_slidable for swipe actions

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0           # SQLite database
  path: ^1.8.3              # Path manipulation
  intl: ^0.18.1             # Date/number formatting
  flutter_slidable: ^3.0.0  # Swipe actions
```

## 🎯 Features in Detail

### Dashboard Screen
- Displays total balance with gradient header
- Shows income and expense summaries
- Quick action buttons for common tasks
- Recent transactions preview (last 5)
- Pull to refresh

### Transactions Screen
- Complete list of all transactions
- Filter by type (all/income/expense)
- Swipe left to delete
- Tap for detailed view
- Empty state illustrations

### Add Transaction Screen
- Toggle between income and expense
- Auto-categorization by type
- Amount validation
- Date and time selection
- Optional notes field
- Bold colored save button

### Database Service
- Singleton pattern for efficiency
- CRUD operations for transactions
- Financial summary calculations
- Automatic database initialization

## 🔒 Data Privacy

All data is stored locally on your device using SQLite. No data is sent to external servers, ensuring complete privacy of your financial information.

## 🤝 Contributing

This is a personal project, but feel free to fork and modify for your own use!

## 📝 License

This project is for personal use.

## 🎓 Learning Resources

Built with Flutter - learn more at [flutter.dev](https://flutter.dev)

---

**Built with ❤️ using Flutter**
