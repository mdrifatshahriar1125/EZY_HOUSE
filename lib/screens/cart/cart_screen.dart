import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../models/property_model.dart';
import '../../navigation/app_router.dart';
import '../../widgets/glass/glass_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final property = PropertyModel.demoProperties.first;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 12),
                  Text('My Cart', style: AppTextStyles.headlineLarge),
                ],
              ),
              const SizedBox(height: 24),
              // Cart item card
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 16)],
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      child: CachedNetworkImage(
                        imageUrl: property.imageUrls.isNotEmpty ? property.imageUrls.first : '',
                        height: 180, width: double.infinity, fit: BoxFit.cover,
                        placeholder: (_, __) => Container(height: 180, color: AppColors.surfaceLight),
                        errorWidget: (_, __, ___) => Container(height: 180, color: AppColors.surfaceLight),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(property.title, style: AppTextStyles.titleLarge),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.location_on, size: 14, color: AppColors.textSecondary),
                              const SizedBox(width: 4),
                              Text(property.location, style: AppTextStyles.bodySmall),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('৳${property.price.toInt()}/month', style: AppTextStyles.price),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: GlassButton(
                      text: 'Delete',
                      isPrimary: false,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: GlassButton(
                      text: 'Continue',
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.checkout, arguments: property),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
