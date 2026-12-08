import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/gradient_banner.dart'; // <-- Импорт
import 'providers/events_provider.dart';
import 'widgets/day_card.dart';

class EventDetailScreen extends ConsumerWidget {
  final String eventId;
  const EventDetailScreen({super.key, required this.eventId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daysAsync = ref.watch(eventDaysProvider(eventId));

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: const Text('Карты зон'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.camera_alt, color: Colors.white),
        label: const Text('Я нашёл приз', style: TextStyle(color: Colors.white)),
        onPressed: () => context.push('/events/$eventId/upload'),
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(eventDaysProvider(eventId)),
        child: daysAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => ListView(children: [
            const SizedBox(height: 120),
            const Icon(Icons.lock_outline, size: 48, color: AppColors.inkSoft),
            const SizedBox(height: 12),
            Center(child: Text('$e', style: AppText.soft, textAlign: TextAlign.center)),
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: () => ref.invalidate(eventDaysProvider(eventId)),
                child: const Text('Повторить'),
              ),
            ),
          ]),
          data: (days) => ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            children: [
              // 1. Новая кнопка правил в самом верху под AppBar
              GradientBanner(
                title: 'Правила квеста\nНажмите, чтобы прочитать',
                onTap: () => context.push('/rules'),
                icon: Icons.assignment_outlined,
              ),
              const SizedBox(height: 20),

              // 2. Список карт
              ...days.isEmpty
                  ? [
                      const SizedBox(height: 60),
                      Center(child: Text('Карты пока не опубликованы', style: AppText.soft)),
                    ]
                  : days.map((d) => DayCard(day: d)).toList(),
            ],
          ),
        ),
      ),
    );
  }
}