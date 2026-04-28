import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../widgets/glass/glass_button.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  int _selectedCategory = 0;
  int _selectedBHK = 1;
  int _selectedPropertyType = 1;
  int _selectedAvailability = 1;
  RangeValues _priceRange = const RangeValues(5000, 10000);

  final _categories = ['Home', 'Office', 'P.G.', 'Shop'];
  final _categoryIcons = [Icons.home_filled, Icons.business, Icons.apartment, Icons.storefront];
  final _bhkTypes = ['1BHK', '2BHK', '3BHK'];
  final _propTypes = ['Apartments', 'Duplex', 'Villa'];
  final _availability = ['Yesterday', 'Last 3 day', 'Within 15 days'];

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
              Text('Filter', style: AppTextStyles.headlineLarge),
              const SizedBox(height: 24),

              // Category chips
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (i) {
                  final isActive = _selectedCategory == i;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategory = i),
                    child: AnimatedContainer(
                      duration: AppConstants.defaultDuration,
                      width: 72,
                      height: 80,
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.primaryBlue : Colors.white,
                        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                        border: Border.all(
                          color: isActive ? AppColors.primaryBlue : Colors.grey.shade300,
                        ),
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: AppColors.primaryBlue.withValues(alpha: 0.2),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _categoryIcons[i],
                            color: isActive ? Colors.white : AppColors.textSecondary,
                            size: 28,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _categories[i],
                            style: TextStyle(
                              fontSize: 11,
                              color: isActive ? Colors.white : AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),

              // Location
              Text('Location', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.location_on, color: AppColors.primaryBlue, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text('MIRPUR - 10', style: AppTextStyles.bodyLarge),
                    const Spacer(),
                    const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // BHK Type
              Text('BHK Type', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              _buildChipRow(_bhkTypes, _selectedBHK, (i) => setState(() => _selectedBHK = i)),
              const SizedBox(height: 24),

              // Price Range
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Select price range', style: AppTextStyles.titleMedium),
                  Text(
                    '৳${_priceRange.start.toInt() ~/ 1000}k- ৳${_priceRange.end.toInt() ~/ 1000}K',
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primaryBlue),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              RangeSlider(
                values: _priceRange,
                min: 1000,
                max: 50000,
                divisions: 49,
                activeColor: AppColors.primaryBlue,
                inactiveColor: Colors.grey.shade200,
                onChanged: (v) => setState(() => _priceRange = v),
              ),
              const SizedBox(height: 16),

              // Property Type
              Text('Property Type', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              _buildChipRow(_propTypes, _selectedPropertyType, (i) => setState(() => _selectedPropertyType = i)),
              const SizedBox(height: 24),

              // Available
              Text('Available', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              _buildChipRow(_availability, _selectedAvailability, (i) => setState(() => _selectedAvailability = i)),
              const SizedBox(height: 32),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: GlassButton(
                      text: 'RESET',
                      isPrimary: false,
                      onPressed: () {
                        setState(() {
                          _selectedCategory = 0;
                          _selectedBHK = 1;
                          _selectedPropertyType = 1;
                          _selectedAvailability = 1;
                          _priceRange = const RangeValues(5000, 10000);
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: GlassButton(
                      text: 'APPLY',
                      onPressed: () {
                        final filterData = {
                          'category': _selectedCategory,
                          'bhkType': _selectedBHK,
                          'propertyType': _selectedPropertyType,
                          'availability': _selectedAvailability,
                          'minPrice': _priceRange.start,
                          'maxPrice': _priceRange.end,
                        };
                        Navigator.pop(context, filterData);
                      },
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

  Widget _buildChipRow(List<String> items, int selected, ValueChanged<int> onSelect) {
    return Row(
      children: List.generate(items.length, (i) {
        final isActive = selected == i;
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: GestureDetector(
            onTap: () => onSelect(i),
            child: AnimatedContainer(
              duration: AppConstants.defaultDuration,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isActive ? AppColors.primaryBlue : Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isActive ? AppColors.primaryBlue : Colors.grey.shade300,
                ),
              ),
              child: Text(
                items[i],
                style: TextStyle(
                  fontSize: 13,
                  color: isActive ? Colors.white : AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
