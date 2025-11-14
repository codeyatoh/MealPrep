class UserGoals {
  final int dailyCalories;
  final int dailyProtein;
  final int dailyFats;
  final int dailyCarbs;

  UserGoals({
    required this.dailyCalories,
    required this.dailyProtein,
    required this.dailyFats,
    required this.dailyCarbs,
  });

  UserGoals copyWith({
    int? dailyCalories,
    int? dailyProtein,
    int? dailyFats,
    int? dailyCarbs,
  }) {
    return UserGoals(
      dailyCalories: dailyCalories ?? this.dailyCalories,
      dailyProtein: dailyProtein ?? this.dailyProtein,
      dailyFats: dailyFats ?? this.dailyFats,
      dailyCarbs: dailyCarbs ?? this.dailyCarbs,
    );
  }
}

class Nutrition {
  final int calories;
  final int protein;
  final int fats;
  final int carbs;

  Nutrition({
    required this.calories,
    required this.protein,
    required this.fats,
    required this.carbs,
  });
}

class Meal {
  final String id;
  final String name;
  final MealType type;
  final String image;
  final Nutrition nutrition;
  final DateTime timestamp;

  Meal({
    required this.id,
    required this.name,
    required this.type,
    required this.image,
    required this.nutrition,
    required this.timestamp,
  });

  Meal copyWith({
    String? id,
    String? name,
    MealType? type,
    String? image,
    Nutrition? nutrition,
    DateTime? timestamp,
  }) {
    return Meal(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      image: image ?? this.image,
      nutrition: nutrition ?? this.nutrition,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

class DailyLog {
  final String date;
  final List<Meal> meals;
  final Nutrition totalNutrition;
  final bool completed;

  DailyLog({
    required this.date,
    required this.meals,
    required this.totalNutrition,
    required this.completed,
  });

  DailyLog copyWith({
    String? date,
    List<Meal>? meals,
    Nutrition? totalNutrition,
    bool? completed,
  }) {
    return DailyLog(
      date: date ?? this.date,
      meals: meals ?? this.meals,
      totalNutrition: totalNutrition ?? this.totalNutrition,
      completed: completed ?? this.completed,
    );
  }
}

class Achievement {
  final String id;
  final String name;
  final String description;
  final bool unlocked;
  final DateTime? unlockedDate;

  Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.unlocked,
    this.unlockedDate,
  });

  Achievement copyWith({
    String? id,
    String? name,
    String? description,
    bool? unlocked,
    DateTime? unlockedDate,
  }) {
    return Achievement(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      unlocked: unlocked ?? this.unlocked,
      unlockedDate: unlockedDate ?? this.unlockedDate,
    );
  }
}

class UserStats {
  final int currentStreak;
  final int longestStreak;
  final int totalDaysLogged;
  final List<Achievement> achievements;
  final List<DailyLog> weeklyLogs;
  final UserGoals goals;
  final Map<String, String> mealAssignments;

  UserStats({
    required this.currentStreak,
    required this.longestStreak,
    required this.totalDaysLogged,
    required this.achievements,
    required this.weeklyLogs,
    required this.goals,
    required this.mealAssignments,
  });

  UserStats copyWith({
    int? currentStreak,
    int? longestStreak,
    int? totalDaysLogged,
    List<Achievement>? achievements,
    List<DailyLog>? weeklyLogs,
    UserGoals? goals,
    Map<String, String>? mealAssignments,
  }) {
    return UserStats(
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      totalDaysLogged: totalDaysLogged ?? this.totalDaysLogged,
      achievements: achievements ?? this.achievements,
      weeklyLogs: weeklyLogs ?? this.weeklyLogs,
      goals: goals ?? this.goals,
      mealAssignments: mealAssignments ?? this.mealAssignments,
    );
  }
}

enum MealType {
  breakfast,
  lunch,
  dinner,
  snack;

  String get name => toString().split('.').last;
}

