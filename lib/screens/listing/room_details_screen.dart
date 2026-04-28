import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../navigation/app_router.dart';
import '../../widgets/glass/glass_button.dart';
import '../../widgets/glass/glass_text_field.dart';

class RoomDetailsScreen extends StatefulWidget {
  const RoomDetailsScreen({super.key});
  @override
  State<RoomDetailsScreen> createState() => _RoomDetailsScreenState();
}

class _RoomDetailsScreenState extends State<RoomDetailsScreen> {
  double _price = 10000;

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  Stack(
                    children: [
                      const Icon(Icons.notifications_outlined, size: 28),
                      Positioned(right: 0, top: 0, child: Container(
                        width: 10, height: 10,
                        decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      )),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Details About Room', style: AppTextStyles.headlineLarge),
              const SizedBox(height: 20),
              Text('Discription', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              Container(
                height: 100,
                decoration: BoxDecoration(color: AppColors.inputBg, borderRadius: BorderRadius.circular(16)),
                child: const TextField(maxLines: 4, decoration: InputDecoration(hintText: 'Write description...', border: InputBorder.none, contentPadding: EdgeInsets.all(16))),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Select price', style: AppTextStyles.titleMedium),
                  Text('৳${_price.toInt() ~/ 1000}K', style: AppTextStyles.price.copyWith(color: AppColors.primaryBlue)),
                ],
              ),
              Slider(value: _price, min: 1000, max: 50000, divisions: 49, activeColor: AppColors.primaryBlue, inactiveColor: Colors.grey.shade200, onChanged: (v) => setState(() => _price = v)),
              const SizedBox(height: 16),
              Text('Mention your Rules for Renter :', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              Container(
                height: 80,
                decoration: BoxDecoration(color: AppColors.inputBg, borderRadius: BorderRadius.circular(16)),
                child: const TextField(maxLines: 3, decoration: InputDecoration(hintText: 'Rules...', border: InputBorder.none, contentPadding: EdgeInsets.all(16))),
              ),
              const SizedBox(height: 16),
              Text('Your House Type :', style: AppTextStyles.titleMedium),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text('Select type', style: AppTextStyles.bodySmall), const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary)],
                ),
              ),
              const SizedBox(height: 32),
              Center(child: GlassButton(text: 'Continue', width: 180, onPressed: () => Navigator.pushNamed(context, AppRoutes.uploadPhotos))),
            ],
          ),
        ),
      ),
    );
  }
}
