import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';

class GlassNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const GlassNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.home_work_outlined, activeIcon: Icons.home_work, label: 'To-Let'),
      _NavItem(icon: Icons.chat_bubble_outline, activeIcon: Icons.chat_bubble, label: 'Chat'),
      _NavItem(icon: Icons.home_outlined, activeIcon: Icons.home_filled, label: 'Home'),
      _NavItem(icon: Icons.local_shipping_outlined, activeIcon: Icons.local_shipping, label: 'Transport'),
      _NavItem(icon: Icons.person_outline, activeIcon: Icons.person, label: 'About'),
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusXXL),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.radiusXXL),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 72,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.92),
                  AppColors.mintLight.withValues(alpha: 0.85),
                ],
              ),
              borderRadius: BorderRadius.circular(AppConstants.radiusXXL),
              border: Border.all(
                color: AppColors.primaryBlue.withValues(alpha: 0.08),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(items.length, (index) {
                final isActive = currentIndex == index;
                final isHome = index == 2;
                return GestureDetector(
                  onTap: () => onTap(index),
                  behavior: HitTestBehavior.opaque,
                  child: isHome
                      ? _buildHomeButton(items[index], isActive)
                      : _buildNavItem(items[index], isActive),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHomeButton(_NavItem item, bool isActive) {
    return AnimatedContainer(
      duration: AppConstants.defaultDuration,
      curve: Curves.easeInOut,
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        gradient: isActive ? AppColors.blueGradient : null,
        color: isActive ? null : AppColors.primaryBlue.withValues(alpha: 0.1),
        shape: BoxShape.circle,
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppColors.primaryBlue.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Icon(
        isActive ? item.activeIcon : item.icon,
        color: isActive ? Colors.white : AppColors.primaryBlue,
        size: 28,
      ),
    );
  }

  Widget _buildNavItem(_NavItem item, bool isActive) {
    return AnimatedContainer(
      duration: AppConstants.defaultDuration,
      curve: Curves.easeInOut,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedScale(
            scale: isActive ? 1.15 : 1.0,
            duration: AppConstants.defaultDuration,
            child: Icon(
              isActive ? item.activeIcon : item.icon,
              color: isActive ? AppColors.primaryBlue : AppColors.textSecondary,
              size: 24,
            ),
          ),
          const SizedBox(height: 2),
          AnimatedDefaultTextStyle(
            duration: AppConstants.defaultDuration,
            style: TextStyle(
              fontSize: 9,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? AppColors.primaryBlue : AppColors.textSecondary,
            ),
            child: Text(item.label),
          ),
          // Active indicator dot
          AnimatedContainer(
            duration: AppConstants.defaultDuration,
            margin: const EdgeInsets.only(top: 2),
            width: isActive ? 5 : 0,
            height: isActive ? 5 : 0,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _NavItem({required this.icon, required this.activeIcon, required this.label});
}
