import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../utils/meals_data.dart';
import '../models/stats.dart';
import '../utils/app_text_styles.dart';

class AddMealsPage extends StatefulWidget {
  final Function(String) onNavigate;
  final String? dayId;
  final Function(String, String)? onSelectMeal;

  const AddMealsPage({
    super.key,
    required this.onNavigate,
    this.dayId,
    this.onSelectMeal,
  });

  @override
  State<AddMealsPage> createState() => _AddMealsPageState();
}

class _AddMealsPageState extends State<AddMealsPage> {
  String _selectedCategory = 'all';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    final meals = _selectedCategory == 'all'
        ? getAllLibraryMeals()
        : getMealsByType(_getMealTypeFromCategory(_selectedCategory));

    final filteredMeals = meals.where((item) {
      return item.meal.name
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
    }).toList();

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
                                  Icons.set_meal,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Meals',
                                      style: AppTextStyles.extraBold(
                                        fontSize: isSmallScreen ? 24 : 28,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      'Browse available meals',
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
                          // Search Bar
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.5),
                                width: 2,
                              ),
                            ),
                            child: TextField(
                              onChanged: (value) {
                                setState(() {
                                  _searchQuery = value;
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'Search meals...',
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: Colors.grey.shade400,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Category Filter
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildCategoryChip('all', 'All Meals', null),
                            const SizedBox(width: 8),
                            _buildCategoryChip(
                              'breakfast',
                              'Breakfast',
                              Icons.coffee,
                            ),
                            const SizedBox(width: 8),
                            _buildCategoryChip(
                              'lunch',
                              'Lunch',
                              Icons.wb_sunny,
                            ),
                            const SizedBox(width: 8),
                            _buildCategoryChip(
                              'dinner',
                              'Dinner',
                              Icons.nightlight_round,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Coming Soon Banner
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFFA8E6A1).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFFA8E6A1).withOpacity(0.2),
                          ),
                        ),
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w300,
                            ),
                            children: const [
                              TextSpan(text: '💡 '),
                              TextSpan(
                                text: 'Coming Soon: ',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              TextSpan(
                                text:
                                    'Create your own custom meals with personalized ingredients and nutrition info!',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Meals Grid
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: filteredMeals.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.all(48),
                              child: Text(
                                'No meals found',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey.shade500,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            )
                          : GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 0.75,
                              ),
                              itemCount: filteredMeals.length,
                              itemBuilder: (context, index) {
                                final item = filteredMeals[index];
                                return _buildMealCard(item);
                              },
                            ),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
            BottomNav(
              currentPath: '/add-meals',
              onNavigate: widget.onNavigate,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(
    String value,
    String label,
    IconData? icon,
  ) {
    final isSelected = _selectedCategory == value;
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16),
            const SizedBox(width: 4),
          ],
          Text(label),
        ],
      ),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedCategory = value;
        });
      },
      selectedColor: const Color(0xFFA8E6A1),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.grey.shade600,
        fontWeight: FontWeight.w600,
        fontSize: 14,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }

  Widget _buildMealCard(MealLibraryItem item) {
    return GestureDetector(
      onTap: () {
        if (widget.dayId != null && widget.onSelectMeal != null) {
          widget.onSelectMeal!(widget.dayId!, item.id);
          widget.onNavigate('/planner');
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade100),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Image.network(
                      item.meal.image,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _getMealIcon(item.meal.type),
                        size: 18,
                        color: const Color(0xFFA8E6A1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.meal.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF222222),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${item.meal.nutrition.calories} kcal',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade500,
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

  IconData _getMealIcon(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return Icons.coffee;
      case MealType.lunch:
        return Icons.wb_sunny;
      case MealType.dinner:
        return Icons.nightlight_round;
      case MealType.snack:
        return Icons.coffee;
    }
  }

  MealType _getMealTypeFromCategory(String category) {
    switch (category) {
      case 'breakfast':
        return MealType.breakfast;
      case 'lunch':
        return MealType.lunch;
      case 'dinner':
        return MealType.dinner;
      default:
        return MealType.breakfast;
    }
  }
}

