import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/meal_carousel.dart';
import '../widgets/nutrition_ring.dart';
import '../providers/stats_provider.dart';
import '../utils/app_text_styles.dart';

class DashboardPage extends StatelessWidget {
  final Function(String) onNavigate;

  const DashboardPage({
    super.key,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (context, statsProvider, _) {
        final stats = statsProvider.stats;
        final todayNutrition = statsProvider.getTodaysNutrition();
        final weeklyAverage = statsProvider.getWeeklyAverage();
        final goalProgress = statsProvider.getGoalProgress();
        final todaysMeals = statsProvider.getTodaysMealsList();
        final dailyCompletion = statsProvider.getDailyCompletionStats();
        final currentStreak = statsProvider.getCurrentStreak();
        final weeklyCompletionData = statsProvider.getWeeklyCompletionData();

        final daysWithProgress = weeklyCompletionData
            .where((d) => (d['completed'] as int) > 0)
            .length;

        final allMealsCompleted = (dailyCompletion['completed'] as int) ==
                (dailyCompletion['total'] as int) &&
            (dailyCompletion['total'] as int) > 0;

        final isSmallScreen = MediaQuery.of(context).size.width < 600;

        return Scaffold(
          backgroundColor: const Color(0xFFF9FAFB),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Header Section
                        Container(
                          padding: EdgeInsets.fromLTRB(
                            isSmallScreen ? 24 : 32,
                            isSmallScreen ? 32 : 40,
                            isSmallScreen ? 24 : 32,
                            isSmallScreen ? 24 : 32,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                const Color(0xFFA8E6A1),
                                const Color(0xFF8FD687),
                              ],
                            ),
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(32),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _getFormattedDate(),
                                          style: AppTextStyles.light(
                                            fontSize: isSmallScreen ? 14 : 16,
                                            color: Colors.white.withOpacity(0.8),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'Welcome back, Liza! 👋',
                                          style: AppTextStyles.extraBold(
                                            fontSize: isSmallScreen ? 24 : 28,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          allMealsCompleted
                                              ? 'Perfect! All meals completed today! 🎉'
                                              : (dailyCompletion['completed']
                                                          as int) >
                                                      0
                                                  ? 'Great progress! ${dailyCompletion['completed']} of ${dailyCompletion['total']} meals done.'
                                                  : "Ready to start your day? Let's log some meals!",
                                          style: AppTextStyles.light(
                                            fontSize: isSmallScreen ? 14 : 16,
                                            color: Colors.white.withOpacity(0.9),
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => onNavigate('/profile'),
                                    child: Container(
                                      width: isSmallScreen ? 48 : 56,
                                      height: isSmallScreen ? 48 : 56,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: Colors.white.withOpacity(0.3),
                                          width: 2,
                                        ),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(14),
                                        child: Image.network(
                                          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100&h=100&fit=crop',
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              // Stats Cards
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.whatshot,
                                      value: '$currentStreak days',
                                      label: 'Streak',
                                      gradient: [
                                        Colors.orange.shade400,
                                        Colors.red.shade500,
                                      ],
                                      isSmallScreen: isSmallScreen,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.flag,
                                      value: '$goalProgress%',
                                      label: 'Goal Progress',
                                      gradient: [
                                        const Color(0xFFA8E6A1),
                                        const Color(0xFF8FD687),
                                      ],
                                      isSmallScreen: isSmallScreen,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.star,
                                      value: '$daysWithProgress',
                                      label: 'Days Active',
                                      gradient: [
                                        Colors.yellow.shade400,
                                        Colors.orange.shade500,
                                      ],
                                      isSmallScreen: isSmallScreen,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Today's Meals Section
                        Padding(
                          padding: EdgeInsets.all(isSmallScreen ? 24 : 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Today's Meals",
                                          style: AppTextStyles.bold(
                                            fontSize: isSmallScreen ? 20 : 24,
                                            color: const Color(0xFF222222),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${todayNutrition.calories} / ${stats.goals.dailyCalories} kcal',
                                          style: AppTextStyles.light(
                                            fontSize: 14,
                                            color: Colors.grey.shade500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () => onNavigate('/planner'),
                                    child: Text(
                                      'View All',
                                      style: AppTextStyles.bold(
                                        fontSize: 14,
                                        color: const Color(0xFFA8E6A1),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              if (allMealsCompleted)
                                _buildCompletionCard(
                                  todayNutrition.calories,
                                  isSmallScreen: isSmallScreen,
                                )
                              else
                                MealCarousel(meals: todaysMeals),
                            ],
                          ),
                        ),

                        // Weekly Progress Section
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isSmallScreen ? 24 : 32,
                          ),
                          child: Container(
                            padding: EdgeInsets.all(isSmallScreen ? 24 : 32),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: isSmallScreen ? 48 : 56,
                                      height: isSmallScreen ? 48 : 56,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            const Color(0xFFA8E6A1),
                                            const Color(0xFF8FD687),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                  child: const Icon(
                                    Icons.show_chart,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Weekly Progress',
                                            style: AppTextStyles.bold(
                                              fontSize: isSmallScreen ? 18 : 20,
                                              color: const Color(0xFF222222),
                                            ),
                                          ),
                                          Text(
                                            'Based on completed meals',
                                            style: AppTextStyles.light(
                                              fontSize: 14,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (goalProgress >= 90 && goalProgress <= 110)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFA8E6A1),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          'On Track',
                                          style: AppTextStyles.bold(
                                            fontSize: 12,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                GridView.count(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 1.1,
                                  children: [
                                    NutritionRing(
                                      label: 'Calories',
                                      value: weeklyAverage.calories.toDouble(),
                                      max: stats.goals.dailyCalories.toDouble(),
                                      unit: '',
                                      icon: const Icon(
                                        Icons.whatshot,
                                        color: Color(0xFFA8E6A1),
                                        size: 24,
                                      ),
                                    ),
                                    NutritionRing(
                                      label: 'Protein',
                                      value: weeklyAverage.protein.toDouble(),
                                      max: stats.goals.dailyProtein.toDouble(),
                                      unit: 'g',
                                      icon: const Icon(
                                        Icons.fitness_center,
                                        color: Color(0xFFA8E6A1),
                                        size: 24,
                                      ),
                                    ),
                                    NutritionRing(
                                      label: 'Fats',
                                      value: weeklyAverage.fats.toDouble(),
                                      max: stats.goals.dailyFats.toDouble(),
                                      unit: 'g',
                                      icon: const Icon(
                                        Icons.opacity,
                                        color: Color(0xFFA8E6A1),
                                        size: 24,
                                      ),
                                    ),
                                    NutritionRing(
                                      label: 'Carbs',
                                      value: weeklyAverage.carbs.toDouble(),
                                      max: stats.goals.dailyCarbs.toDouble(),
                                      unit: 'g',
                                      icon: const Icon(
                                        Icons.bakery_dining,
                                        color: Color(0xFFA8E6A1),
                                        size: 24,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Achievement Section
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            isSmallScreen ? 24 : 32,
                            16,
                            isSmallScreen ? 24 : 32,
                            100,
                          ),
                          child: Container(
                            padding: EdgeInsets.all(isSmallScreen ? 24 : 32),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  const Color(0xFFA8E6A1).withOpacity(0.1),
                                  const Color(0xFF8FD687).withOpacity(0.1),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: const Color(0xFFA8E6A1).withOpacity(0.2),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: isSmallScreen ? 48 : 56,
                                  height: isSmallScreen ? 48 : 56,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        const Color(0xFFA8E6A1),
                                        const Color(0xFF8FD687),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.military_tech,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            currentStreak >= 7
                                                ? 'Amazing Streak! 🔥'
                                                : daysWithProgress >= 5
                                                    ? 'Great Progress!'
                                                    : 'Keep Going!',
                                            style: AppTextStyles.bold(
                                              fontSize: isSmallScreen ? 16 : 18,
                                              color: const Color(0xFF222222),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            currentStreak >= 7
                                                ? "You've completed $currentStreak days in a row! Keep up the amazing work!"
                                                : daysWithProgress >= 5
                                                    ? "You've logged meals for $daysWithProgress days this week. You're doing great!"
                                                    : "You've started logging meals! Keep going to reach your 10-day milestone.",
                                            style: AppTextStyles.light(
                                              fontSize: 14,
                                              color: Colors.grey.shade600,
                                            ),
                                            maxLines: 3,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                BottomNav(
                  currentPath: '/dashboard',
                  onNavigate: onNavigate,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required List<Color> gradient,
    required bool isSmallScreen,
  }) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: isSmallScreen ? 40 : 48,
            height: isSmallScreen ? 40 : 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: isSmallScreen ? 20 : 24),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: AppTextStyles.bold(
              fontSize: isSmallScreen ? 18 : 20,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.light(
              fontSize: isSmallScreen ? 12 : 14,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletionCard(int calories, {required bool isSmallScreen}) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 32 : 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFA8E6A1),
            const Color(0xFF8FD687),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: isSmallScreen ? 64 : 80,
            height: isSmallScreen ? 64 : 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.party_mode,
              size: 40,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Congratulations! 🎉',
            style: AppTextStyles.extraBold(
              fontSize: isSmallScreen ? 20 : 24,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "You've completed all your meals for today!",
            style: AppTextStyles.light(
              fontSize: isSmallScreen ? 14 : 16,
              color: Colors.white.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
              ),
            ),
            child: Column(
              children: [
                Text(
                  '$calories kcal',
                  style: AppTextStyles.bold(
                    fontSize: isSmallScreen ? 20 : 24,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Total nutrition achieved',
                  style: AppTextStyles.light(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    final weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }
}

