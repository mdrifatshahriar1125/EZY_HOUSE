import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../models/driver_model.dart';
import '../../navigation/app_router.dart';

class TransportServiceScreen extends StatelessWidget {
  const TransportServiceScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final services = [
      {'name': 'Large Pick-Up', 'icon': Icons.local_shipping, 'color': Color(0xFF2196F3), 'drivers': DriverModel.demoLargePickup},
      {'name': 'Small Pick-Up', 'icon': Icons.airport_shuttle, 'color': Color(0xFF4CAF50), 'drivers': DriverModel.demoSmallPickup},
      {'name': 'Van - Gari', 'icon': Icons.directions_bus, 'color': Color(0xFFFF9800), 'drivers': DriverModel.demoVanGari},
      {'name': 'Rickshaw', 'icon': Icons.pedal_bike, 'color': Color(0xFFE91E63), 'drivers': DriverModel.demoRickshaw},
      {'name': 'C.N.G', 'icon': Icons.electric_rickshaw, 'color': Color(0xFF009688), 'drivers': DriverModel.demoCNG},
      {'name': 'Laborer', 'icon': Icons.engineering, 'color': Color(0xFF795548), 'drivers': DriverModel.demoLaborer},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 12),
                  Text('Transport Service', style: AppTextStyles.headlineLarge),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 0.95,
                  ),
                  itemCount: services.length,
                  itemBuilder: (_, i) {
                    final s = services[i];
                    return TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: Duration(milliseconds: 300 + (i * 100)),
                      curve: Curves.easeOutBack,
                      builder: (_, val, child) => Opacity(
                        opacity: val,
                        child: Transform.scale(scale: 0.8 + 0.2 * val, child: child),
                      ),
                      child: GestureDetector(
                        onTap: () => Navigator.pushNamed(context, AppRoutes.driverList, arguments: {
                          'title': '${s['name']} Drivers',
                          'drivers': s['drivers'],
                        }),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 16, offset: const Offset(0, 4))],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 64, height: 64,
                                decoration: BoxDecoration(
                                  color: (s['color'] as Color).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(s['icon'] as IconData, color: s['color'] as Color, size: 36),
                              ),
                              const SizedBox(height: 12),
                              Text(s['name'] as String, style: AppTextStyles.titleMedium, textAlign: TextAlign.center),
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
      ),
    );
  }
}
