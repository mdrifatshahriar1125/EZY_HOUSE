import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../core/animations/hero_tags.dart';
import '../../models/driver_model.dart';
import '../../widgets/glass/glass_container.dart';
import '../../widgets/glass/glass_button.dart';
import '../../models/transport_booking_model.dart';
import '../../models/transaction_model.dart';
import '../../services/booking_service.dart';
import '../../services/transaction_service.dart';
import '../../services/auth_service.dart';

class DriverDetailScreen extends StatefulWidget {
  final DriverModel driver;
  const DriverDetailScreen({super.key, required this.driver});

  @override
  State<DriverDetailScreen> createState() => _DriverDetailScreenState();
}

class _DriverDetailScreenState extends State<DriverDetailScreen> {
  bool _isBooking = false;

  Future<void> _bookTransport() async {
    final userId = AuthService.currentUser?.uid;
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please login to book transport')));
      return;
    }

    setState(() => _isBooking = true);

    final charge = widget.driver.charge > 0 ? widget.driver.charge : 500.0;

    // Create Transport Booking
    final booking = TransportBookingModel(
      id: '',
      userId: userId,
      driverId: widget.driver.id,
      driverName: widget.driver.name,
      transportType: widget.driver.transportType,
      charge: charge,
      bookingDate: DateTime.now(),
      status: 'Confirmed',
    );
    await BookingService.addBooking(booking);

    // Create Transaction Record
    final txn = TransactionModel(
      id: '',
      userId: userId,
      title: 'Transport Booking - ${widget.driver.name}',
      amount: charge,
      isCredit: false,
      status: 'Completed',
      date: DateTime.now(),
    );
    await TransactionService.addTransaction(txn);

    setState(() => _isBooking = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Transport Booked Successfully!')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final driver = widget.driver;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 12),
                  Text('Drivers Details', style: AppTextStyles.headlineLarge),
                ],
              ),
              const SizedBox(height: 24),
              // Avatar
              Center(
                child: Hero(
                  tag: HeroTags.driverAvatar(driver.id),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundImage: driver.avatarUrl.isNotEmpty
                        ? CachedNetworkImageProvider(driver.avatarUrl)
                        : null,
                    child: driver.avatarUrl.isEmpty
                        ? const Icon(Icons.person, size: 40, color: Colors.white)
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Glass info card
              GlassContainer(
                backgroundColor: Colors.white.withOpacity(0.85),
                borderColor: Colors.grey.shade200,
                blur: 6,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _infoRow('Name', driver.name),
                    _infoRow('Transport', driver.transportType),
                    _infoRow('Address', driver.address.isEmpty ? 'N/A' : driver.address),
                    _infoRow('Charge', driver.charge > 0 ? '৳${driver.charge.toInt()}/up down' : 'N/A'),
                    _infoRow('Mobile No', driver.phone),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Reviews
              Text('Reviews:', style: AppTextStyles.titleLarge),
              const SizedBox(height: 12),
              if (driver.reviews.isEmpty)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                  ),
                  child: Center(child: Text('No reviews yet', style: AppTextStyles.bodySmall)),
                )
              else
                ...List.generate(driver.reviews.length, (i) {
                  final r = driver.reviews[i];
                  return TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: Duration(milliseconds: 300 + (i * 80)),
                    curve: Curves.easeOutCubic,
                    builder: (_, val, child) => Opacity(
                      opacity: val,
                      child: Transform.translate(offset: Offset(0, 15 * (1 - val)), child: child),
                    ),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                            child: const Icon(Icons.person, size: 18, color: AppColors.primaryBlue),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(r.text, style: AppTextStyles.bodyMedium),
                          ),
                          Row(
                            children: List.generate(5, (j) => Icon(
                              j < r.rating ? Icons.star : Icons.star_border,
                              color: AppColors.starYellow,
                              size: 16,
                            )),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              const SizedBox(height: 32),
              GlassButton(
                text: _isBooking ? 'Booking...' : 'Book Transport',
                isLoading: _isBooking,
                onPressed: _isBooking ? () {} : _bookTransport,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(label, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600, fontStyle: FontStyle.italic)),
          ),
          Text(': ', style: AppTextStyles.bodyMedium),
          Expanded(child: Text(value, style: AppTextStyles.bodyMedium)),
        ],
      ),
    );
  }
}
