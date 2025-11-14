import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/meal_selection_modal.dart';
import '../providers/stats_provider.dart';
import '../models/stats.dart';
import '../utils/app_text_styles.dart';

class WeeklyPlannerPage extends StatefulWidget {
  final Function(String) onNavigate;

  const WeeklyPlannerPage({
    super.key,
    required this.onNavigate,
  });

  @override
  State<WeeklyPlannerPage> createState() => _WeeklyPlannerPageState();
}

class _WeeklyPlannerPageState extends State<WeeklyPlannerPage> {
  String _selectedDay = _getCurrentDay();
  String? _selectedDayId;
  MealType? _selectedMealType;

  static String _getCurrentDay() {
    final dayOfWeek = DateTime.now().weekday;
    final dayMap = {
      1: 'Mon',
      2: 'Tue',
      3: 'Wed',
      4: 'Thu',
      5: 'Fri',
      6: 'Sat',
      7: 'Sun',
    };
    return dayMap[dayOfWeek] ?? 'Mon';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (context, statsProvider, _) {
        final stats = statsProvider.stats;
        final currentMealIds = _getMealIdsForDay(_selectedDay);
        final currentMeals = currentMealIds
            .map((id) => statsProvider.getMealById(id))
            .whereType<Meal>()
            .toList();

        final completedCount = currentMealIds
            .where((id) =>
                statsProvider.mealCompletionStates[id] == true &&
                stats.mealAssignments[id] != null &&
                stats.mealAssignments[id]!.isNotEmpty)
            .length;

        final totalCalories = currentMeals
            .where((meal) =>
                statsProvider.mealCompletionStates[meal.id] == true)
            .fold<int>(
                0, (sum, meal) => sum + meal.nutrition.calories);

        final totalProtein = currentMeals
            .where((meal) =>
                statsProvider.mealCompletionStates[meal.id] == true)
            .fold<int>(0, (sum, meal) => sum + meal.nutrition.protein);

        final assignedMealIds = currentMealIds
            .where((id) =>
                stats.mealAssignments[id] != null &&
                stats.mealAssignments[id]!.isNotEmpty)
            .length;
        final completionPercentage = assignedMealIds > 0
            ? ((completedCount / assignedMealIds) * 100).round()
            : 0;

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
                                children: [
                                  Container(
                                    width: isSmallScreen ? 48 : 56,
                                    height: isSmallScreen ? 48 : 56,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Icon(
                                      Icons.calendar_today,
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
                                          'Weekly Plan',
                                          style: AppTextStyles.extraBold(
                                            fontSize: isSmallScreen ? 24 : 28,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          'Your meal schedule',
                                          style: AppTextStyles.light(
                                            fontSize: isSmallScreen ? 12 : 14,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Container(
                                padding:
                                    EdgeInsets.all(isSmallScreen ? 16 : 20),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: isSmallScreen ? 40 : 48,
                                          height: isSmallScreen ? 40 : 48,
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.calendar_today,
                                            color: Color(0xFFA8E6A1),
                                            size: 24,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '$totalCalories kcal',
                                              style: AppTextStyles.bold(
                                                fontSize: isSmallScreen ? 18 : 20,
                                                color: Colors.white,
                                              ),
                                            ),
                                            Text(
                                              'Completed today',
                                              style: AppTextStyles.light(
                                                fontSize: isSmallScreen ? 12 : 14,
                                                color: Colors.white.withOpacity(0.8),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '$totalProtein g',
                                          style: AppTextStyles.bold(
                                            fontSize: isSmallScreen ? 18 : 20,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          'Protein',
                                          style: AppTextStyles.light(
                                            fontSize: isSmallScreen ? 12 : 14,
                                            color: Colors.white.withOpacity(0.8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      '$completedCount of ${currentMealIds.where((id) => stats.mealAssignments[id] != null && stats.mealAssignments[id]!.isNotEmpty).length} meals completed',
                                      style: TextStyle(
                                        fontSize: isSmallScreen ? 14 : 16,
                                        color: Colors.white.withOpacity(0.9),
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '$completionPercentage%',
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 14 : 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Container(
                                height: 8,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: completionPercentage / 100,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Day Selector
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Row(
                              children: _buildDayChips(statsProvider),
                            ),
                          ),
                        ),

                        // Meals List
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            children: currentMealIds.asMap().entries.map((entry) {
                              final index = entry.key;
                              final dayId = entry.value;
                              final meal = statsProvider.getMealById(dayId);
                              final mealLabels = ['Breakfast', 'Lunch', 'Dinner'];
                              final mealTimes = ['8:00 AM', '12:30 PM', '7:00 PM'];

                              if (meal == null) {
                                return _buildEmptyMealSlot(
                                  dayId,
                                  mealLabels[index],
                                  mealTimes[index],
                                );
                              }

                              final isCompleted =
                                  statsProvider.mealCompletionStates[dayId] ==
                                      true;

                              return _buildMealCard(
                                meal,
                                isCompleted,
                                dayId,
                                index,
                                mealLabels[index],
                                mealTimes[index],
                                statsProvider,
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
                BottomNav(
                  currentPath: '/planner',
                  onNavigate: widget.onNavigate,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showMealSelectionModal() {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black.withOpacity(0.5),
        pageBuilder: (context, animation, secondaryAnimation) {
          return MealSelectionModal(
            isOpen: true,
            onClose: () {
              Navigator.of(context).pop();
              setState(() {
                _selectedDayId = null;
                _selectedMealType = null;
              });
            },
            onSelectMeal: (mealLibraryId) {
              if (_selectedDayId != null) {
                Provider.of<StatsProvider>(context, listen: false)
                    .assignMeal(_selectedDayId!, mealLibraryId);
              }
              Navigator.of(context).pop();
              setState(() {
                _selectedDayId = null;
                _selectedMealType = null;
              });
            },
            currentMealType: _selectedMealType,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  List<String> _getMealIdsForDay(String day) {
    final dayPrefix = day.toLowerCase();
    return ['$dayPrefix-1', '$dayPrefix-2', '$dayPrefix-3'];
  }

  List<Widget> _buildDayChips(StatsProvider statsProvider) {
    final days = [
      {'short': 'Mon', 'date': '15'},
      {'short': 'Tue', 'date': '16'},
      {'short': 'Wed', 'date': '17'},
      {'short': 'Thu', 'date': '18'},
      {'short': 'Fri', 'date': '19'},
      {'short': 'Sat', 'date': '20'},
      {'short': 'Sun', 'date': '21'},
    ];

    return days.map((day) {
      final dayShort = day['short'] as String;
      final isSelected = _selectedDay == dayShort;
      final mealIds = _getMealIdsForDay(dayShort);
      final completedCount = mealIds
          .where((id) =>
              statsProvider.mealCompletionStates[id] == true &&
              statsProvider.stats.mealAssignments[id] != null &&
              statsProvider.stats.mealAssignments[id]!.isNotEmpty)
          .length;
      final totalAssigned = mealIds
          .where((id) =>
              statsProvider.stats.mealAssignments[id] != null &&
              statsProvider.stats.mealAssignments[id]!.isNotEmpty)
          .length;
      final isComplete = completedCount == totalAssigned && totalAssigned > 0;

      return GestureDetector(
        onTap: () {
          setState(() {
            _selectedDay = dayShort;
          });
        },
        child: Container(
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFFA8E6A1)
                : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFFA8E6A1)
                  : Colors.grey.shade200,
            ),
          ),
          child: Column(
            children: [
              Text(
                dayShort,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.white : Colors.grey.shade600,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                day['date'] as String,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : Colors.grey.shade600,
                ),
              ),
              if (isComplete)
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: Color(0xFFA8E6A1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }).toList();
  }

  Widget _buildEmptyMealSlot(
    String dayId,
    String mealLabel,
    String mealTime,
  ) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDayId = dayId;
          final slotNumber = int.parse(dayId.split('-')[1]);
          _selectedMealType = slotNumber == 1
              ? MealType.breakfast
              : slotNumber == 2
                  ? MealType.lunch
                  : MealType.dinner;
        });
        _showMealSelectionModal();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.grey.shade200,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.grey.shade50,
                    Colors.grey.shade100,
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.add,
                size: 40,
                color: Colors.grey,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        mealLabel.toUpperCase(),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade400,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '•',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        mealTime,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade400,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add $mealLabel',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade400,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap to choose a meal',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade400,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMealCard(
    Meal meal,
    bool isCompleted,
    String dayId,
    int index,
    String mealLabel,
    String mealTime,
    StatsProvider statsProvider,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isCompleted
              ? const Color(0xFFA8E6A1)
              : Colors.grey.shade100,
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                widget.onNavigate('/meal/$dayId');
              },
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      meal.image,
                      width: 96,
                      height: 96,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: Color(0xFFA8E6A1),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (isCompleted)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFA8E6A1).withOpacity(0.3),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.check_circle,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          mealLabel.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFA8E6A1),
                            letterSpacing: 1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        '•',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          mealTime,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w300,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    meal.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isCompleted
                          ? Colors.grey.shade400
                          : const Color(0xFF222222),
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      _buildNutritionDot(Colors.orange, meal.nutrition.calories,
                          'kcal', isCompleted),
                      _buildNutritionDot(Colors.blue, meal.nutrition.protein,
                          'g protein', isCompleted),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {
                          widget.onNavigate('/meal/$dayId');
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'View Details',
                              style: TextStyle(
                                color: Color(0xFFA8E6A1),
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.chevron_right,
                              size: 16,
                              color: Color(0xFFA8E6A1),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '•',
                        style: TextStyle(color: Colors.grey.shade300),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _selectedDayId = dayId;
                            final slotNumber = int.parse(dayId.split('-')[1]);
                            _selectedMealType = slotNumber == 1
                                ? MealType.breakfast
                                : slotNumber == 2
                                    ? MealType.lunch
                                    : MealType.dinner;
                          });
                          _showMealSelectionModal();
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Change',
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionDot(Color color, int value, String unit, bool isCompleted) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: isCompleted ? Colors.grey.shade300 : color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '$value $unit',
          style: TextStyle(
            fontSize: 12,
            color: isCompleted ? Colors.grey.shade400 : Colors.grey.shade600,
            fontWeight: FontWeight.w300,
          ),
        ),
      ],
    );
  }
}

