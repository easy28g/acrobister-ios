import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../domain/event.dart';

class EventCard extends StatelessWidget {
  final Event event;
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
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: Hero(
              tag: 'event_image_${event.id}',
              child: event.coverUrl.isEmpty
                  ? Container(
                      decoration:
                          const BoxDecoration(gradient: AppColors.logoGradient),
                      child: const Icon(Icons.image_outlined,
                          color: Colors.white54, size: 40),
                    )
                  : CachedNetworkImage(
                      imageUrl: event.coverUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(color: AppColors.line),
                      errorWidget: (_, __, ___) => Container(
                        color: AppColors.line,
                        child: const Icon(Icons.broken_image_outlined,
                            color: AppColors.inkSoft),
                      ),
                    ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.1),
                    Colors.black.withValues(alpha: 0.6),
                    Colors.black.withValues(alpha: 0.95), // <-- Еще темнее
                  ],
                  stops: const [0.3, 0.5, 0.7, 1.0], // Сдвинули стопы
                ),
              ),
            ),
          ),
          if (hasTicket)
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.success,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.success.withValues(alpha: 0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, size: 14, color: Colors.white),
                    SizedBox(width: 4),
                    Text('Доступ открыт',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Левая часть: Заголовок и Дата
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          right: 70), // <--- ВАЖНО: Отступ справа для кнопки
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.title,
                            style: AppText.h2.copyWith(
                              color: Colors.white,
                              fontSize: 20, // Чуть уменьшили размер
                              height: 1.2,
                              shadows: [
                                Shadow(
                                    offset: const Offset(0, 2),
                                    blurRadius: 8,
                                    color: Colors.black.withValues(alpha: 0.8)),
                              ],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.calendar_today_outlined,
                                  size: 14, color: Colors.white70),
                              const SizedBox(width: 6),
                              Flexible(
                                // <--- Чтобы дата не вылезала за границы
                                child: Text(
                                  '${df.format(event.startDate)} — ${df.format(event.endDate)}',
                                  style: AppText.soft.copyWith(
                                    color: Colors.white70,
                                    fontSize: 12, // Чуть уменьшили дату
                                    shadows: [
                                      Shadow(
                                          offset: const Offset(0, 1),
                                          blurRadius: 4,
                                          color: Colors.black
                                              .withValues(alpha: 0.6)),
                                    ],
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Правая часть: Кнопка
                  // Так как мы добавили отступ тексту, кнопку можно спокойно позиционировать
                  PressableScale(
                    onTap: onAction,
                    scaleDown: 0.9,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: hasTicket ? Colors.white : AppColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color:
                                (hasTicket ? Colors.black : AppColors.primary)
                                    .withValues(alpha: 0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Icon(
                        hasTicket ? Icons.arrow_forward : Icons.lock_open,
                        color: hasTicket ? AppColors.ink : Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}