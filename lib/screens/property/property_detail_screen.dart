import 'dart:ui';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../core/animations/hero_tags.dart';
import '../../models/property_model.dart';
import '../../navigation/app_router.dart';
import '../../widgets/glass/glass_button.dart';
import '../../widgets/glass/glass_container.dart';
import '../../services/favourite_service.dart';

class PropertyDetailScreen extends StatefulWidget {
  final PropertyModel property;
  const PropertyDetailScreen({super.key, required this.property});

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  bool _isFav = false;

  @override
  void initState() {
    super.initState();
    _checkFavStatus();
  }

  Future<void> _checkFavStatus() async {
    final isFav = await FavouriteService.isFavourite(widget.property.id);
    if (mounted) {
      setState(() => _isFav = isFav);
    }
  }

  Future<void> _toggleFav() async {
    await FavouriteService.toggleFavourite(widget.property.id);
    if (mounted) {
      setState(() => _isFav = !_isFav);
    }
  }

  @override
  Widget build(BuildContext context) {
    final property = widget.property;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image
            Stack(
              children: [
                Hero(
                  tag: HeroTags.propertyImage(property.id),
                  child: SizedBox(
                    height: 320,
                    width: double.infinity,
                    child: property.imageUrls.isNotEmpty && !property.imageUrls.first.startsWith('http')
                      ? Image.file(
                          File(property.imageUrls.first),
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(color: AppColors.surfaceLight, child: const Icon(Icons.image, size: 48)),
                        )
                      : CachedNetworkImage(
                          imageUrl: property.imageUrls.isNotEmpty ? property.imageUrls.first : '',
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(color: AppColors.surfaceLight),
                          errorWidget: (_, __, ___) => Container(color: AppColors.surfaceLight, child: const Icon(Icons.image, size: 48)),
                        ),
                  ),
                ),
                // Glass overlay with location
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: ClipRRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter, end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(property.location, style: AppTextStyles.headlineWhite.copyWith(fontSize: 22, fontStyle: FontStyle.italic)),
                            Row(
                              children: [
                                const Icon(Icons.location_on, color: Colors.redAccent, size: 16),
                                const SizedBox(width: 4),
                                Text(property.address, style: AppTextStyles.bodyWhiteSmall),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                // Top buttons
                Positioned(
                  top: 50, left: 16, right: 16,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _glassIconButton(Icons.close, () => Navigator.pop(context), Colors.white),
                      Row(
                        children: [
                          _glassIconButton(Icons.share, () {}, Colors.white),
                          const SizedBox(width: 8),
                          _glassIconButton(_isFav ? Icons.favorite : Icons.favorite_border, _toggleFav, _isFav ? Colors.redAccent : Colors.white),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // Owner info card
            Padding(
              padding: const EdgeInsets.all(20),
              child: GlassContainer(
                backgroundColor: Colors.white.withOpacity(0.8),
                borderColor: Colors.grey.shade200,
                blur: 6,
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundImage: CachedNetworkImageProvider(property.ownerAvatar.isEmpty ? AppConstants.demoAvatarUrl : property.ownerAvatar),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(property.ownerName, style: AppTextStyles.titleMedium.copyWith(color: AppColors.textDark)),
                          Text('Room Owner', style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                    _iconCircle(Icons.chat_bubble, AppColors.primaryBlue),
                    const SizedBox(width: 8),
                    _iconCircle(Icons.call, Colors.green),
                  ],
                ),
              ),
            ),
            // Rating + Price
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: List.generate(5, (i) => const Icon(Icons.star, color: AppColors.starYellow, size: 18)),
                  ),
                  const SizedBox(height: 4),
                  Hero(
                    tag: HeroTags.propertyPrice(property.id),
                    child: Material(
                      color: Colors.transparent,
                      child: Text('৳${property.price.toInt()}/month', style: AppTextStyles.price),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Description', style: AppTextStyles.titleLarge),
                  const SizedBox(height: 8),
                  Text(property.description, style: AppTextStyles.bodyMedium.copyWith(height: 1.6)),
                  const SizedBox(height: 20),
                  Text('Other Details', style: AppTextStyles.titleLarge),
                  const SizedBox(height: 8),
                  _detailRow('Room Type', 'SingleRoom'),
                  _detailRow('Wifi', 'Available'),
                  _detailRow('Floor No', '${property.floorNo}'),
                  _detailRow('BHK', property.bhkType.name.toUpperCase()),
                ],
              ),
            ),
            // Enquiry button
            Padding(
              padding: const EdgeInsets.all(20),
              child: GlassButton(
                text: 'Put Enquiry',
                onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(width: 100, child: Text(label, style: AppTextStyles.bodySmall)),
          Text(value, style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }

  Widget _glassIconButton(IconData icon, VoidCallback onTap, Color iconColor) {
    return GestureDetector(
      onTap: onTap,
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
        ),
      ),
    );
  }

  Widget _iconCircle(IconData icon, Color color) {
    return Container(
      width: 40, height: 40,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}
