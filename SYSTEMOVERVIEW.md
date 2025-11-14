# MealPrep System Overview

This document explains how the MealPrep application works, its architecture, component structure, and the flow of data and navigation throughout the system.

## 🏗️ Architecture Overview

MealPrep follows a **clean architecture pattern** with clear separation of concerns:

- **Models**: Data structures and business logic
- **Providers**: State management (using Provider pattern)
- **Screens**: Full-page UI components
- **Widgets**: Reusable UI components
- **Routes**: Navigation configuration
- **Utils**: Helper functions and constants

## 📂 Folder Structure Explained

### `/lib/models/`
Contains data models that define the structure of application data.

- **`stats.dart`**: Defines `UserStats`, `UserGoals`, `Meal`, `MealType`, and `Nutrition` models
- **`grocery.dart`**: Defines `GroceryItem`, `GroceryCategory`, and `GrocerySettings` models

**Purpose**: These models ensure type safety and provide a consistent data structure throughout the app.

### `/lib/providers/`
State management layer using the Provider pattern. These classes manage app-wide state and notify listeners when data changes.

- **`stats_provider.dart`**: 
  - Manages meal assignments, nutrition tracking, and goal progress
  - Handles meal completion states
  - Calculates daily and weekly nutrition statistics
  - Persists data using SharedPreferences

- **`grocery_provider.dart`**:
  - Manages grocery list items
  - Handles grocery settings (auto-generation, generation day)
  - Generates grocery lists from meal plans

**Purpose**: Centralized state management ensures data consistency and makes it easy to share data between screens.

### `/lib/routes/`
Navigation configuration using GoRouter.

- **`app_router.dart`**: Defines all app routes and navigation paths
  - Maps URLs to screen widgets
  - Handles route parameters (e.g., meal IDs)
  - Manages navigation callbacks

**Purpose**: Declarative routing makes navigation predictable and easy to manage.

### `/lib/screens/`
Full-page UI components. Each screen represents a complete page in the app.

- **`splash_screen.dart`**: Initial loading screen with app branding
- **`login_page.dart`**: User login interface
- **`sign_up_page.dart`**: User registration interface
- **`dashboard_page.dart`**: Main home screen showing today's overview
- **`weekly_planner_page.dart`**: Weekly meal planning calendar
- **`add_meals_page.dart`**: Browse and select meals from library
- **`meal_details_page.dart`**: Detailed view of a specific meal
- **`grocery_list_page.dart`**: Shopping list interface
- **`profile_page.dart`**: User profile and account information
- **`settings_page.dart`**: App settings and preferences

**Purpose**: Screens are the main entry points for user interactions and represent distinct features.

### `/lib/widgets/`
Reusable UI components used across multiple screens.

- **`bottom_nav.dart`**: Bottom navigation bar for main app sections
- **`meal_card.dart`**: Card widget displaying meal information
- **`meal_carousel.dart`**: Horizontal scrolling list of meals
- **`nutrition_ring.dart`**: Circular progress indicator for nutrition goals
- **`ingredient_card.dart`**: Card displaying ingredient information
- **`grocery_item.dart`**: List item for grocery items
- **`meal_selection_modal.dart`**: Modal for selecting meals
- **`goal_settings_modal.dart`**: Modal for setting nutrition goals
- **`grocery_settings_modal.dart`**: Modal for grocery settings
- **`forgot_password_modal.dart`**: Modal for password recovery

**Purpose**: Reusable components reduce code duplication and ensure UI consistency.

### `/lib/utils/`
Helper functions, constants, and utility classes.

- **`app_text_styles.dart`**: Centralized text styling definitions
- **`meals_data.dart`**: Predefined meal library with nutrition data
- **`meal_ingredients.dart`**: Ingredient data for different meal types
- **`stats_calculations.dart`**: Helper functions for nutrition calculations

**Purpose**: Utilities keep business logic separate from UI and make code more maintainable.

## 🔄 System Flow

### Application Startup Flow

```
1. main.dart
   ↓
2. MealPrepApp (MaterialApp.router)
   ↓
3. AppRouter.router (initialLocation: '/splash')
   ↓
4. SplashScreen (shows for 2.5 seconds)
   ↓
5. LoginPage (or DashboardPage if already logged in)
```

### Navigation Flow

The app uses **GoRouter** for navigation. Here's how users move between screens:

```
Splash Screen
    ↓
Login Page ←→ Sign Up Page
    ↓
Dashboard (Home)
    ↓
    ├─→ Weekly Planner
    │       ├─→ Add Meals (with dayId parameter)
    │       └─→ Meal Details (/meal/:id)
    │
    ├─→ Add Meals
    │       └─→ Meal Selection Modal
    │
    ├─→ Grocery List
    │
    └─→ Profile
            └─→ Settings
```

### Bottom Navigation

The main app screens (Dashboard, Planner, Add Meals, Grocery, Profile) share a **bottom navigation bar** that allows quick switching between sections.

**Navigation Paths**:
- `/dashboard` - Home/Dashboard
- `/planner` - Weekly Planner
- `/add-meals` - Meal Library
- `/grocery` - Grocery List
- `/profile` - User Profile

## 🔌 Component Connections

### How Screens Connect to Providers

Screens use `Consumer` or `Provider.of()` to access state:

