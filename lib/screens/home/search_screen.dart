import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../models/property_model.dart';
import '../../navigation/app_router.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchCtrl = TextEditingController();
  List<PropertyModel> _results = [];

  List<PropertyModel> _allProperties = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is List<PropertyModel> && _allProperties.isEmpty) {
      _allProperties = args;
      _results = _allProperties;
    }
  }

  void _onSearch(String q) {
    setState(() {
      if (q.isEmpty) {
        _results = _allProperties;
      } else {
        _results = _allProperties
            .where((p) => p.title.toLowerCase().contains(q.toLowerCase()) ||
                p.location.toLowerCase().contains(q.toLowerCase()) ||
                p.category.name.toLowerCase().contains(q.toLowerCase()))
            .toList();
      }
    });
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
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: AppColors.textSecondary, size: 22),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _searchCtrl,
                              onChanged: _onSearch,
                              autofocus: true,
                              decoration: InputDecoration(
                                hintText: 'Search',
                                hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              final filters = await Navigator.pushNamed(context, AppRoutes.filter);
                              if (filters != null && filters is Map<String, dynamic>) {
                                setState(() {
                                  // Simple implementation: just filter by category and update search box text
                                  if (filters['category'] != null) {
                                    final catNames = ['Home', 'Office', 'P.G', 'Shop'];
                                    _searchCtrl.text = catNames[filters['category']];
                                    _onSearch(_searchCtrl.text);
                                  }
                                });
                              }
                            },
                            child: const Icon(Icons.tune, color: AppColors.textSecondary, size: 20),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () { _searchCtrl.clear(); _onSearch(''); },
                            child: const Icon(Icons.close, color: AppColors.textSecondary, size: 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Recent Search', style: AppTextStyles.titleMedium),
                  Text('Clear All', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Row(
                children: [
                  const Icon(Icons.history, size: 18, color: AppColors.textSecondary),
                  const SizedBox(width: 8),
                  Text('Student furnished dorm', style: AppTextStyles.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Result', style: AppTextStyles.titleMedium),
                  Text('See All', style: AppTextStyles.bodySmall.copyWith(color: AppColors.primaryBlue)),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                itemCount: _results.length,
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.propertyDetail, arguments: _results[i]),
                    child: Text(_results[i].title, style: AppTextStyles.bodyMedium),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
