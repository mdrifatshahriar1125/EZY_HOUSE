import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../models/property_model.dart';
import '../../navigation/app_router.dart';
import '../../widgets/glass/glass_button.dart';
import '../../widgets/glass/glass_container.dart';

class CheckoutScreen extends StatelessWidget {
  final PropertyModel property;
  const CheckoutScreen({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 12),
                  Text('Checkout', style: AppTextStyles.headlineLarge),
                ],
              ),
              const SizedBox(height: 24),
              // Property image
              ClipRRect(
                borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                child: CachedNetworkImage(
                  imageUrl: property.imageUrls.isNotEmpty ? property.imageUrls.first : '',
                  height: 200, width: double.infinity, fit: BoxFit.cover,
                  placeholder: (_, __) => Container(height: 200, color: AppColors.surfaceLight),
                  errorWidget: (_, __, ___) => Container(height: 200, color: AppColors.surfaceLight),
                ),
              ),
              const SizedBox(height: 20),
              // Glass info card
              GlassContainer(
                backgroundColor: Colors.white.withOpacity(0.85),
                borderColor: Colors.grey.shade200,
                blur: 6,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _infoRow('Category', property.category.name.toUpperCase()),
                    _infoRow('Price/month', '৳${property.price.toInt()}'),
                    _infoRow('Location', property.location),
                    _infoRow('Floor no.', '${property.floorNo}'),
                    _infoRow('Discount', '${property.discount.toInt()}%'),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Rating', style: AppTextStyles.titleMedium),
                        Row(children: List.generate(5, (_) => const Icon(Icons.star, color: AppColors.starYellow, size: 16))),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              GlassButton(
                text: 'Rent',
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRoutes.payment,
                  arguments: {
                    'title': property.title,
                    'amount': property.price,
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
          Text(value, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
