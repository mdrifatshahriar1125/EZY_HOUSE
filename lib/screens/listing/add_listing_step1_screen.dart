import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../navigation/app_router.dart';
import '../../widgets/glass/glass_button.dart';

class AddListingStep1Screen extends StatefulWidget {
  const AddListingStep1Screen({super.key});
  @override
  State<AddListingStep1Screen> createState() => _AddListingStep1ScreenState();
}

class _AddListingStep1ScreenState extends State<AddListingStep1Screen> {
  int _listingType = 1; // 0=Rent, 1=Sale
  int _bhk = 1;
  int _propType = 1;
  int _availability = 1;
  final _locationCtrl = TextEditingController(text: 'MIRPUR - 10');

  @override
  void dispose() {
    _locationCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close)),
                ],
              ),
              const SizedBox(height: 20),
              Text('Listing type', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              _buildToggle(['Rent', 'Sale'], _listingType, (i) => setState(() => _listingType = i)),
              const SizedBox(height: 20),
              Text('Location', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade200)),
                child: Row(children: [
                  Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.primaryBlue.withOpacity(0.1), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.location_on, color: AppColors.primaryBlue, size: 20)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _locationCtrl,
                      decoration: const InputDecoration(border: InputBorder.none, hintText: 'Enter location'),
                      style: AppTextStyles.bodyLarge,
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 20),
              Text('BHK Type', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              _buildChips(['1BHK', '2BHK', '3BHK'], _bhk, (i) => setState(() => _bhk = i)),
              const SizedBox(height: 20),
              Text('Property Type', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              _buildChips(['Apartments', 'Duplex', 'Villa'], _propType, (i) => setState(() => _propType = i)),
              const SizedBox(height: 20),
              Text('Available', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              _buildChips(['Yesterday', 'Last 3 day', 'Within 15 days'], _availability, (i) => setState(() => _availability = i)),
              const SizedBox(height: 32),
              GlassButton(
                text: 'Next', 
                onPressed: () {
                  final data = {
                    'listingType': _listingType == 0 ? 'rent' : 'sale',
                    'category': _propType == 0 ? 'home' : (_propType == 1 ? 'office' : 'home'),
                    'propertyType': _propType == 0 ? 'apartments' : (_propType == 1 ? 'duplex' : 'villa'),
                    'bhkType': _bhk == 0 ? 'bhk1' : (_bhk == 1 ? 'bhk2' : 'bhk3'),
                    'location': _locationCtrl.text.trim(),
                    'availableSince': _availability == 0 ? 'Yesterday' : (_availability == 1 ? 'Last 3 day' : 'Within 15 days'),
                  };
                  Navigator.pushNamed(context, AppRoutes.addListingStep2, arguments: data);
                }
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggle(List<String> items, int sel, ValueChanged<int> onTap) {
    return Row(children: List.generate(items.length, (i) {
      final active = sel == i;
      return Expanded(child: GestureDetector(
        onTap: () => onTap(i),
        child: AnimatedContainer(
          duration: AppConstants.defaultDuration,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(color: active ? AppColors.primaryBlue : Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: active ? AppColors.primaryBlue : Colors.grey.shade300)),
          child: Center(child: Text(items[i], style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: active ? Colors.white : AppColors.textSecondary))),
        ),
      ));
    }));
  }

  Widget _buildChips(List<String> items, int sel, ValueChanged<int> onTap) {
    return Row(children: List.generate(items.length, (i) {
      final active = sel == i;
      return Padding(padding: const EdgeInsets.only(right: 8), child: GestureDetector(
        onTap: () => onTap(i),
        child: AnimatedContainer(
          duration: AppConstants.defaultDuration,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(color: active ? AppColors.primaryBlue : Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: active ? AppColors.primaryBlue : Colors.grey.shade300)),
          child: Text(items[i], style: TextStyle(fontSize: 13, color: active ? Colors.white : AppColors.textSecondary, fontWeight: FontWeight.w500)),
        ),
      ));
    }));
  }
}
