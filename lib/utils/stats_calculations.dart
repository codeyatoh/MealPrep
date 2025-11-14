import '../models/stats.dart';

int calculateStreak(List<DailyLog> logs) {
  if (logs.isEmpty) return 0;

  final sortedLogs = List<DailyLog>.from(logs)
    ..sort((a, b) => DateTime.parse(b.date).compareTo(DateTime.parse(a.date)));

  int streak = 0;
  final today = DateTime.now();
  final todayDate = DateTime(today.year, today.month, today.day);

  for (int i = 0; i < sortedLogs.length; i++) {
    final logDateStr = sortedLogs[i].date;
    final logDate = DateTime.parse(logDateStr);
    final logDateOnly = DateTime(logDate.year, logDate.month, logDate.day);
    final expectedDate = todayDate.subtract(Duration(days: i));

    if (logDateOnly.isAtSameMomentAs(expectedDate) && sortedLogs[i].completed) {
      streak++;
    } else {
      break;
    }
  }

  return streak;
}

Nutrition calculateTodayNutrition(List<DailyLog> logs) {
  final today = DateTime.now().toIso8601String().split('T')[0];
  final todayLog = logs.firstWhere(
    (log) => log.date == today,
    orElse: () => DailyLog(
      date: today,
      meals: [],
      totalNutrition: Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0),
      completed: false,
    ),
  );

  return todayLog.totalNutrition;
}

Nutrition calculateWeeklyAverage(List<DailyLog> logs) {
  final last7Days = logs.length > 7 ? logs.sublist(logs.length - 7) : logs;

  if (last7Days.isEmpty) {
    return Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0);
  }

  final total = last7Days.fold(
    Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0),
    (acc, log) => Nutrition(
      calories: acc.calories + log.totalNutrition.calories,
      protein: acc.protein + log.totalNutrition.protein,
      fats: acc.fats + log.totalNutrition.fats,
      carbs: acc.carbs + log.totalNutrition.carbs,
    ),
  );

  return Nutrition(
    calories: (total.calories / last7Days.length).round(),
    protein: (total.protein / last7Days.length).round(),
    fats: (total.fats / last7Days.length).round(),
    carbs: (total.carbs / last7Days.length).round(),
  );
}

int calculateGoalProgress(Nutrition current, UserGoals goals) {
  final calorieProgress = (current.calories / goals.dailyCalories) * 100;
  final proteinProgress = (current.protein / goals.dailyProtein) * 100;
  final fatsProgress = (current.fats / goals.dailyFats) * 100;
  final carbsProgress = (current.carbs / goals.dailyCarbs) * 100;

  final averageProgress =
      (calorieProgress + proteinProgress + fatsProgress + carbsProgress) / 4;

  return averageProgress.round().clamp(0, 100);
}

UserStats checkAchievements(UserStats stats) {
  final achievements = List<Achievement>.from(stats.achievements);

  // Achievement: First meal logged
  final firstMealAchievement =
      achievements.firstWhere((a) => a.id == 'first-meal', orElse: () => achievements.first);
  if (!firstMealAchievement.unlocked) {
    final hasAnyMeal = stats.weeklyLogs.any((log) => log.meals.isNotEmpty);
    if (hasAnyMeal) {
      final index = achievements.indexOf(firstMealAchievement);
      achievements[index] = firstMealAchievement.copyWith(
        unlocked: true,
        unlockedDate: DateTime.now(),
      );
    }
  }

  // Achievement: 7 day streak
  final streakAchievement =
      achievements.firstWhere((a) => a.id == 'week-streak', orElse: () => achievements.first);
  if (!streakAchievement.unlocked) {
    if (stats.currentStreak >= 7) {
      final index = achievements.indexOf(streakAchievement);
      achievements[index] = streakAchievement.copyWith(
        unlocked: true,
        unlockedDate: DateTime.now(),
      );
    }
  }

  // Achievement: 30 days logged
  final thirtyDaysAchievement =
      achievements.firstWhere((a) => a.id == 'thirty-days', orElse: () => achievements.first);
  if (!thirtyDaysAchievement.unlocked) {
    if (stats.totalDaysLogged >= 30) {
      final index = achievements.indexOf(thirtyDaysAchievement);
      achievements[index] = thirtyDaysAchievement.copyWith(
        unlocked: true,
        unlockedDate: DateTime.now(),
      );
    }
  }

  // Achievement: Hit goal 5 times
  final goalAchievement =
      achievements.firstWhere((a) => a.id == 'goal-master', orElse: () => achievements.first);
  if (!goalAchievement.unlocked) {
    final daysHitGoal = stats.weeklyLogs.where((log) {
      final progress = calculateGoalProgress(log.totalNutrition, stats.goals);
      return progress >= 90 && progress <= 110;
    }).length;

    if (daysHitGoal >= 5) {
      final index = achievements.indexOf(goalAchievement);
      achievements[index] = goalAchievement.copyWith(
        unlocked: true,
        unlockedDate: DateTime.now(),
      );
    }
  }

  return stats.copyWith(achievements: achievements);
}

List<Meal> getTodaysMeals(List<DailyLog> logs) {
  final today = DateTime.now().toIso8601String().split('T')[0];
  final todayLog = logs.firstWhere(
    (log) => log.date == today,
    orElse: () => DailyLog(
      date: today,
      meals: [],
      totalNutrition: Nutrition(calories: 0, protein: 0, fats: 0, carbs: 0),
      completed: false,
    ),
  );

  return todayLog.meals;
}
