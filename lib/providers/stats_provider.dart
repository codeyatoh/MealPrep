import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/stats.dart';
import '../utils/stats_calculations.dart';
import '../utils/meals_data.dart';

const String _storageKey = 'mealprep_user_stats';
const String _mealStatesKey = 'mealprep_meal_states';

class StatsProvider extends ChangeNotifier {
  UserStats _stats = UserStats(
    currentStreak: 0,
    longestStreak: 0,
    totalDaysLogged: 0,
    achievements: _defaultAchievements,
    weeklyLogs: [],
    goals: UserGoals(
      dailyCalories: 2000,
      dailyProtein: 150,
      dailyFats: 70,
      dailyCarbs: 250,
    ),
    mealAssignments: _defaultMealAssignments,
  );

  Map<String, bool> _mealCompletionStates = {};

  UserStats get stats => _stats;
  Map<String, bool> get mealCompletionStates => _mealCompletionStates;

  static final List<Achievement> _defaultAchievements = [
    Achievement(
      id: 'first-meal',
      name: 'First Steps',
      description: 'Log your first meal',
      unlocked: false,
    ),
    Achievement(
      id: 'week-streak',
      name: 'Week Warrior',
      description: 'Maintain a 7-day streak',
      unlocked: false,
    ),
    Achievement(
      id: 'thirty-days',
      name: 'Monthly Master',
      description: 'Log meals for 30 days',
      unlocked: false,
    ),
    Achievement(
      id: 'goal-master',
      name: 'Goal Crusher',
      description: 'Hit your nutrition goals 5 times',
      unlocked: false,
    ),
    Achievement(
      id: 'balanced-week',
      name: 'Balanced Life',
      description: 'Complete a full week of balanced meals',
      unlocked: false,
    ),
  ];

  static final Map<String, String> _defaultMealAssignments = DEFAULT_MEAL_ASSIGNMENTS;

  StatsProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Load stats
      final storedStats = prefs.getString(_storageKey);
      if (storedStats != null) {
        final json = jsonDecode(storedStats) as Map<String, dynamic>;
        _stats = _statsFromJson(json);
      }

      // Load meal completion states
      final storedStates = prefs.getString(_mealStatesKey);
      if (storedStates != null) {
        final json = jsonDecode(storedStates) as Map<String, dynamic>;
        _mealCompletionStates = json.map(
          (key, value) => MapEntry(key, value as bool),
        );
      }

