import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../models/transaction_model.dart';
import '../../services/auth_service.dart';
import '../../services/transaction_service.dart';
import '../../widgets/glass/glass_button.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});
  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _selected = -1;
  bool _isProcessing = false;

  final _methods = [
    {'name': 'bKash', 'color': Color(0xFFE2136E), 'icon': Icons.phone_android},
    {'name': 'Nagad', 'color': Color(0xFFFF6A00), 'icon': Icons.phone_android},
    {'name': 'SureCash', 'color': Color(0xFF00A651), 'icon': Icons.phone_android},
    {'name': 'Rocket', 'color': Color(0xFF8B2293), 'icon': Icons.phone_android},
    {'name': 'Cash on Delivery', 'color': Color(0xFF4CAF50), 'icon': Icons.local_shipping},
  ];

  Future<void> _confirmPayment(String propertyTitle, double amount) async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);

    final userId = AuthService.currentUser?.uid;
    if (userId == null) {
      setState(() => _isProcessing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login to continue')),
      );
      return;
    }

    // Save transaction to Firestore
    final txn = TransactionModel(
      id: '',
      userId: userId,
      title: 'Rent Payment - $propertyTitle',
      amount: amount,
      isCredit: false,
      status: 'Completed',
      date: DateTime.now(),
    );

    final success = await TransactionService.addTransaction(txn);
    setState(() => _isProcessing = false);

    if (!mounted) return;

    if (success) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64, height: 64,
                decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
                child: const Icon(Icons.check, color: Colors.white, size: 32),
              ),
              const SizedBox(height: 16),
              Text('Payment Successful!', style: AppTextStyles.titleLarge),
              const SizedBox(height: 8),
              Text('Your booking has been confirmed.', style: AppTextStyles.bodySmall),
              const SizedBox(height: 4),
              Text('৳${amount.toInt()} paid via ${_methods[_selected]['name']}',
                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.primaryBlue)),
              const SizedBox(height: 20),
              GlassButton(
                text: 'Back to Home',
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  Navigator.pushReplacementNamed(context, '/home');
                },
              ),
            ],
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Payment failed. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Receive property info from checkout screen
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final propertyTitle = args?['title'] as String? ?? 'Property';
    final amount = (args?['amount'] as num?)?.toDouble() ?? 0.0;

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
                  Text('Payment Methods', style: AppTextStyles.headlineLarge),
                ],
              ),
              const SizedBox(height: 4),
              Text('Select your payment method', style: AppTextStyles.bodySmall),
              if (amount > 0) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.home_outlined, size: 16, color: AppColors.primaryBlue),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          '$propertyTitle  •  ৳${amount.toInt()}/month',
                          style: AppTextStyles.bodySmall.copyWith(color: AppColors.primaryBlue, fontWeight: FontWeight.w600),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: _methods.length,
                  itemBuilder: (_, i) {
                    final m = _methods[i];
                    final isActive = _selected == i;
                    return GestureDetector(
                      onTap: () => setState(() => _selected = i),
                      child: AnimatedContainer(
                        duration: AppConstants.defaultDuration,
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isActive ? (m['color'] as Color).withOpacity(0.1) : Colors.white,
                          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                          border: Border.all(
                            color: isActive ? m['color'] as Color : Colors.grey.shade200,
                            width: isActive ? 2 : 1,
                          ),
                          boxShadow: isActive
                              ? [BoxShadow(color: (m['color'] as Color).withOpacity(0.15), blurRadius: 12, offset: const Offset(0, 4))]
                              : null,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48, height: 48,
                              decoration: BoxDecoration(
                                color: (m['color'] as Color).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(m['icon'] as IconData, color: m['color'] as Color, size: 24),
                            ),
                            const SizedBox(width: 16),
                            Expanded(child: Text(m['name'] as String, style: AppTextStyles.titleMedium)),
                            AnimatedContainer(
                              duration: AppConstants.defaultDuration,
                              width: 24, height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: isActive ? m['color'] as Color : Colors.grey.shade400, width: 2),
                                color: isActive ? m['color'] as Color : Colors.transparent,
                              ),
                              child: isActive ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              _isProcessing
                  ? const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue))
                  : GlassButton(
                      text: 'Confirm Payment',
                      onPressed: _selected >= 0
                          ? () => _confirmPayment(propertyTitle, amount)
                          : () {},
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
