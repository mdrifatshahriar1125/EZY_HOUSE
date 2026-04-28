import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../core/animations/hero_tags.dart';
import '../../models/driver_model.dart';
import '../../navigation/app_router.dart';

class DriverListScreen extends StatelessWidget {
  final String title;
  final List<DriverModel> drivers;
  const DriverListScreen({super.key, required this.title, required this.drivers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 12),
                  Expanded(child: Text(title, style: AppTextStyles.headlineLarge.copyWith(fontSize: 20))),
                  const Icon(Icons.search, color: AppColors.textSecondary),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: drivers.length,
                itemBuilder: (_, i) {
                  final d = drivers[i];
                  return TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: Duration(milliseconds: 300 + (i * 80)),
                    curve: Curves.easeOutCubic,
                    builder: (_, val, child) => Opacity(
                      opacity: val,
                      child: Transform.translate(offset: Offset(0, 20 * (1 - val)), child: child),
                    ),
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.driverDetail, arguments: d),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.primaryBlue.withOpacity(0.8),
                              AppColors.primaryPurple.withOpacity(0.7),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryBlue.withOpacity(0.15),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Hero(
                              tag: HeroTags.driverAvatar(d.id),
                              child: CircleAvatar(
                                radius: 24,
                                backgroundImage: d.avatarUrl.isNotEmpty
                                    ? CachedNetworkImageProvider(d.avatarUrl)
                                    : null,
                                child: d.avatarUrl.isEmpty
                                    ? const Icon(Icons.person, color: Colors.white)
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(d.name, style: AppTextStyles.titleWhite.copyWith(fontSize: 15)),
                                  Text(d.phone, style: AppTextStyles.bodyWhiteSmall),
                                ],
                              ),
                            ),
                            Text('9:15 AM', style: AppTextStyles.bodyWhiteSmall.copyWith(fontSize: 11)),
                            const SizedBox(width: 8),
                            Container(
                              width: 36,
                              height: 36,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.call, color: AppColors.primaryBlue, size: 18),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