      notifyListeners();
    } catch (e) {
      debugPrint('Error loading stats: $e');
    }
  }

  Future<void> _saveData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_storageKey, jsonEncode(_statsToJson(_stats)));
      await prefs.setString(
        _mealStatesKey,
        jsonEncode(_mealCompletionStates),
      );
    } catch (e) {
      debugPrint('Error saving stats: $e');
    }
  }

  List<String> getCurrentDayMealIds() {
    final dayOfWeek = DateTime.now().weekday;
    final dayMap = {
      1: 'mon',
      2: 'tue',
      3: 'wed',
      4: 'thu',
      5: 'fri',
      6: 'sat',
      7: 'sun',
    };
    final dayPrefix = dayMap[dayOfWeek] ?? 'mon';
    return ['$dayPrefix-1', '$dayPrefix-2', '$dayPrefix-3'];
  }

  void addMeal(Meal meal) {
    final today = DateTime.now().toIso8601String().split('T')[0];
    final logs = List<DailyLog>.from(_stats.weeklyLogs);
    
    var todayLog = logs.firstWhere(
      (log) => log.date == today,
      orElse: () => DailyLog(
        date: today,
        meals: [],
        totalNutrition: Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0),
        completed: false,
      ),
    );

    if (!logs.any((log) => log.date == today)) {
      logs.add(todayLog);
    }

    final updatedMeals = List<Meal>.from(todayLog.meals)..add(meal);
    final totalNutrition = updatedMeals.fold(
      Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0),
      (acc, m) => Nutrition(
        calories: acc.calories + m.nutrition.calories,
        protein: acc.protein + m.nutrition.protein,
        fats: acc.fats + m.nutrition.fats,
        carbs: acc.carbs + m.nutrition.carbs,
      ),
    );

    final updatedLog = todayLog.copyWith(
      meals: updatedMeals,
      totalNutrition: totalNutrition,
      completed: updatedMeals.length >= 3,
    );

    final index = logs.indexWhere((log) => log.date == today);
    if (index != -1) {
      logs[index] = updatedLog;
    }

    final currentStreak = calculateStreak(logs);
    final longestStreak = _stats.longestStreak > currentStreak
        ? _stats.longestStreak
        : currentStreak;
    final totalDaysLogged = logs.where((log) => log.completed).length;

    _stats = _stats.copyWith(
      weeklyLogs: logs,
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      totalDaysLogged: totalDaysLogged,
    );

    _stats = checkAchievements(_stats);
    notifyListeners();
    _saveData();
  }

  void removeMeal(String mealId) {
    final logs = _stats.weeklyLogs.map((log) {
      final updatedMeals = log.meals.where((m) => m.id != mealId).toList();
      final totalNutrition = updatedMeals.fold(
        Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0),
        (acc, m) => Nutrition(
          calories: acc.calories + m.nutrition.calories,
          protein: acc.protein + m.nutrition.protein,
          fats: acc.fats + m.nutrition.fats,
          carbs: acc.carbs + m.nutrition.carbs,
        ),
      );
      return log.copyWith(
        meals: updatedMeals,
        totalNutrition: totalNutrition,
        completed: updatedMeals.length >= 3,
      );
    }).toList();

    final currentStreak = calculateStreak(logs);
    final totalDaysLogged = logs.where((log) => log.completed).length;

    _stats = _stats.copyWith(
      weeklyLogs: logs,
      currentStreak: currentStreak,
      totalDaysLogged: totalDaysLogged,
    );
    notifyListeners();
    _saveData();
  }

  void updateGoals(UserGoals goals) {
    _stats = _stats.copyWith(goals: goals);
    notifyListeners();
    _saveData();
  }

  void assignMeal(String dayId, String mealLibraryId) {
    final updatedAssignments = Map<String, String>.from(_stats.mealAssignments);
    updatedAssignments[dayId] = mealLibraryId;
    _stats = _stats.copyWith(mealAssignments: updatedAssignments);
    notifyListeners();
    _saveData();
  }

  void unassignMeal(String dayId) {
    final updatedAssignments = Map<String, String>.from(_stats.mealAssignments);
    updatedAssignments.remove(dayId);
    _stats = _stats.copyWith(mealAssignments: updatedAssignments);
    _mealCompletionStates.remove(dayId);
    notifyListeners();
    _saveData();
  }

  Nutrition getTodaysNutrition() {
    final todaysMealIds = getCurrentDayMealIds();
    final completedMeals = todaysMealIds
        .map((id) => getMealById(id))
        .whereType<Meal>()
        .where((meal) => _mealCompletionStates[meal.id] == true)
        .toList();

    return completedMeals.fold(
      Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0),
      (acc, meal) => Nutrition(
        calories: acc.calories + meal.nutrition.calories,
        protein: acc.protein + meal.nutrition.protein,
        fats: acc.fats + meal.nutrition.fats,
        carbs: acc.carbs + meal.nutrition.carbs,
      ),
    );
  }

  Nutrition getWeeklyAverage() {
    final weeklyData = getWeeklyCompletionData();
    final allMealIds = weeklyData.expand((day) {
      final dayPrefix = day['day']!.toString().toLowerCase();
      return ['$dayPrefix-1', '$dayPrefix-2', '$dayPrefix-3'];
    }).toList();

    final completedMeals = allMealIds
        .map((id) => getMealById(id))
        .whereType<Meal>()
        .where((meal) => _mealCompletionStates[meal.id] == true)
        .toList();

    if (completedMeals.isEmpty) {
      return Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0);
    }

    final total = completedMeals.fold(
      Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0),
      (acc, meal) => Nutrition(
        calories: acc.calories + meal.nutrition.calories,
        protein: acc.protein + meal.nutrition.protein,
        fats: acc.fats + meal.nutrition.fats,
        carbs: acc.carbs + meal.nutrition.carbs,
      ),
    );

    final daysWithMeals = weeklyData
            .where((d) => (d['completed'] as int) > 0)
            .length
        .clamp(1, double.infinity) as int;

    return Nutrition(
      calories: (total.calories / daysWithMeals).round(),
      protein: (total.protein / daysWithMeals).round(),
      fats: (total.fats / daysWithMeals).round(),
      carbs: (total.carbs / daysWithMeals).round(),
    );
  }

  int getGoalProgress() {
    final todayNutrition = getTodaysNutrition();
    return calculateGoalProgress(todayNutrition, _stats.goals);
  }

  List<Meal> getTodaysMealsList() {
    final todaysMealIds = getCurrentDayMealIds();
    return todaysMealIds
        .map((dayId) => getMealById(dayId))
        .whereType<Meal>()
        .toList();
  }

  void toggleMealCompletion(String dayId) {
    _mealCompletionStates[dayId] = !(_mealCompletionStates[dayId] ?? false);
    notifyListeners();
    _saveData();
  }

  Meal? getMealById(String dayId) {
    final mealLibraryId = _stats.mealAssignments[dayId];
    if (mealLibraryId == null || mealLibraryId.isEmpty) return null;

    final mealData = getMealFromLibrary(mealLibraryId);
    if (mealData == null) return null;

    return Meal(
      id: dayId,
      name: mealData.name,
      type: mealData.type,
      image: mealData.image,
      nutrition: mealData.nutrition,
      timestamp: DateTime.now(),
    );
  }

  Map<String, dynamic> getDailyCompletionStats() {
    final todaysMealIds = getCurrentDayMealIds();
    final completed = todaysMealIds
        .where((id) => _mealCompletionStates[id] == true)
        .length;
    final total = todaysMealIds.length;
    final percentage = total > 0 ? ((completed / total) * 100).round() : 0;

    return {
      'completed': completed,
      'total': total,
      'percentage': percentage,
    };
  }

  List<Map<String, dynamic>> getWeeklyCompletionData() {
    final mealsByDay = {
      'Mon': ['mon-1', 'mon-2', 'mon-3'],
      'Tue': ['tue-1', 'tue-2', 'tue-3'],
      'Wed': ['wed-1', 'wed-2', 'wed-3'],
      'Thu': ['thu-1', 'thu-2', 'thu-3'],
      'Fri': ['fri-1', 'fri-2', 'fri-3'],
      'Sat': ['sat-1', 'sat-2', 'sat-3'],
      'Sun': ['sun-1', 'sun-2', 'sun-3'],
    };

    return mealsByDay.entries.map((entry) {
      final completed = entry.value
          .where((id) => _mealCompletionStates[id] == true)
          .length;
      final total = entry.value.length;
      return {
        'day': entry.key,
        'completed': completed,
        'total': total,
      };
    }).toList();
  }

  int getCurrentStreak() {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    int streak = 0;
    DateTime currentDate = todayDate;

    while (true) {
      final dayOfWeek = currentDate.weekday;
      final dayMap = {
        1: 'Mon',
        2: 'Tue',
        3: 'Wed',
        4: 'Thu',
        5: 'Fri',
        6: 'Sat',
        7: 'Sun',
      };
      final dayPrefix = dayMap[dayOfWeek] ?? 'Mon';
      final dayMealIds = [
        '${dayPrefix.toLowerCase()}-1',
        '${dayPrefix.toLowerCase()}-2',
        '${dayPrefix.toLowerCase()}-3',
      ];

      final allCompleted = dayMealIds.every(
        (id) => _mealCompletionStates[id] == true,
      );
      final allAssigned = dayMealIds.every(
        (id) => _stats.mealAssignments[id] != null &&
            _stats.mealAssignments[id]!.isNotEmpty,
      );

      if (allCompleted && allAssigned) {
        streak++;
        currentDate = currentDate.subtract(const Duration(days: 1));
      } else {
        break;
      }

      if (streak >= 365) break;
    }

    return streak;
  }

  void resetStats() {
    _stats = UserStats(
      currentStreak: 0,
      longestStreak: 0,
      totalDaysLogged: 0,
      achievements: _defaultAchievements,
      weeklyLogs: [],
      goals: UserGoals(
        dailyCalories: 2000,
        dailyProtein: 150,
        dailyFats: 70,
        dailyCarbs: 250,
      ),
      mealAssignments: _defaultMealAssignments,
    );
    _mealCompletionStates = {};
    notifyListeners();
    _saveData();
  }

  // JSON serialization helpers
  Map<String, dynamic> _statsToJson(UserStats stats) {
    return {
      'currentStreak': stats.currentStreak,
      'longestStreak': stats.longestStreak,
      'totalDaysLogged': stats.totalDaysLogged,
      'achievements': stats.achievements.map((a) => {
        'id': a.id,
        'name': a.name,
        'description': a.description,
        'unlocked': a.unlocked,
        'unlockedDate': a.unlockedDate?.toIso8601String(),
      }).toList(),
      'weeklyLogs': stats.weeklyLogs.map((log) => {
        'date': log.date,
        'meals': log.meals.map((m) => {
          'id': m.id,
          'name': m.name,
          'type': m.type.name,
          'image': m.image,
          'nutrition': {
            'calories': m.nutrition.calories,
            'protein': m.nutrition.protein,
            'fats': m.nutrition.fats,
            'carbs': m.nutrition.carbs,
          },
          'timestamp': m.timestamp.toIso8601String(),
        }).toList(),
        'totalNutrition': {
          'calories': log.totalNutrition.calories,
          'protein': log.totalNutrition.protein,
          'fats': log.totalNutrition.fats,
          'carbs': log.totalNutrition.carbs,
        },
        'completed': log.completed,
      }).toList(),
      'goals': {
        'dailyCalories': stats.goals.dailyCalories,
        'dailyProtein': stats.goals.dailyProtein,
        'dailyFats': stats.goals.dailyFats,
        'dailyCarbs': stats.goals.dailyCarbs,
      },
      'mealAssignments': stats.mealAssignments,
    };
  }

  UserStats _statsFromJson(Map<String, dynamic> json) {
    return UserStats(
      currentStreak: json['currentStreak'] ?? 0,
      longestStreak: json['longestStreak'] ?? 0,
      totalDaysLogged: json['totalDaysLogged'] ?? 0,
      achievements: (json['achievements'] as List?)
              ?.map((a) => Achievement(
                    id: a['id'],
                    name: a['name'],
                    description: a['description'],
                    unlocked: a['unlocked'] ?? false,
                    unlockedDate: a['unlockedDate'] != null
                        ? DateTime.parse(a['unlockedDate'])
                        : null,
                  ))
              .toList() ??
          _defaultAchievements,
      weeklyLogs: (json['weeklyLogs'] as List?)
              ?.map((log) => DailyLog(
                    date: log['date'],
                    meals: (log['meals'] as List?)
                            ?.map((m) => Meal(
                                  id: m['id'],
                                  name: m['name'],
                                  type: MealType.values.firstWhere(
                                    (e) => e.name == m['type'],
                                    orElse: () => MealType.breakfast,
                                  ),
                                  image: m['image'],
                                  nutrition: Nutrition(
                                    calories: m['nutrition']['calories'],
                                    protein: m['nutrition']['protein'],
                                    fats: m['nutrition']['fats'],
                                    carbs: m['nutrition']['carbs'],
                                  ),
                                  timestamp: DateTime.parse(m['timestamp']),
                                ))
                            .toList() ??
                        [],
                    totalNutrition: Nutrition(
                      calories: log['totalNutrition']['calories'],
                      protein: log['totalNutrition']['protein'],
                      fats: log['totalNutrition']['fats'],
                      carbs: log['totalNutrition']['carbs'],
                    ),
                    completed: log['completed'] ?? false,
                  ))
              .toList() ??
          [],
      goals: UserGoals(
        dailyCalories: json['goals']?['dailyCalories'] ?? 2000,
        dailyProtein: json['goals']?['dailyProtein'] ?? 150,
        dailyFats: json['goals']?['dailyFats'] ?? 70,
        dailyCarbs: json['goals']?['dailyCarbs'] ?? 250,
      ),
      mealAssignments: (json['mealAssignments'] as Map?)
              ?.map((key, value) => MapEntry(key.toString(), value.toString())) ??
          _defaultMealAssignments,
    );
  }
}

