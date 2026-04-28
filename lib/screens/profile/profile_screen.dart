import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../core/animations/hero_tags.dart';
import '../../models/user_model.dart';
import '../../navigation/app_router.dart';
import '../../widgets/glass/glass_container.dart';
import '../../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? userData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final data = await AuthService.getUserData();
    if (mounted) {
      setState(() {
        userData = data;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final userFullName = userData?['fullName'] ?? 'Loading...';
    final userEmail = userData?['email'] ?? 'Loading...';
    final userPhone = userData?['phone'] ?? '';
    final avatarUrl = userData?['avatarUrl'] ?? '';
    
    final menuItems = [
      {'icon': Icons.edit, 'title': 'Edit Profile', 'route': AppRoutes.editProfile, 'color': AppColors.primaryBlue},
      {'icon': Icons.receipt_long, 'title': 'Transactions', 'route': AppRoutes.transactions, 'color': const Color(0xFF00BFA5)},
      {'icon': Icons.local_shipping, 'title': 'Transport History', 'route': AppRoutes.transportHistory, 'color': Colors.orange},
      {'icon': Icons.favorite, 'title': 'Favourite List', 'route': AppRoutes.favourites, 'color': const Color(0xFFE91E63)},
      {'icon': Icons.logout, 'title': 'Logout', 'route': AppRoutes.welcome, 'color': Colors.red},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 12),
                  Text('About', style: AppTextStyles.headlineLarge),
                ],
              ),
              const SizedBox(height: 24),
              // Glass profile card
              GlassContainer(
                backgroundColor: Colors.white.withValues(alpha: 0.85),
                borderColor: AppColors.mintAccent.withValues(alpha: 0.3),
                blur: 8,
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Hero(
                      tag: HeroTags.profileAvatar,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.primaryBlue, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryBlue.withValues(alpha: 0.2),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 44,
                          backgroundImage: avatarUrl.isNotEmpty 
                              ? CachedNetworkImageProvider(avatarUrl) 
                              : null,
                          child: avatarUrl.isEmpty ? const Icon(Icons.person, size: 40, color: Colors.grey) : null,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(userFullName, style: AppTextStyles.titleLarge),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(userEmail, style: AppTextStyles.bodySmall.copyWith(color: AppColors.primaryBlue)),
                    ),
                    const SizedBox(height: 6),
                    if (userPhone.isNotEmpty) Text(userPhone, style: AppTextStyles.bodySmall),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Menu items
              ...List.generate(menuItems.length, (i) {
                final item = menuItems[i];
                final isLogout = item['title'] == 'Logout';
                return TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: Duration(milliseconds: 300 + (i * 60)),
                  curve: Curves.easeOutCubic,
                  builder: (_, val, child) => Opacity(
                    opacity: val,
                    child: Transform.translate(offset: Offset(0, 15 * (1 - val)), child: child),
                  ),
                  child: GestureDetector(
                    onTap: () async {
                      final route = item['route'] as String;
                      if (route.isNotEmpty) {
                        if (isLogout) {
                          await AuthService.signOut();
                          if (mounted) {
                            Navigator.pushNamedAndRemoveUntil(context, route, (r) => false);
                          }
                        } else if (route == AppRoutes.editProfile) {
                          await Navigator.pushNamed(context, route);
                          _loadUserData(); // Refresh data when returning from edit profile
                        } else {
                          Navigator.pushNamed(context, route);
                        }
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isLogout ? Colors.red.shade50 : AppColors.cardBg,
                        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                        border: Border.all(color: isLogout ? Colors.red.shade200 : AppColors.mintAccent.withValues(alpha: 0.3)),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8)],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 42, height: 42,
                            decoration: BoxDecoration(
                              color: (item['color'] as Color).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 20),
                          ),
                          const SizedBox(width: 16),
                          Expanded(child: Text(item['title'] as String, style: AppTextStyles.bodyLarge.copyWith(color: isLogout ? Colors.red : null))),
                          Icon(Icons.chevron_right, color: isLogout ? Colors.red.shade300 : AppColors.textSecondary),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
