import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../navigation/app_router.dart';
import '../../widgets/glass/glass_button.dart';

class AddListingStep2Screen extends StatefulWidget {
  const AddListingStep2Screen({super.key});
  @override
  State<AddListingStep2Screen> createState() => _AddListingStep2ScreenState();
}

class _AddListingStep2ScreenState extends State<AddListingStep2Screen> {
  int guests = 2, rooms = 3, bathrooms = 2, kitchens = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close)),
              ]),
              const SizedBox(height: 20),
              Text('Tell Guest what your\nplace has to offer.', style: AppTextStyles.headlineLarge.copyWith(fontSize: 22)),
              const SizedBox(height: 32),
              _counter('Guests', guests, (v) => setState(() => guests = v)),
              _counter('Rooms', rooms, (v) => setState(() => rooms = v)),
              _counter('Bathrooms', bathrooms, (v) => setState(() => bathrooms = v)),
              _counter('Kitchen', kitchens, (v) => setState(() => kitchens = v)),
              const Spacer(),
              GlassButton(
                text: 'Next', 
                onPressed: () {
                  final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {};
                  final data = {
                    ...args,
                    'guests': guests,
                    'rooms': rooms,
                    'bathrooms': bathrooms,
                    'kitchens': kitchens,
                  };
                  Navigator.pushNamed(context, AppRoutes.addListingStep3, arguments: data);
                }
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _counter(String label, int val, ValueChanged<int> onChange) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.titleMedium),
          Row(children: [
            _circleBtn(Icons.remove, () { if (val > 0) onChange(val - 1); }),
            SizedBox(width: 40, child: Center(child: Text('$val', style: AppTextStyles.titleLarge))),
            _circleBtn(Icons.add, () => onChange(val + 1)),
          ]),
        ],
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade400)),
        child: Icon(icon, size: 18, color: AppColors.textSecondary),
      ),
    );
  }
}
