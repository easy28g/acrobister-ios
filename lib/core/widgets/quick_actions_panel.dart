import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class QuickActionsPanel extends StatelessWidget {
  final VoidCallback onEnterCode;
  final VoidCallback onMyTickets;
  final VoidCallback onRules;

  const QuickActionsPanel({
    super.key,
    required this.onEnterCode,
    required this.onMyTickets,
    required this.onRules,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _ActionCard(icon: Icons.confirmation_number_outlined, label: 'Ввести код', onTap: onEnterCode)),
        const SizedBox(width: 12),
        Expanded(child: _ActionCard(icon: Icons.badge_outlined, label: 'Мои билеты', onTap: onMyTickets)),
        const SizedBox(width: 12),
        Expanded(child: _ActionCard(icon: Icons.article_outlined, label: 'Правила', onTap: onRules)),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionCard({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Градиентный кружок
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.brandGradient,
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppText.soft.copyWith(
                fontWeight: FontWeight.w700, // Жирнее
                color: AppColors.ink,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}