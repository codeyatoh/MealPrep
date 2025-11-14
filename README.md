# MealPrep

A Flutter mobile application designed to help users plan their meals, track nutrition goals, and manage grocery lists efficiently. MealPrep simplifies meal planning by providing an intuitive interface to organize weekly meal schedules, monitor daily nutrition intake, and automatically generate shopping lists.

## 🎯 What This Project Does

MealPrep is a comprehensive meal planning application that allows users to:

- **Plan Weekly Meals**: Organize breakfast, lunch, and dinner for each day of the week
- **Track Nutrition**: Monitor daily calories, protein, fats, and carbs with visual progress indicators
- **Manage Grocery Lists**: Automatically generate shopping lists from planned meals
- **Set Nutrition Goals**: Customize daily nutrition targets based on personal health objectives
- **View Meal Details**: Access detailed information about each meal including ingredients and instructions
- **Track Progress**: Monitor meal completion and maintain streaks

## 🛠️ Tech Stack

This project is built using:

- **Flutter** (SDK ^3.10.0) - Cross-platform mobile framework
- **Dart** - Programming language
- **Provider** (^6.1.1) - State management
- **GoRouter** (^14.0.0) - Navigation and routing
- **Shared Preferences** (^2.2.2) - Local data persistence
- **Google Fonts** (^6.1.0) - Typography

## 📁 Project Structure

```
mealprep/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── models/                    # Data models
│   │   ├── grocery.dart          # Grocery item model
│   │   └── stats.dart            # Statistics and goals model
│   ├── providers/                 # State management
│   │   ├── grocery_provider.dart  # Grocery list state
│   │   └── stats_provider.dart   # Nutrition stats state
│   ├── routes/                    # Navigation
│   │   └── app_router.dart        # Route definitions
│   ├── screens/                   # App screens/pages
│   │   ├── splash_screen.dart
│   │   ├── login_page.dart
│   │   ├── sign_up_page.dart
│   │   ├── dashboard_page.dart
│   │   ├── weekly_planner_page.dart
│   │   ├── add_meals_page.dart
│   │   ├── meal_details_page.dart
│   │   ├── grocery_list_page.dart
│   │   ├── profile_page.dart
│   │   └── settings_page.dart
│   ├── widgets/                   # Reusable UI components
│   │   ├── bottom_nav.dart
│   │   ├── meal_card.dart
│   │   ├── meal_carousel.dart
│   │   ├── nutrition_ring.dart
│   │   └── ... (other widgets)
│   └── utils/                     # Utilities and helpers
│       ├── app_text_styles.dart
│       ├── meals_data.dart
│       ├── meal_ingredients.dart
│       └── stats_calculations.dart
├── android/                       # Android platform files
├── ios/                           # iOS platform files
├── web/                           # Web platform files
├── pubspec.yaml                   # Dependencies and configuration
└── README.md                      # This file
```

## 🚀 Installation

### Prerequisites

Before you begin, ensure you have the following installed:

1. **Flutter SDK** (version 3.10.0 or higher)
   - Download from [flutter.dev](https://flutter.dev/docs/get-started/install)
   - Verify installation: `flutter doctor`

2. **Dart SDK** (comes with Flutter)

3. **IDE** (choose one):
   - **VS Code** with Flutter extension
   - **Android Studio** with Flutter plugin
   - **IntelliJ IDEA** with Flutter plugin

4. **Platform-specific tools** (for the platform you want to run):
   - **Android**: Android Studio with Android SDK
   - **iOS**: Xcode (macOS only)
   - **Web**: Chrome browser

### Step-by-Step Installation

1. **Clone the repository** (if applicable):
   ```bash
   git clone <repository-url>
   cd mealprep
   ```

2. **Install Flutter dependencies**:
   ```bash
   flutter pub get
   ```

3. **Verify Flutter setup**:
   ```bash
   flutter doctor
   ```
   Make sure all required components show a checkmark (✓).

4. **For Android development**:
   - Install Android Studio
   - Set up an Android emulator or connect a physical device
   - Accept Android licenses: `flutter doctor --android-licenses`

5. **For iOS development** (macOS only):
   - Install Xcode from the App Store
   - Install CocoaPods: `sudo gem install cocoapods`
   - Navigate to ios folder: `cd ios && pod install && cd ..`

## ▶️ Running the Project

### Run on Android

1. **Start an Android emulator** or connect a physical device
2. **Verify device is connected**:
   ```bash
   flutter devices
   ```
3. **Run the app**:
   ```bash
   flutter run
   ```
   Or specify the device:
   ```bash
   flutter run -d <device-id>
   ```

### Run on iOS (macOS only)

1. **Open Xcode** and start the iOS Simulator
2. **Run the app**:
   ```bash
   flutter run
   ```

### Run on Web

1. **Enable web support** (if not already enabled):
   ```bash
   flutter config --enable-web
   ```
2. **Run the app**:
   ```bash
   flutter run -d chrome
   ```

### Run in Debug Mode

The app runs in debug mode by default. You can:
- Use hot reload: Press `r` in the terminal
- Use hot restart: Press `R` in the terminal
- View logs in the terminal

### Build for Release

**Android APK**:
```bash
flutter build apk
```

**Android App Bundle**:
```bash
flutter build appbundle
```

**iOS** (macOS only):
```bash
flutter build ios
```

**Web**:
```bash
flutter build web
```

## 📱 App Flow

1. **Splash Screen** → Shows app logo and branding
2. **Login/Sign Up** → User authentication
3. **Dashboard** → Overview of today's nutrition and meals
4. **Weekly Planner** → Plan meals for the week
5. **Add Meals** → Browse and select meals from library
6. **Meal Details** → View ingredients and instructions
7. **Grocery List** → Auto-generated shopping list
8. **Profile** → User settings and preferences

## 🎨 Key Features

- **State Management**: Uses Provider pattern for efficient state handling
- **Navigation**: GoRouter for declarative routing
- **Local Storage**: SharedPreferences for persisting user data
- **Responsive Design**: Works on various screen sizes
- **Material Design 3**: Modern UI following Material Design guidelines

## 🔧 Development

### Adding Dependencies

Edit `pubspec.yaml` and run:
```bash
flutter pub get
```

### Code Formatting

```bash
flutter format lib/
```

### Running Tests

```bash
flutter test
```

### Analyzing Code

```bash
flutter analyze
```

## 📝 Notes

- The app uses local storage (SharedPreferences) - data persists between app sessions
- No backend required - all data is stored locally on the device
- Meal library is predefined in `lib/utils/meals_data.dart`
- Nutrition calculations are handled in `lib/utils/stats_calculations.dart`

## 🤝 Contributing

1. Create a feature branch
2. Make your changes
3. Test thoroughly
4. Submit a pull request

## 📄 License

[Add your license information here]

## 👥 Authors

[Add author information here]

---

For more detailed information about the system architecture and component structure, see [SYSTEMOVERVIEW.md](./SYSTEMOVERVIEW.md).
