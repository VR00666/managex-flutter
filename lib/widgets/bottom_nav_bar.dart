import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class CosmicBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CosmicBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.midnight.withOpacity(0.9),
            border: Border(
              top: BorderSide(
                color: AppColors.outlineVariant.withOpacity(0.2),
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.space_dashboard_outlined, 0),
              _buildNavItem(Icons.auto_awesome_motion, 1),
              _buildAddButton(),
              _buildNavItem(Icons.schedule, 3),
              _buildNavItem(Icons.settings, 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: isSelected
            ? BoxDecoration(
                color: AppColors.hyperBlue.withOpacity(0.2),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.hyperBlue.withOpacity(0.5),
                    blurRadius: 15,
                  )
                ],
              )
            : null,
        child: Icon(
          icon,
          color: isSelected ? AppColors.hyperBlue : AppColors.onSurfaceVariant.withOpacity(0.7),
          size: 26,
        ),
      ),
    );
  }

  Widget _buildAddButton() {
    return GestureDetector(
      onTap: () => onTap(2),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [AppColors.hyperBlue, AppColors.aurora],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.hyperBlue.withOpacity(0.6),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
          border: Border.all(color: AppColors.midnight, width: 2),
        ),
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 32,
        ),
      ),
    );
  }
}
