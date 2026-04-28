import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../core/animations/hero_tags.dart';
import '../../models/property_model.dart';
import '../../navigation/app_router.dart';
import '../../services/favourite_service.dart';
import '../../services/property_service.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});
  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  List<PropertyModel> _favs = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavourites();
  }

  Future<void> _loadFavourites() async {
    final favIds = await FavouriteService.getFavourites();
    final liveProps = await PropertyService.getProperties();
    final allProps = [...liveProps, ...PropertyModel.demoProperties];
    
    if (mounted) {
      setState(() {
        _favs = allProps.where((p) => favIds.contains(p.id)).toList();
        _isLoading = false;
      });
    }
  }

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
                  Text('Favourites', style: AppTextStyles.headlineLarge),
                ],
              ),
            ),
            if (_isLoading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (_favs.isEmpty)
              const Expanded(
                child: Center(child: Text('No favourites yet. Start exploring!')),
              )
            else
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _favs.length,
                  itemBuilder: (_, i) {
                    final p = _favs[i];
                    return Dismissible(
                      key: Key(p.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(color: AppColors.error, borderRadius: BorderRadius.circular(16)),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) async {
                        await FavouriteService.toggleFavourite(p.id);
                        setState(() => _favs.removeAt(i));
                      },
                      child: GestureDetector(
                        onTap: () => Navigator.pushNamed(context, AppRoutes.propertyDetail, arguments: p).then((_) => _loadFavourites()),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.white, borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12)],
                          ),
                          child: Row(
                            children: [
                              Hero(
                                tag: HeroTags.favImage(p.id),
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                                  child: CachedNetworkImage(
                                    imageUrl: p.imageUrls.isNotEmpty ? p.imageUrls.first : '', width: 110, height: 100, fit: BoxFit.cover,
                                    placeholder: (_, __) => Container(width: 110, height: 100, color: AppColors.surfaceLight),
                                    errorWidget: (_, __, ___) => Container(width: 110, height: 100, color: AppColors.surfaceLight),
                                  ),
                                ),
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
                                      Text('৳${p.price.toInt()}/mo', style: AppTextStyles.priceSmall),
                                    ],
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  await FavouriteService.toggleFavourite(p.id);
                                  setState(() => _favs.removeAt(i));
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: Icon(Icons.favorite, color: Colors.red.shade400, size: 22),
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
