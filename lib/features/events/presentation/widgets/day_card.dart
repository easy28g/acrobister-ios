import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../domain/event_day.dart';

class DayCard extends StatelessWidget {
  final EventDay day;
  final VoidCallback onTap; // <-- Новый параметр

  const DayCard({super.key, required this.day, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scaleDown: 0.98,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('ДЕНЬ ${day.dayNumber}', style: AppText.h2),
                const Icon(Icons.zoom_in, color: AppColors.inkSoft, size: 20), // Подсказка, что можно зуммить
              ],
            ),
            const SizedBox(height: 8),
            Text(day.title, style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: AspectRatio(
                aspectRatio: 16 / 10,
                child: day.zoneImageUrl.isEmpty
                    ? Container(
                        color: const Color(0xFFEDF1F5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.map_outlined, color: AppColors.inkSoft, size: 34),
                            const SizedBox(height: 6),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(day.description, style: AppText.soft, textAlign: TextAlign.center),
                            ),
                          ],
                        ),
                      )
                    : CachedNetworkImage(
                        imageUrl: day.zoneImageUrl,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                        errorWidget: (_, __, ___) => const Center(child: Icon(Icons.broken_image_outlined)),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}