```dart
// Example from dashboard_page.dart
Consumer<StatsProvider>(
  builder: (context, statsProvider, _) {
    final stats = statsProvider.stats;
    // Use stats data to build UI
  },
)
```

### How Screens Use Widgets

Screens compose widgets to build their UI:

```dart
// Example: Dashboard uses multiple widgets
Scaffold(
  body: Column(
    children: [
      NutritionRing(...),      // Widget
      MealCarousel(...),       // Widget
      // ... more widgets
    ],
  ),
  bottomNavigationBar: BottomNav(...),  // Widget
)
```

### How Navigation Works

1. **Screen receives `onNavigate` callback**:
   ```dart
   DashboardPage(onNavigate: (path) => context.go(path))
   ```

2. **Widget calls navigation**:
   ```dart
   onTap: () => onNavigate('/planner')
   ```

3. **GoRouter handles route**:
   - Looks up route in `app_router.dart`
   - Builds appropriate screen widget
   - Updates URL

## 📊 Data Flow

### Reading Data

```
User Action
    ↓
Screen Widget
    ↓
Provider (via Consumer/Provider.of)
    ↓
Model/State
    ↓
UI Updates
```

### Writing Data

```
User Action
    ↓
Screen Widget
    ↓
Provider Method (e.g., assignMeal())
    ↓
Update State
    ↓
Save to SharedPreferences
    ↓
Notify Listeners
    ↓
UI Updates Automatically
```

### Example: Adding a Meal

1. User taps "Add Meal" in Weekly Planner
2. Navigates to `/add-meals?dayId=mon-1`
3. User selects a meal from library
4. `onSelectMeal` callback triggers
5. `StatsProvider.assignMeal(dayId, mealId)` is called
6. Provider updates state and saves to SharedPreferences
7. Navigation returns to `/planner`
8. Weekly Planner rebuilds with new meal (via Consumer)

## 🎯 Key Features Explained

### 1. Meal Planning

- **Weekly Planner** displays a 7-day grid
- Each day has 3 meal slots (breakfast, lunch, dinner)
- Users can tap empty slots to add meals
- Meals are stored with day IDs (e.g., "mon-1", "tue-2")

### 2. Nutrition Tracking

- **StatsProvider** calculates daily nutrition from assigned meals
- **NutritionRing** widget displays circular progress
- Goals are customizable in Settings
- Progress is calculated as percentage of daily goals

### 3. Grocery List Generation

- **GroceryProvider** generates lists from meal plans
- Ingredients are extracted from meal library
- Can be auto-generated on specific days
- Users can manually add/remove items

### 4. State Persistence

- Uses **SharedPreferences** to save data locally
- Data persists between app sessions
- Providers load data on initialization
- Changes are saved automatically

## 🔗 Component Dependencies

```
main.dart
  ├─→ Providers (StatsProvider, GroceryProvider)
  ├─→ AppRouter
  │     └─→ All Screens
  │           ├─→ Widgets
  │           └─→ Utils
  └─→ Theme Configuration
```

## 🎨 UI Architecture

### Theme System

- Defined in `main.dart`
- Uses Google Fonts (Poppins)
- Primary color: `#A8E6A1` (light green)
- Material Design 3 enabled

### Styling

- **Text Styles**: Centralized in `app_text_styles.dart`
- **Colors**: Consistent color scheme throughout
- **Spacing**: Standard padding/margin values
- **Components**: Reusable widgets ensure consistency

## 🚀 Adding New Features

### To Add a New Screen:

1. Create screen file in `/lib/screens/`
2. Add route in `app_router.dart`
3. Add navigation option (button, menu item, etc.)
4. Connect to providers if needed

### To Add a New Widget:

1. Create widget file in `/lib/widgets/`
2. Make it reusable and configurable
3. Use in screens as needed

### To Add a New Provider:

1. Create provider file in `/lib/providers/`
2. Extend `ChangeNotifier`
3. Add to `MultiProvider` in `main.dart`
4. Use `Consumer` or `Provider.of()` in screens

## 📱 Screen Responsibilities

| Screen | Main Responsibility |
|--------|---------------------|
| Splash | Initial branding and app loading |
| Login/SignUp | User authentication |
| Dashboard | Today's nutrition overview and quick stats |
| Weekly Planner | Meal planning for the week |
| Add Meals | Browse and select meals from library |
| Meal Details | View meal information, ingredients, instructions |
| Grocery List | Manage shopping list items |
| Profile | User account and preferences |
| Settings | App configuration and goals |

## 🔄 State Management Pattern

The app uses **Provider pattern** for state management:

- **Providers** extend `ChangeNotifier`
- **Screens** use `Consumer<ProviderType>` to listen to changes
- **State changes** trigger `notifyListeners()`
- **UI rebuilds** automatically when state changes

This ensures:
- ✅ Predictable state updates
- ✅ Easy testing
- ✅ Clear data flow
- ✅ No prop drilling

## 📝 Best Practices

1. **Keep screens focused**: Each screen should have one main purpose
2. **Reuse widgets**: Don't duplicate UI code
3. **Use providers for shared state**: Don't pass data through many screens
4. **Follow naming conventions**: Clear, descriptive names
5. **Separate concerns**: UI, business logic, and data should be separate

---

This overview should help new developers understand the codebase structure and how different parts of the application work together. For installation and setup instructions, refer to [README.md](./README.md).

