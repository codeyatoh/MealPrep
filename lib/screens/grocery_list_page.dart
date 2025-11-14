import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/grocery_item.dart';
import '../providers/grocery_provider.dart';
import '../providers/stats_provider.dart';
import '../utils/app_text_styles.dart';

class GroceryListPage extends StatefulWidget {
  final Function(String) onNavigate;

  const GroceryListPage({
    super.key,
    required this.onNavigate,
  });

  @override
  State<GroceryListPage> createState() => _GroceryListPageState();
}

class _GroceryListPageState extends State<GroceryListPage> {
  String _selectedCategory = 'all';

  @override
  Widget build(BuildContext context) {
    return Consumer<GroceryProvider>(
      builder: (context, groceryProvider, _) {
        final groceryData = groceryProvider.groceryData;
        final filteredItems = _selectedCategory == 'all'
            ? groceryData.items
            : groceryData.items.where((item) {
                return item.category.name == _selectedCategory;
              }).toList();

        final purchasedCount =
            groceryData.items.where((item) => item.isPurchased).length;
        final totalEstimate = groceryData.items.length * 3.5;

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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Container(
                                          width: isSmallScreen ? 48 : 56,
                                          height: isSmallScreen ? 48 : 56,
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(0.2),
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          child: const Icon(
                                            Icons.shopping_cart,
                                            color: Colors.white,
                                            size: 28,
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        Flexible(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                'Grocery List',
                                                style: AppTextStyles.extraBold(
                                                  fontSize: isSmallScreen ? 24 : 28,
                                                  color: Colors.white,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              Text(
                                                'Auto-generated from your meal plan',
                                                style: AppTextStyles.light(
                                                  fontSize: isSmallScreen ? 12 : 14,
                                                  color: Colors.white,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Consumer<StatsProvider>(
                                    builder: (context, statsProvider, _) {
                                      return IconButton(
                                        onPressed: () {
                                          groceryProvider.generateGroceryList(
                                            statsProvider.stats.mealAssignments,
                                          );
                                        },
                                        icon: const Icon(
                                          Icons.autorenew,
                                          color: Colors.white,
                                          size: 24,
                                        ),
                                        constraints: const BoxConstraints(),
                                        padding: EdgeInsets.zero,
                                      );
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Container(
                                padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Row(
                                        children: [
                                          Container(
                                            width: isSmallScreen ? 40 : 48,
                                            height: isSmallScreen ? 40 : 48,
                                            decoration: const BoxDecoration(
                                              color: Colors.white,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.check_circle,
                                              color: Color(0xFFA8E6A1),
                                              size: 24,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Flexible(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  '${filteredItems.length} items',
                                                  style: AppTextStyles.bold(
                                                    fontSize: isSmallScreen ? 18 : 20,
                                                    color: Colors.white,
                                                  ),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                Text(
                                                  '$purchasedCount purchased',
                                                  style: AppTextStyles.light(
                                                    fontSize: isSmallScreen ? 12 : 14,
                                                    color: Colors.white.withOpacity(0.8),
                                                  ),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Estimated',
                                          style: AppTextStyles.light(
                                            fontSize: isSmallScreen ? 12 : 14,
                                            color: Colors.white.withOpacity(0.8),
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          '\$${totalEstimate.toStringAsFixed(2)}',
                                          style: AppTextStyles.bold(
                                            fontSize: isSmallScreen ? 18 : 20,
                                            color: Colors.white,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ],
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
                              children: _buildCategoryChips(groceryData.items),
                            ),
                          ),
                        ),

                        // Grocery Items List
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            children: [
                              if (purchasedCount > 0)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        groceryProvider.clearPurchasedItems();
                                      },
                                      icon: const Icon(Icons.clear_all),
                                      label: Text(
                                        'Clear $purchasedCount Purchased Items',
                                        style: AppTextStyles.bold(
                                          fontSize: 16,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red.shade50,
                                        foregroundColor: Colors.red.shade600,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 16,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              if (filteredItems.isEmpty)
                                Padding(
                                  padding: const EdgeInsets.all(48),
                                  child: Column(
                                    children: [
                                      Text(
                                        _selectedCategory == 'all'
                                            ? 'No items in your grocery list'
                                            : 'No items in this category',
                                        style: AppTextStyles.light(
                                          fontSize: 16,
                                          color: Colors.grey.shade500,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Add meals to your weekly planner to auto-generate your grocery list',
                                        style: AppTextStyles.light(
                                          fontSize: 14,
                                          color: Colors.grey.shade400,
                                        ),
                                        textAlign: TextAlign.center,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                )
                              else
                                ...filteredItems.asMap().entries.map((entry) {
                                  final index = entry.key;
                                  final item = entry.value;
                                  return TweenAnimationBuilder<double>(
                                    tween: Tween(begin: 0.0, end: 1.0),
                                    duration: Duration(
                                      milliseconds: 300 + (index * 30),
                                    ),
                                    builder: (context, value, child) {
                                      return Opacity(
                                        opacity: value,
                                        child: Transform.translate(
                                          offset: Offset(0, 10 * (1 - value)),
                                          child: child,
                                        ),
                                      );
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(bottom: 12),
                                      child: GroceryItemWidget(
                                        name: item.name,
                                        quantity: item.quantity,
                                        category: item.category,
                                        image: item.image,
                                        isPurchased: item.isPurchased,
                                        onToggle: () {
                                          groceryProvider.togglePurchased(
                                            item.id,
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                }),
                            ],
                          ),
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
                BottomNav(
                  currentPath: '/grocery',
                  onNavigate: widget.onNavigate,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildCategoryChips(List<dynamic> items) {
    final categories = [
      {'value': 'all', 'label': 'All'},
      {'value': 'seafood', 'label': 'Seafood'},
      {'value': 'proteins', 'label': 'Proteins'},
      {'value': 'vegetables', 'label': 'Vegetables'},
      {'value': 'fruits', 'label': 'Fruits'},
      {'value': 'carbs', 'label': 'Carbs'},
      {'value': 'canned', 'label': 'Canned'},
      {'value': 'dairy', 'label': 'Dairy'},
      {'value': 'condiments', 'label': 'Condiments'},
      {'value': 'snacks', 'label': 'Snacks'},
      {'value': 'frozen', 'label': 'Frozen'},
      {'value': 'essentials', 'label': 'Essentials'},
    ];

    return categories.map((category) {
      final count = category['value'] == 'all'
          ? items.length
          : items
              .where((item) => item.category.name == category['value'])
              .length;

      final isSelected = _selectedCategory == category['value'];

      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: FilterChip(
          label: Text('${category['label']} ($count)'),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              _selectedCategory = category['value'] as String;
            });
          },
          selectedColor: const Color(0xFFA8E6A1),
          labelStyle: AppTextStyles.bold(
            color: isSelected ? Colors.white : Colors.grey.shade600,
            fontSize: 14,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      );
    }).toList();
  }
}

