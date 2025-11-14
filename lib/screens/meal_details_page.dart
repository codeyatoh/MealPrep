import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/stats_provider.dart';
import '../models/stats.dart';
import '../widgets/ingredient_card.dart';
import '../utils/app_text_styles.dart';

class MealDetailsPage extends StatelessWidget {
  final String mealId;
  final VoidCallback onBack;

  const MealDetailsPage({
    super.key,
    required this.mealId,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (context, statsProvider, _) {
        final meal = statsProvider.getMealById(mealId);
        final isCompleted =
            statsProvider.mealCompletionStates[mealId] == true;

        if (meal == null) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Meal not found',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF222222),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "This meal doesn't exist or has been removed.",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: onBack,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA8E6A1),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text('Back to Planner'),
                  ),
                ],
              ),
            ),
          );
        }

        final mealTypeLabel = _getMealTypeLabel(meal.type);
        final ingredients = _getIngredientsForMealType(meal.type);
        final instructions = _getInstructionsForMealType(meal.type);

        return Scaffold(
          backgroundColor: const Color(0xFFF9FAFB),
          body: Stack(
            children: [
              // Background Image
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 300,
                child: Image.network(
                  meal.image,
                  fit: BoxFit.cover,
                ),
              ),

              // Back Button
              Positioned(
                top: MediaQuery.of(context).padding.top + 8,
                left: 16,
                child: IconButton(
                  icon: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF222222),
                      size: 20,
                    ),
                  ),
                  onPressed: onBack,
                ),
              ),

              // Rounded Content Container
              Positioned.fill(
                top: 240,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Meal Info
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFA8E6A1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            mealTypeLabel.toUpperCase(),
                            style: AppTextStyles.bold(
                              fontSize: 12,
                              color: Colors.white,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          meal.name,
                          style: AppTextStyles.extraBold(
                            fontSize: 28,
                            color: const Color(0xFF222222),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${meal.nutrition.calories} kcal per serving',
                          style: AppTextStyles.light(
                            fontSize: 16,
                            color: Colors.grey.shade500,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Nutrition Info
                        Row(
                          children: [
                            Expanded(
                              child: _buildNutritionCard(
                                icon: Icons.whatshot,
                                label: 'Calories',
                                value: meal.nutrition.calories.toString(),
                                color: Colors.orange,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildNutritionCard(
                                icon: Icons.fitness_center,
                                label: 'Protein',
                                value: '${meal.nutrition.protein}g',
                                color: Colors.blue,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildNutritionCard(
                                icon: Icons.opacity,
                                label: 'Fats',
                                value: '${meal.nutrition.fats}g',
                                color: Colors.cyan,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildNutritionCard(
                                icon: Icons.bakery_dining,
                                label: 'Carbs',
                                value: '${meal.nutrition.carbs}g',
                                color: Colors.amber,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 32),

                        // Ingredients
                        Text(
                          'Ingredients',
                          style: AppTextStyles.bold(
                            fontSize: 20,
                            color: const Color(0xFF222222),
                          ),
                        ),
                        const SizedBox(height: 16),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.75,
                          ),
                          itemCount: ingredients.length,
                          itemBuilder: (context, index) {
                            final ingredient = ingredients[index];
                            return IngredientCard(
                              name: ingredient['name'] as String,
                              amount: ingredient['amount'] as String,
                              image: ingredient['image'] as String,
                            );
                          },
                        ),

                        const SizedBox(height: 32),

                        // Instructions
                        Row(
                          children: [
                            const Icon(
                              Icons.checklist,
                              color: Color(0xFFA8E6A1),
                              size: 24,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Instructions',
                              style: AppTextStyles.bold(
                                fontSize: 20,
                                color: const Color(0xFF222222),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ...instructions.asMap().entries.map((entry) {
                          final index = entry.key;
                          final instruction = entry.value;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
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
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    instruction,
                                    style: AppTextStyles.light(
                                      fontSize: 16,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),

                        const SizedBox(height: 32),

                        // Action Buttons
                        ElevatedButton(
                          onPressed: () {
                            statsProvider.toggleMealCompletion(mealId);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isCompleted
                                ? Colors.grey.shade200
                                : const Color(0xFFA8E6A1),
                            foregroundColor: isCompleted
                                ? Colors.grey.shade600
                                : Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            minimumSize: const Size(double.infinity, 0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                isCompleted
                                    ? Icons.check_circle
                                    : Icons.circle_outlined,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                isCompleted ? 'Meal Completed' : 'Mark as Done',
                                style: AppTextStyles.bold(
                                  fontSize: 16,
                                  color: isCompleted
                                      ? Colors.grey.shade600
                                      : Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Remove Meal'),
                                content: const Text(
                                  'Are you sure you want to remove this meal from your plan?',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      statsProvider.unassignMeal(mealId);
                                      Navigator.of(context).pop();
                                      onBack();
                                    },
                                    child: const Text(
                                      'Remove',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            minimumSize: const Size(double.infinity, 0),
                            side: BorderSide(color: Colors.red.shade200, width: 2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Remove from Plan',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNutritionCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey.shade100,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: AppTextStyles.regular(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.bold(
              fontSize: 16,
              color: const Color(0xFF222222),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  String _getMealTypeLabel(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return 'Breakfast';
      case MealType.lunch:
        return 'Lunch';
      case MealType.dinner:
        return 'Dinner';
      case MealType.snack:
        return 'Snack';
    }
  }

  List<Map<String, String>> _getIngredientsForMealType(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return [
          {
            'name': 'Blueberries',
            'amount': '100g',
            'image':
                'https://images.unsplash.com/photo-1498557850523-fd3d118b962e?w=200&h=200&fit=crop',
          },
          {
            'name': 'Strawberries',
            'amount': '80g',
            'image':
                'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?w=200&h=200&fit=crop',
          },
          {
            'name': 'Greek Yogurt',
            'amount': '200g',
            'image':
                'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=200&h=200&fit=crop',
          },
          {
            'name': 'Granola',
            'amount': '50g',
            'image':
                'https://images.unsplash.com/photo-1526318896980-cf78c088247c?w=200&h=200&fit=crop',
          },
          {
            'name': 'Honey',
            'amount': '1 tbsp',
            'image':
                'https://images.unsplash.com/photo-1558642452-9d2a7deb7f62?w=200&h=200&fit=crop',
          },
          {
            'name': 'Chia Seeds',
            'amount': '1 tbsp',
            'image':
                'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=200&h=200&fit=crop',
          },
        ];
      case MealType.lunch:
        return [
          {
            'name': 'Chicken Breast',
            'amount': '150g',
            'image':
                'https://images.unsplash.com/photo-1604503468506-a8da13d82791?w=200&h=200&fit=crop',
          },
          {
            'name': 'Brown Rice',
            'amount': '100g',
            'image':
                'https://images.unsplash.com/photo-1536304993881-ff6e9eefa2a6?w=200&h=200&fit=crop',
          },
          {
            'name': 'Broccoli',
            'amount': '100g',
            'image':
                'https://images.unsplash.com/photo-1584270354949-c26b0d5b4a0c?w=200&h=200&fit=crop',
          },
          {
            'name': 'Carrots',
            'amount': '80g',
            'image':
                'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=200&h=200&fit=crop',
          },
          {
            'name': 'Olive Oil',
            'amount': '1 tbsp',
            'image':
                'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=200&h=200&fit=crop',
          },
          {
            'name': 'Lemon',
            'amount': '1/2 piece',
            'image':
                'https://images.unsplash.com/photo-1606914469633-bd39206ea739?w=200&h=200&fit=crop',
          },
        ];
      case MealType.dinner:
        return [
          {
            'name': 'Salmon',
            'amount': '150g',
            'image':
                'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=200&h=200&fit=crop',
          },
          {
            'name': 'Quinoa',
            'amount': '100g',
            'image':
                'https://images.unsplash.com/photo-1477754740477-36732d3e4f3e?w=200&h=200&fit=crop',
          },
          {
            'name': 'Asparagus',
            'amount': '100g',
            'image':
                'https://images.unsplash.com/photo-1615485925511-87058e3c2b5a?w=200&h=200&fit=crop',
          },
          {
            'name': 'Cherry Tomatoes',
            'amount': '80g',
            'image':
                'https://images.unsplash.com/photo-1546470427-e26264be0d42?w=200&h=200&fit=crop',
          },
          {
            'name': 'Avocado',
            'amount': '1/2 piece',
            'image':
                'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=200&h=200&fit=crop',
          },
          {
            'name': 'Garlic',
            'amount': '2 cloves',
            'image':
                'https://images.unsplash.com/photo-1604977049386-4405ba0fbc52?w=200&h=200&fit=crop',
          },
        ];
      case MealType.snack:
        return [
          {
            'name': 'Almonds',
            'amount': '30g',
            'image':
                'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=200&h=200&fit=crop',
          },
          {
            'name': 'Apple',
            'amount': '1 medium',
            'image':
                'https://images.unsplash.com/photo-1619546813926-a78fa6372cd2?w=200&h=200&fit=crop',
          },
          {
            'name': 'Greek Yogurt',
            'amount': '100g',
            'image':
                'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=200&h=200&fit=crop',
          },
          {
            'name': 'Berries',
            'amount': '50g',
            'image':
                'https://images.unsplash.com/photo-1498557850523-fd3d118b962e?w=200&h=200&fit=crop',
          },
        ];
    }
  }

  List<String> _getInstructionsForMealType(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return [
          'Add Greek yogurt to a bowl as the base',
          'Arrange fresh blueberries and sliced strawberries on top',
          'Sprinkle granola evenly over the berries',
          'Add chia seeds for extra nutrition',
          'Drizzle honey over the entire bowl',
          'Serve immediately and enjoy fresh',
        ];
      default:
        return ['Follow the recipe instructions'];
    }
  }
}