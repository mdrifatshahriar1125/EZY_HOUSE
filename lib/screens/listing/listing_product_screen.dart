import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:io';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../navigation/app_router.dart';
import '../../widgets/glass/glass_button.dart';
import '../../services/auth_service.dart';
import '../../services/property_service.dart';
import '../../models/property_model.dart';

class ListingProductScreen extends StatefulWidget {
  const ListingProductScreen({super.key});

  @override
  State<ListingProductScreen> createState() => _ListingProductScreenState();
}

class _ListingProductScreenState extends State<ListingProductScreen> {
  String _userName = 'User';
  List<PropertyModel> _properties = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final userData = await AuthService.getUserData();
    final properties = await PropertyService.getUserProperties();
    if (mounted) {
      setState(() {
        if (userData != null && userData['fullName'] != null) {
          _userName = userData['fullName'];
        }
        _properties = properties;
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
        title: Text('Listing Product', style: AppTextStyles.titleWhite),
        actions: [IconButton(icon: const Icon(Icons.grid_view, color: Colors.white), onPressed: () => Navigator.pushNamed(context, AppRoutes.previewListing))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Welcome card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 16, offset: const Offset(0, 4))],
              ),
              child: Row(
                children: [
                  CircleAvatar(radius: 24, backgroundColor: AppColors.primaryBlue.withOpacity(0.1), child: const Icon(Icons.person, color: AppColors.primaryBlue)),
                  const SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Welcome', style: AppTextStyles.bodySmall),
                    Text(_userName, style: AppTextStyles.titleLarge),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            Expanded(
              child: _isLoading 
                ? const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue))
                : _properties.isEmpty
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_business, size: 120, color: AppColors.primaryBlue.withOpacity(0.3)),
                        const SizedBox(height: 24),
                        Text("Let's set up your listing", style: AppTextStyles.headlineMedium),
                        const SizedBox(height: 8),
                        Text('List your properties with simple steps', style: AppTextStyles.bodySmall),
                      ],
                    )
                  : ListView.builder(
                      itemCount: _properties.length,
                      itemBuilder: (context, i) {
                        final p = _properties[i];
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
                                    ? Image.file(File(p.imageUrls.first), width: 100, height: 100, fit: BoxFit.cover, errorBuilder: (_,__,___) => Container(width: 100, height: 100, color: AppColors.surfaceLight))
                                    : CachedNetworkImage(
                                        imageUrl: p.imageUrls.isNotEmpty ? p.imageUrls.first : '',
                                        width: 100, height: 100, fit: BoxFit.cover,
                                        placeholder: (_, __) => Container(width: 100, height: 100, color: AppColors.surfaceLight),
                                        errorWidget: (_, __, ___) => Container(width: 100, height: 100, color: AppColors.surfaceLight),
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
                                        const SizedBox(height: 8),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text('৳${p.price.toInt()}/mo', style: AppTextStyles.priceSmall),
                                            GestureDetector(
                                              onTap: () async {
                                                final confirm = await showDialog<bool>(
                                                  context: context,
                                                  builder: (context) => AlertDialog(
                                                    title: const Text('Delete Property'),
                                                    content: const Text('Are you sure you want to remove this listing?'),
                                                    actions: [
                                                      TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                                                      TextButton(
                                                        onPressed: () => Navigator.pop(context, true), 
                                                        child: const Text('Delete', style: TextStyle(color: Colors.red))
                                                      ),
                                                    ],
                                                  ),
                                                );
                                                
                                                if (confirm == true) {
                                                  final success = await PropertyService.deleteProperty(p.id);
                                                  if (success) {
                                                    setState(() => _properties.removeAt(i));
                                                    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Property deleted')));
                                                  }
                                                }
                                              },
                                              child: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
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
            ),
            
            const SizedBox(height: 16),
            GlassButton(text: 'Add New Listing', onPressed: () => Navigator.pushNamed(context, AppRoutes.addListingStep1)),
          ],
        ),
      ),
    );
  }
}
