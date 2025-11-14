import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/bottom_nav.dart';
import '../providers/stats_provider.dart';
import '../utils/app_text_styles.dart';

class ProfilePage extends StatelessWidget {
  final Function(String) onNavigate;

  const ProfilePage({
    super.key,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (context, statsProvider, _) {
        final weeklyCompletionData = statsProvider.getWeeklyCompletionData();
        final totalMealsCompleted = weeklyCompletionData.fold<int>(
          0,
          (sum, day) => sum + (day['completed'] as int),
        );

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
                        // Header Section with Profile Info
                        Container(
                          padding: EdgeInsets.fromLTRB(
                            isSmallScreen ? 24 : 32,
                            isSmallScreen ? 32 : 40,
                            isSmallScreen ? 24 : 32,
                            isSmallScreen ? 32 : 40,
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
                                      Icons.account_circle,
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
                                          'Profile',
                                          style: AppTextStyles.extraBold(
                                            fontSize: isSmallScreen ? 24 : 28,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          'Your account & settings',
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
                              Stack(
                                children: [
                                  Container(
                                    width: 112,
                                    height: 112,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 4,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: ClipOval(
                                      child: Image.network(
                                        'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200&h=200&fit=crop',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurRadius: 4,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: const Icon(
                                        Icons.edit,
                                        color: Color(0xFFA8E6A1),
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Liza Marie Canes',
                                style: AppTextStyles.extraBold(
                                  fontSize: 28,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'liza.canes@email.com',
                                style: AppTextStyles.light(
                                  fontSize: 16,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.calendar_today,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Member since Jan 2024',
                                      style: AppTextStyles.bold(
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Weekly Progress
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Weekly Progress',
                                style: AppTextStyles.bold(
                                  fontSize: 20,
                                  color: const Color(0xFF222222),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.all(24),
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
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Completion Rate',
                                          style: AppTextStyles.bold(
                                            fontSize: 16,
                                            color: const Color(0xFF222222),
                                          ),
                                        ),
                                        Text(
                                          '${((totalMealsCompleted / 21) * 100).round()}%',
                                          style: AppTextStyles.bold(
                                            fontSize: 20,
                                            color: const Color(0xFFA8E6A1),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 24),
                                    ...weeklyCompletionData.map((day) {
                                      final completed = day['completed'] as int;
                                      final total = day['total'] as int;
                                      final percentage =
                                          total > 0 ? (completed / total) : 0.0;

                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 16),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  day['day'] as String,
                                                  style: AppTextStyles.bold(
                                                    fontSize: 14,
                                                    color: const Color(0xFF222222),
                                                  ),
                                                ),
                                                Text(
                                                  '$completed/$total',
                                                  style: AppTextStyles.regular(
                                                    fontSize: 12,
                                                    color: Colors.grey.shade500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 8),
                                            Container(
                                              height: 8,
                                              decoration: BoxDecoration(
                                                color: Colors.grey.shade100,
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: FractionallySizedBox(
                                                alignment: Alignment.centerLeft,
                                                widthFactor: percentage,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        const Color(0xFFA8E6A1),
                                                        const Color(0xFF8FD687),
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(4),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Menu Items
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Account',
                                style: AppTextStyles.bold(
                                  fontSize: 20,
                                  color: const Color(0xFF222222),
                                ),
                              ),
                              const SizedBox(height: 16),
                              _buildMenuButton(
                                icon: Icons.edit,
                                label: 'Edit Profile',
                                description: 'Update your personal information',
                                onTap: () {},
                              ),
                              const SizedBox(height: 12),
                              _buildMenuButton(
                                icon: Icons.settings,
                                label: 'Settings',
                                description: 'Manage your preferences',
                                onTap: () => onNavigate('/settings'),
                              ),
                              const SizedBox(height: 12),
                              _buildMenuButton(
                                icon: Icons.info_outline,
                                label: 'About App',
                                description: 'Learn more about MealPrep',
                                onTap: () {},
                              ),
                              const SizedBox(height: 12),
                              _buildMenuButton(
                                icon: Icons.logout,
                                label: 'Logout',
                                description: 'Sign out of your account',
                                onTap: () => onNavigate('/login'),
                                isDanger: true,
                              ),
                            ],
                          ),
                        ),

                        // App Version
                        Padding(
                          padding: const EdgeInsets.all(24),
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
                                'Made with care for your health 💚',
                                style: AppTextStyles.light(
                                  fontSize: 10,
                                  color: Colors.grey.shade400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
                BottomNav(
                  currentPath: '/profile',
                  onNavigate: onNavigate,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMenuButton({
    required IconData icon,
    required String label,
    required String description,
    required VoidCallback onTap,
    bool isDanger = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDanger
                ? Colors.red.shade100
                : Colors.grey.shade100,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isDanger
                    ? Colors.red.shade100
                    : Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isDanger
                    ? Colors.red.shade500
                    : const Color(0xFFA8E6A1),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.bold(
                      fontSize: 18,
                      color: isDanger
                          ? Colors.red.shade500
                          : const Color(0xFF222222),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: AppTextStyles.light(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isDanger
                  ? Colors.red.shade400
                  : Colors.grey.shade400,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}

