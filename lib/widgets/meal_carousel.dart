import 'package:flutter/material.dart';
import '../models/stats.dart';

class MealCarousel extends StatefulWidget {
  final List<Meal> meals;

  const MealCarousel({
    super.key,
    required this.meals,
  });

  @override
  State<MealCarousel> createState() => _MealCarouselState();
}

class _MealCarouselState extends State<MealCarousel>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  bool _isTransitioning = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    if (widget.meals.length > 1) {
      _startAutoPlay();
    }
  }

  void _startAutoPlay() {
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted && widget.meals.length > 1) {
        setState(() {
          _isTransitioning = true;
        });
        _animationController.forward().then((_) {
          if (mounted) {
            setState(() {
              _currentIndex = (_currentIndex + 1) % widget.meals.length;
              _isTransitioning = false;
            });
            _animationController.reset();
            _startAutoPlay();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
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

  Color _getMealColor(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return Colors.orange;
      case MealType.lunch:
        return Colors.yellow;
      case MealType.dinner:
        return Colors.purple;
      case MealType.snack:
        return Colors.green;
    }
  }

  String _getMealTypeLabel(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return 'BREAKFAST';
      case MealType.lunch:
        return 'LUNCH';
      case MealType.dinner:
        return 'DINNER';
      case MealType.snack:
        return 'SNACK';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.meals.isEmpty) {
      final isSmallScreen = MediaQuery.of(context).size.width < 600;
      return Container(
        padding: EdgeInsets.all(isSmallScreen ? 48 : 64),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.grey.shade50,
              Colors.grey.shade100,
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.grey.shade200,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.coffee,
                size: 40,
                color: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No meals logged today',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF222222),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Start your day by logging your first meal in the planner',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
                fontWeight: FontWeight.w300,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    final currentMeal = widget.meals[_currentIndex];
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Column(
      children: [
        AnimatedOpacity(
          opacity: _isTransitioning ? 0.0 : 1.0,
          duration: const Duration(milliseconds: 500),
          child: AnimatedScale(
            scale: _isTransitioning ? 0.95 : 1.0,
            duration: const Duration(milliseconds: 500),
            child: Container(
              height: isSmallScreen ? 256 : 320,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(isSmallScreen ? 16 : 24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    currentMeal.image,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.4),
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Padding(
                      padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isSmallScreen ? 12 : 16,
                              vertical: isSmallScreen ? 6 : 8,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  _getMealColor(currentMeal.type),
                                  _getMealColor(currentMeal.type)
                                      .withOpacity(0.8),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _getMealIcon(currentMeal.type),
                                  size: isSmallScreen ? 12 : 16,
                                  color: Colors.white,
                                ),
                                SizedBox(width: isSmallScreen ? 6 : 8),
                                Text(
                                  _getMealTypeLabel(currentMeal.type),
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 10 : 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: isSmallScreen ? 12 : 16),
                          Text(
                            currentMeal.name,
                            style: TextStyle(
                              fontSize: isSmallScreen ? 24 : 32,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.5),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: isSmallScreen ? 12 : 16),
                          Row(
                            children: [
                              Expanded(
                                child: _buildNutritionCard(
                                  icon: Icons.local_fire_department,
                                  label: 'Calories',
                                  value: currentMeal.nutrition.calories
                                      .toString(),
                                  color: Colors.orange.shade300,
                                  isSmallScreen: isSmallScreen,
                                ),
                              ),
                              SizedBox(width: isSmallScreen ? 4 : 8),
                              Expanded(
                                child: _buildNutritionCard(
                                  icon: Icons.fitness_center,
                                  label: 'Protein',
                                  value:
                                      '${currentMeal.nutrition.protein}g',
                                  color: Colors.blue.shade300,
                                  isSmallScreen: isSmallScreen,
                                ),
                              ),
                              SizedBox(width: isSmallScreen ? 4 : 8),
                              Expanded(
                                child: _buildNutritionCard(
                                  icon: Icons.water_drop,
                                  label: 'Fats',
                                  value: '${currentMeal.nutrition.fats}g',
                                  color: Colors.cyan.shade300,
                                  isSmallScreen: isSmallScreen,
                                ),
                              ),
                              SizedBox(width: isSmallScreen ? 4 : 8),
                              Expanded(
                                child: _buildNutritionCard(
                                  icon: Icons.breakfast_dining,
                                  label: 'Carbs',
                                  value: '${currentMeal.nutrition.carbs}g',
                                  color: Colors.amber.shade300,
                                  isSmallScreen: isSmallScreen,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (widget.meals.length > 1) ...[
          SizedBox(height: isSmallScreen ? 12 : 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.meals.length,
              (index) => GestureDetector(
                onTap: () {
                  setState(() {
                    _isTransitioning = true;
                  });
                  _animationController.forward().then((_) {
                    if (mounted) {
                      setState(() {
                        _currentIndex = index;
                        _isTransitioning = false;
                      });
                      _animationController.reset();
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: index == _currentIndex
                      ? (isSmallScreen ? 24 : 32)
                      : (isSmallScreen ? 6 : 8),
                  height: isSmallScreen ? 6 : 8,
                  margin: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 3 : 4,
                  ),
                  decoration: BoxDecoration(
                    color: index == _currentIndex
                        ? const Color(0xFFA8E6A1)
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildNutritionCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required bool isSmallScreen,
  }) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 8 : 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(isSmallScreen ? 12 : 16),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, size: isSmallScreen ? 16 : 20, color: color),
          SizedBox(height: isSmallScreen ? 2 : 4),
          Text(
            label,
            style: TextStyle(
              fontSize: isSmallScreen ? 9 : 10,
              color: Colors.white.withOpacity(0.8),
              fontWeight: FontWeight.w300,
            ),
          ),
          SizedBox(height: isSmallScreen ? 2 : 4),
          Text(
            value,
            style: TextStyle(
              fontSize: isSmallScreen ? 14 : 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

