import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/stats_provider.dart';
import '../providers/grocery_provider.dart';
import '../widgets/goal_settings_modal.dart';
import '../widgets/grocery_settings_modal.dart';
import '../utils/app_text_styles.dart';

class SettingsPage extends StatefulWidget {
  final VoidCallback onBack;

  const SettingsPage({
    super.key,
    required this.onBack,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _showGoalModal = false;
  bool _showGroceryModal = false;

  @override
  Widget build(BuildContext context) {
    return Consumer2<StatsProvider, GroceryProvider>(
      builder: (context, statsProvider, groceryProvider, _) {
        final stats = statsProvider.stats;
        final groceryData = groceryProvider.groceryData;

        return Stack(
          children: [
            Scaffold(
              backgroundColor: const Color(0xFFF9FAFB),
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                leading: IconButton(
                  icon: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF222222),
                    ),
                  ),
                  onPressed: widget.onBack,
                ),
                title: Text(
                  'Settings',
                  style: AppTextStyles.bold(
                    fontSize: 20,
                    color: const Color(0xFF222222),
                  ),
                ),
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                // Nutrition Section
                _buildSectionTitle('Nutrition'),
                const SizedBox(height: 12),
                _buildSettingsCard(
                  children: [
                    _buildSettingsItem(
                      icon: Icons.flag,
                      label: 'Daily Goals',
                      value: '${stats.goals.dailyCalories} kcal',
                      onTap: () {
                        setState(() {
                          _showGoalModal = true;
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Grocery Section
                _buildSectionTitle('Grocery'),
                const SizedBox(height: 12),
                _buildSettingsCard(
                  children: [
                    _buildSettingsItem(
                      icon: Icons.shopping_cart,
                      label: 'Auto-Generate List',
                      value: groceryData.settings.autoGenerate
                          ? 'Every ${groceryData.settings.generationDay}'
                          : 'Off',
                      onTap: () {
                        setState(() {
                          _showGroceryModal = true;
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Preferences Section
                _buildSectionTitle('Preferences'),
                const SizedBox(height: 12),
                _buildSettingsCard(
                  children: [
                    _buildToggleItem(
                      icon: Icons.notifications_outlined,
                      label: 'Notifications',
                      value: _notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                    const Divider(height: 1),
                    _buildToggleItem(
                      icon: Icons.dark_mode_outlined,
                      label: 'Dark Mode',
                      value: _darkModeEnabled,
                      onChanged: (value) {
                        setState(() {
                          _darkModeEnabled = value;
                        });
                      },
                    ),
                    const Divider(height: 1),
                    _buildSettingsItem(
                      icon: Icons.language,
                      label: 'Language',
                      value: 'English',
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Privacy & Security Section
                _buildSectionTitle('Privacy & Security'),
                const SizedBox(height: 12),
                _buildSettingsCard(
                  children: [
                    _buildSettingsItem(
                      icon: Icons.shield_outlined,
                      label: 'Privacy Policy',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildSettingsItem(
                      icon: Icons.shield_outlined,
                      label: 'Terms of Service',
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Support Section
                _buildSectionTitle('Support'),
                const SizedBox(height: 12),
                _buildSettingsCard(
                  children: [
                    _buildSettingsItem(
                      icon: Icons.help_outline,
                      label: 'Help Center',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildSettingsItem(
                      icon: Icons.email_outlined,
                      label: 'Contact Us',
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // App Version
                Center(
                  child: Column(
                    children: [
                      Text(
                        'MealPrep v1.0.0',
                        style: AppTextStyles.light(
                          fontSize: 12,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Made with care for your health',
                        style: AppTextStyles.light(
                          fontSize: 10,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ],
                  ),
                ),
                  ],
                ),
              ),
            ),
            // Modals
            if (_showGoalModal)
              GoalSettingsModal(
                isOpen: _showGoalModal,
                onClose: () {
                  setState(() {
                    _showGoalModal = false;
                  });
                },
                currentGoals: stats.goals,
                onSave: (goals) {
                  statsProvider.updateGoals(goals);
                },
              ),
            if (_showGroceryModal)
              GrocerySettingsModal(
                isOpen: _showGroceryModal,
                onClose: () {
                  setState(() {
                    _showGroceryModal = false;
                  });
                },
                autoGenerate: groceryData.settings.autoGenerate,
                generationDay: groceryData.settings.generationDay,
                onSave: (autoGenerate, generationDay) {
                  groceryProvider.updateSettings(
                    groceryData.settings.copyWith(
                      autoGenerate: autoGenerate,
                      generationDay: generationDay,
                    ),
                  );
                },
              ),
          ],
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: AppTextStyles.bold(
        fontSize: 12,
        color: Colors.grey.shade500,
        letterSpacing: 1,
      ),
    );
  }

  Widget _buildSettingsCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String label,
    String? value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: const Color(0xFFA8E6A1),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bold(
                  fontSize: 16,
                  color: const Color(0xFF222222),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (value != null) ...[
              Flexible(
                child: Text(
                  value,
                  style: AppTextStyles.regular(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
            ],
            Icon(
              Icons.chevron_right,
              color: Colors.grey.shade400,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: const Color(0xFFA8E6A1),
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bold(
                fontSize: 16,
                color: const Color(0xFF222222),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFFA8E6A1),
          ),
        ],
      ),
    );
  }
}

