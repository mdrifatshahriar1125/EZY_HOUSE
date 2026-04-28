import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../navigation/app_router.dart';
import '../../widgets/glass/glass_button.dart';
import '../../widgets/glass/glass_text_field.dart';

class AddListingStep3Screen extends StatefulWidget {
  const AddListingStep3Screen({super.key});
  @override
  State<AddListingStep3Screen> createState() => _AddListingStep3ScreenState();
}

class _AddListingStep3ScreenState extends State<AddListingStep3Screen> {
  double _price = 6000;
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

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
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                GestureDetector(onTap: () => Navigator.popUntil(context, (r) => r.isFirst), child: const Icon(Icons.close)),
              ]),
              const SizedBox(height: 20),
              Text("Now, let's set your room\nprice", style: AppTextStyles.headlineLarge.copyWith(fontSize: 22)),
              const SizedBox(height: 24),
              GlassTextField(controller: _titleCtrl, hintText: 'Title', prefixIcon: Icons.title),
              const SizedBox(height: 16),
              Container(
                height: 100,
                decoration: BoxDecoration(color: AppColors.inputBg, borderRadius: BorderRadius.circular(16)),
                child: TextField(
                  controller: _descCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(hintText: 'Description', border: InputBorder.none, contentPadding: EdgeInsets.all(16)),
                ),
              ),
              const SizedBox(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Select price', style: AppTextStyles.titleMedium),
                Text('৳${_price.toInt()}', style: AppTextStyles.price),
              ]),
              Slider(
                value: _price, min: 1000, max: 50000, divisions: 49,
                activeColor: AppColors.primaryBlue, inactiveColor: Colors.grey.shade200,
                onChanged: (v) => setState(() => _price = v),
              ),
              const SizedBox(height: 16),
              GlassTextField(controller: _addressCtrl, hintText: 'Enter specific address', prefixIcon: Icons.location_on_outlined),
              const SizedBox(height: 32),
              GlassButton(
                text: 'Next', 
                onPressed: () {
                  final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {};
                  final data = {
                    ...args,
                    'title': _titleCtrl.text.trim(),
                    'description': _descCtrl.text.trim(),
                    'price': _price,
                    'address': _addressCtrl.text.trim(),
                  };
                  Navigator.pushNamed(context, AppRoutes.uploadPhotos, arguments: data);
                }
              ),
            ],
          ),
        ),
      ),
    );
  }
}
