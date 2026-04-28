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
import '../../widgets/glass/glass_nav_bar.dart';
import '../../services/auth_service.dart';
import '../../services/property_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategory = 0;
  int _navIndex = 2; // Home is center (index 2)
  late PageController _bannerController;
  int _currentBanner = 0;
  final _searchCtrl = TextEditingController();

  String _userName = 'EZYHOUSE';
  List<PropertyModel> _liveProperties = [];
  bool _isLoading = true;
  String? _selectedLocation;

  final _categories = [
    {'icon': Icons.home_filled, 'label': 'Home'},
    {'icon': Icons.business, 'label': 'Office'},
    {'icon': Icons.apartment, 'label': 'P.G'},
    {'icon': Icons.storefront, 'label': 'Shop'},
  ];

  List<PropertyModel> get _allProperties => [..._liveProperties, ...PropertyModel.demoProperties];

  List<PropertyModel> get _currentProperties {
    List<PropertyModel> filtered = _allProperties;
    
    // Filter by location if selected
    if (_selectedLocation != null && _selectedLocation!.isNotEmpty) {
      filtered = filtered.where((p) => p.location.toLowerCase().contains(_selectedLocation!.toLowerCase()) || 
                                       p.address.toLowerCase().contains(_selectedLocation!.toLowerCase())).toList();
    }
    
    // Filter by category
    switch (_selectedCategory) {
      case 0: return filtered.where((p) => p.category == PropertyCategory.home).toList();
      case 1: return filtered.where((p) => p.category == PropertyCategory.office).toList();
      case 2: return filtered.where((p) => p.category == PropertyCategory.pg).toList();
      case 3: return filtered.where((p) => p.category == PropertyCategory.shop).toList();
      default: return filtered.where((p) => p.category == PropertyCategory.home).toList();
    }
  }

  List<String> get _bannerImages {
    switch (_selectedCategory) {
      case 0: return AppConstants.demoPropertyImages;
      case 1: return AppConstants.demoOfficeImages;
      case 2: return AppConstants.demoPGImages;
      case 3: return AppConstants.demoShopImages;
      default: return AppConstants.demoPropertyImages;
    }
  }

  @override
  void initState() {
    super.initState();
    _bannerController = PageController();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final userData = await AuthService.getUserData();
    final properties = await PropertyService.getProperties();
    
    if (mounted) {
      setState(() {
        if (userData != null && userData['fullName'] != null) {
          _userName = userData['fullName'];
        }
        _liveProperties = properties;
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _bannerController.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  // Nav: 0=To-Let, 1=Chat, 2=Home, 3=Transport, 4=About
  void _onNavTap(int index) async {
    setState(() => _navIndex = index);
    switch (index) {
      case 0: await Navigator.pushNamed(context, AppRoutes.listingProduct); break;
      case 1: await Navigator.pushNamed(context, AppRoutes.messages); break;
      case 2: break; // Already home
      case 3: await Navigator.pushNamed(context, AppRoutes.transportService); break;
      case 4: await Navigator.pushNamed(context, AppRoutes.profile); break;
    }
    
    // Reset to Home tab when returning from another screen
    if (mounted) {
      setState(() => _navIndex = 2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildSearchBar(),
              _buildCategoryTabs(),
              _buildLocationBar(),
              _buildPostProperty(),
              _buildBannerCarousel(),
              _buildSpecialDeals(),
              _buildPropertyList(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: GlassNavBar(
        currentIndex: _navIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          // Logo
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: AppColors.blueGradient,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryBlue.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.location_on, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome', style: AppTextStyles.bodySmall.copyWith(fontSize: 10)),
              Text(_userName, style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w800)),
            ],
          ),
          const Spacer(),
          // Notification bell
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.mintAccent.withValues(alpha: 0.3)),
            ),
            child: Stack(
              children: [
                const Icon(Icons.notifications_outlined, size: 22, color: AppColors.textDark),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8, height: 8,
                    decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(AppConstants.radiusXL),
          border: Border.all(color: AppColors.mintAccent.withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryBlue.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: AppColors.primaryBlue.withValues(alpha: 0.6), size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _searchCtrl,
                decoration: InputDecoration(
                  hintText: 'Search rooms, offices, PG...',
                  hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onSubmitted: (q) {
                  if (q.isNotEmpty) {
                    Navigator.pushNamed(context, AppRoutes.search, arguments: _allProperties);
                  }
                },
              ),
            ),
            GestureDetector(
              onTap: () async {
                final filters = await Navigator.pushNamed(context, AppRoutes.filter);
                if (filters != null && filters is Map<String, dynamic>) {
                  setState(() {
                    if (filters['category'] != null) _selectedCategory = filters['category'];
                    // We could apply other filters here by adding state variables
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: AppColors.blueGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.tune, size: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.radiusXL),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(AppConstants.radiusXL),
              border: Border.all(color: AppColors.mintAccent.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: List.generate(_categories.length, (i) {
                final isActive = _selectedCategory == i;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() {
                      _selectedCategory = i;
                      _currentBanner = 0;
                    }),
                    child: AnimatedContainer(
                      duration: AppConstants.defaultDuration,
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        gradient: isActive ? AppColors.blueGradient : null,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: isActive
                            ? [BoxShadow(color: AppColors.primaryBlue.withValues(alpha: 0.2), blurRadius: 8, offset: const Offset(0, 2))]
                            : null,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _categories[i]['icon'] as IconData,
                            size: 16,
                            color: isActive ? Colors.white : AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _categories[i]['label'] as String,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                              color: isActive ? Colors.white : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLocationBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: GestureDetector(
        onTap: _showLocationPicker,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
            border: Border.all(color: AppColors.mintAccent.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.location_on, color: AppColors.primaryBlue, size: 18),
              ),
              const SizedBox(width: 10),
              Text(_selectedLocation ?? 'Enter Your Location', style: AppTextStyles.bodySmall.copyWith(
                color: _selectedLocation != null ? AppColors.textDark : AppColors.textSecondary,
                fontWeight: _selectedLocation != null ? FontWeight.w600 : FontWeight.normal,
              )),
              const Spacer(),
              if (_selectedLocation != null)
                GestureDetector(
                  onTap: () => setState(() => _selectedLocation = null),
                  child: const Icon(Icons.close, size: 18, color: AppColors.textSecondary),
                )
              else
                const Icon(Icons.keyboard_arrow_down, size: 18, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }

  void _showLocationPicker() {
    final locations = ['Gulshan', 'Banani', 'Dhanmondi', 'Mirpur', 'Uttara', 'Bashundhara R/A', 'Mohakhali'];
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Select Location', style: AppTextStyles.titleLarge),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: locations.map((loc) => GestureDetector(
                onTap: () {
                  setState(() => _selectedLocation = loc);
                  Navigator.pop(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.primaryBlue.withOpacity(0.3)),
                  ),
                  child: Text(loc, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primaryBlue)),
                ),
              )).toList(),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildPostProperty() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(context, AppRoutes.listingProduct),
        child: Text(
          'Want to Post Your Property?',
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.primaryBlue,
            fontWeight: FontWeight.w500,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }

  Widget _buildBannerCarousel() {
    final images = _bannerImages;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        children: [
          SizedBox(
            height: 260,
            child: PageView.builder(
              controller: _bannerController,
              itemCount: images.length,
              onPageChanged: (i) => setState(() => _currentBanner = i),
              itemBuilder: (context, i) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                    child: CachedNetworkImage(
                      imageUrl: images[i],
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(
                        decoration: BoxDecoration(
                          gradient: AppColors.mintGradient,
                        ),
                      ),
                      errorWidget: (_, __, ___) => Container(
                        decoration: BoxDecoration(gradient: AppColors.mintGradient),
                        child: const Icon(Icons.image, size: 48, color: AppColors.textSecondary),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(images.length, (i) {
              return AnimatedContainer(
                duration: AppConstants.defaultDuration,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: _currentBanner == i ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  gradient: _currentBanner == i ? AppColors.blueGradient : null,
                  color: _currentBanner == i ? null : AppColors.mintAccent,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialDeals() {
    final deals = _allProperties.where((p) => p.discount > 0).toList();
    if (deals.isEmpty) return const SizedBox();
    
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Special Deals for You', style: AppTextStyles.titleLarge),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, AppRoutes.specialDeals),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'See All',
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.primaryBlue, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: deals.length,
            itemBuilder: (context, i) {
              final deal = deals[i];
              return GestureDetector(
                onTap: () => Navigator.pushNamed(context, AppRoutes.propertyDetail, arguments: deal),
                child: Container(
                  width: 200,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Hero(
                          tag: HeroTags.propertyImage(deal.id),
                          child: deal.imageUrls.isNotEmpty && !deal.imageUrls.first.startsWith('http')
                            ? Image.file(
                                File(deal.imageUrls.first),
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(decoration: BoxDecoration(gradient: AppColors.mintGradient), child: const Icon(Icons.image)),
                              )
                            : CachedNetworkImage(
                                imageUrl: deal.imageUrls.isNotEmpty ? deal.imageUrls.first : '',
                                fit: BoxFit.cover,
                                placeholder: (_, __) => Container(decoration: BoxDecoration(gradient: AppColors.mintGradient)),
                                errorWidget: (_, __, ___) => Container(
                                  decoration: BoxDecoration(gradient: AppColors.mintGradient),
                                  child: const Icon(Icons.image),
                                ),
                              ),
                        ),
                        // Glass overlay
                        Positioned(
                          bottom: 0, left: 0, right: 0,
                          child: ClipRRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withValues(alpha: 0.0),
                                      Colors.black.withValues(alpha: 0.7),
                                    ],
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(deal.title, style: AppTextStyles.titleWhite.copyWith(fontSize: 14)),
                                    Text(deal.location, style: AppTextStyles.bodyWhiteSmall.copyWith(fontSize: 10)),
                                    Text('Flat @${deal.discount.toInt()}% Off', style: AppTextStyles.bodyWhiteSmall.copyWith(fontSize: 10, color: AppColors.primaryYellow)),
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
    );
  }

  Widget _buildPropertyList() {
    final properties = _currentProperties;
    
    if (properties.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(40),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.search_off, size: 48, color: AppColors.textSecondary.withOpacity(0.5)),
              const SizedBox(height: 12),
              Text('No properties found', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
            ],
          ),
        ),
      );
    }
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${_categories[_selectedCategory]['label']} Listings', style: AppTextStyles.titleLarge),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: properties.length,
            itemBuilder: (context, i) {
              final p = properties[i];
              return GestureDetector(
                onTap: () => Navigator.pushNamed(context, AppRoutes.propertyDetail, arguments: p),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12)],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                        child: p.imageUrls.isNotEmpty && !p.imageUrls.first.startsWith('http')
                          ? Image.file(
                              File(p.imageUrls.first),
                              width: 110, height: 110, fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(width: 110, height: 110, color: AppColors.surfaceLight),
                            )
                          : CachedNetworkImage(
                              imageUrl: p.imageUrls.isNotEmpty ? p.imageUrls.first : '',
                              width: 110, height: 110, fit: BoxFit.cover,
                              placeholder: (_, __) => Container(width: 110, height: 110, color: AppColors.surfaceLight),
                              errorWidget: (_, __, ___) => Container(width: 110, height: 110, color: AppColors.surfaceLight),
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
                              Row(
                                children: [
                                  Row(children: List.generate(5, (index) => Icon(Icons.star, color: index < p.rating.floor() ? AppColors.starYellow : Colors.grey.shade300, size: 14))),
                                  const SizedBox(width: 4),
                                  Text(p.rating.toString(), style: TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('৳${p.price.toInt()}/mo', style: AppTextStyles.priceSmall),
                                  Row(
                                    children: [
                                      const Icon(Icons.king_bed_outlined, size: 12, color: AppColors.textSecondary),
                                      const SizedBox(width: 2),
                                      Text('${p.rooms}', style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                                      const SizedBox(width: 8),
                                      const Icon(Icons.bathtub_outlined, size: 12, color: AppColors.textSecondary),
                                      const SizedBox(width: 2),
                                      Text('${p.bathrooms}', style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                                    ],
                                  ),
                                ],
                              ),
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
        ],
      ),
    );
  }
}

