import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../screens/splash_screen.dart';
import '../screens/login_page.dart';
import '../screens/sign_up_page.dart';
import '../screens/dashboard_page.dart';
import '../screens/add_meals_page.dart';
import '../screens/grocery_list_page.dart';
import '../screens/weekly_planner_page.dart';
import '../screens/meal_details_page.dart';
import '../screens/profile_page.dart';
import '../screens/settings_page.dart';
import '../providers/stats_provider.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => SplashScreen(
          onComplete: () => context.go('/login'),
        ),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => LoginPage(
          onLogin: () => context.go('/dashboard'),
          onNavigateToSignUp: () => context.go('/signup'),
        ),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => SignUpPage(
          onSignUp: () => context.go('/dashboard'),
          onNavigateToLogin: () => context.go('/login'),
        ),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => DashboardPage(
          onNavigate: (path) => context.go(path),
        ),
      ),
      GoRoute(
        path: '/add-meals',
        builder: (context, state) {
          final dayId = state.uri.queryParameters['dayId'];
          return AddMealsPage(
            onNavigate: (path) => context.go(path),
            dayId: dayId,
            onSelectMeal: (dayId, mealId) {
              Provider.of<StatsProvider>(context, listen: false)
                  .assignMeal(dayId, mealId);
              context.go('/planner');
            },
          );
        },
      ),
      GoRoute(
        path: '/grocery',
        builder: (context, state) => GroceryListPage(
          onNavigate: (path) => context.go(path),
        ),
      ),
      GoRoute(
        path: '/planner',
        builder: (context, state) => WeeklyPlannerPage(
          onNavigate: (path) => context.go(path),
        ),
      ),
      GoRoute(
        path: '/meal/:id',
        builder: (context, state) {
          final mealId = state.pathParameters['id']!;
          return MealDetailsPage(
            mealId: mealId,
            onBack: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/planner');
              }
            },
          );
        },
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => ProfilePage(
          onNavigate: (path) => context.go(path),
        ),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => SettingsPage(
          onBack: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/profile');
            }
          },
        ),
      ),
    ],
  );
}

