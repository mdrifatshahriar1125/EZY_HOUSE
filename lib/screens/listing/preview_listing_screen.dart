import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../models/property_model.dart';
import '../../navigation/app_router.dart';
import '../../services/property_service.dart';

class PreviewListingScreen extends StatefulWidget {
  const PreviewListingScreen({super.key});

  @override
  State<PreviewListingScreen> createState() => _PreviewListingScreenState();
}

class _PreviewListingScreenState extends State<PreviewListingScreen> {
  List<PropertyModel> _listings = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserListings();
  }

  Future<void> _loadUserListings() async {
    final properties = await PropertyService.getUserProperties();
    if (mounted) {
      setState(() {
        _listings = properties;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: Text('Your Listings', style: AppTextStyles.titleWhite),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _listings.isEmpty
              ? Center(
                  child: Text(
                    'You have not added any listings yet.',
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: _listings.length,
                  itemBuilder: (_, i) {
                    final p = _listings[i];
                    return GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.propertyDetail, arguments: p),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12)]),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                              child: CachedNetworkImage(imageUrl: p.imageUrls.isNotEmpty ? p.imageUrls.first : '', width: 110, height: 100, fit: BoxFit.cover,
                                placeholder: (_, __) => Container(width: 110, height: 100, color: AppColors.surfaceLight),
                                errorWidget: (_, __, ___) => Container(width: 110, height: 100, color: AppColors.surfaceLight)),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(p.title, style: AppTextStyles.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                                    Text(p.location, style: AppTextStyles.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                                    const SizedBox(height: 4),
                                    Row(children: List.generate(5, (_) => const Icon(Icons.star, color: AppColors.starYellow, size: 14))),
                                    const SizedBox(height: 4),
                                    Text('৳${p.price.toInt()}/month', style: AppTextStyles.priceSmall),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

