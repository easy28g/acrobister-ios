import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'pressable_scale.dart';

class GradientBanner extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final IconData icon;

  const GradientBanner({
    super.key,
    required this.title,
    required this.onTap,
    this.icon = Icons.chevron_right,
  });

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scaleDown: 0.97, // Баннеры большие, их можно сжимать чуть меньше
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    height: 1.3),
              ),
            ),
            Icon(icon, color: Colors.white),
          ],
        ),
      ),
    );
  }
}