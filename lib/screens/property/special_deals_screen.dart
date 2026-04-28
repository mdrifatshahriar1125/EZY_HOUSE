import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../core/animations/hero_tags.dart';
import '../../models/property_model.dart';
import '../../navigation/app_router.dart';

class SpecialDealsScreen extends StatelessWidget {
  const SpecialDealsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final deals = PropertyModel.dealProperties;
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
                  Text('Special deals made just\nfor you', style: AppTextStyles.headlineLarge),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: deals.length,
                itemBuilder: (_, i) {
                  final d = deals[i];
                  return GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.propertyDetail, arguments: d),
                    child: Container(
                      height: 200, margin: const EdgeInsets.only(bottom: 16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Hero(
                              tag: HeroTags.dealImage(d.id),
                              child: CachedNetworkImage(imageUrl: d.imageUrls.isNotEmpty ? d.imageUrls.first : '', fit: BoxFit.cover,
                                placeholder: (_, __) => Container(color: AppColors.surfaceLight),
                                errorWidget: (_, __, ___) => Container(color: AppColors.surfaceLight)),
                            ),
                            // Discount badge
                            Positioned(
                              top: 12, left: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(color: AppColors.discountBadge, borderRadius: BorderRadius.circular(8)),
                                child: Text('${d.discount.toInt()}%\nOff', textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black, height: 1.2)),
                              ),
                            ),
                            // Glass bottom
                            Positioned(
                              bottom: 0, left: 0, right: 0,
                              child: ClipRRect(
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                                  child: Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(colors: [AppColors.primaryBlue.withOpacity(0.85), AppColors.primaryPurple.withOpacity(0.85)]),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(d.title, style: AppTextStyles.titleWhite.copyWith(fontSize: 16)),
                                            Row(children: [
                                              const Icon(Icons.location_on, color: Colors.white70, size: 14),
                                              const SizedBox(width: 2),
                                              Text(d.location, style: AppTextStyles.bodyWhiteSmall),
                                            ]),
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Row(children: List.generate(5, (_) => const Icon(Icons.star, color: AppColors.starYellow, size: 14))),
                                            Text('৳${d.price.toInt()}/month', style: AppTextStyles.titleWhite.copyWith(fontSize: 14)),
                                            if (d.originalPrice != null)
                                              Text('৳${d.originalPrice!.toInt()}/month', style: const TextStyle(fontSize: 11, color: Colors.white60, decoration: TextDecoration.lineThrough)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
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
