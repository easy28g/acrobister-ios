import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/gradient_button.dart';

import '../../domain/event.dart';

class EventCard extends StatelessWidget {
  final Event event;

  /// Активирован ли билет на этот эвент.
  final bool hasTicket;

  final VoidCallback onAction;

  const EventCard({
    super.key,
    required this.event,
    required this.hasTicket,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('dd.MM.yyyy');

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 16 / 7,
                child: event.coverUrl.isEmpty
                    ? Container(
                        decoration: const BoxDecoration(
                          gradient: AppColors.logoGradient,
                        ),
                        child: const Icon(
                          Icons.image_outlined,
                          color: Colors.white70,
                          size: 40,
                        ),
                      )
                    : AppImage(
                        path: event.coverUrl,
                        fit: BoxFit.cover,
                      ),
              ),
              if (hasTicket)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check,
                          size: 13,
                          color: Colors.white,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Доступ открыт',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.title, style: AppText.title),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 14,
                      color: AppColors.inkSoft,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${df.format(event.startDate)} — '
                      '${df.format(event.endDate)}',
                      style: AppText.soft,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                GradientButton(
                  label: hasTicket ? 'ОТКРЫТЬ КАРТЫ' : 'ВВЕСТИ КОД',
                  icon: hasTicket
                      ? Icons.map_outlined
                      : Icons.confirmation_number_outlined,
                  onPressed: onAction,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}