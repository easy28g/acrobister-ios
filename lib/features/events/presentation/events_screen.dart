import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/gradient_banner.dart'; // <-- Импорт нового виджета
import '../../tickets/presentation/providers/tickets_provider.dart';
import 'providers/events_provider.dart';
import 'widgets/event_card.dart';

class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventsAsync = ref.watch(eventsProvider);
    final codesAsync = ref.watch(activatedCodesProvider);
    final codes = codesAsync.valueOrNull ?? {};

    return Scaffold(
      appBar: AppBar(
        title: const Text('ACROBISTER',
            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1)),
        actions: [
          IconButton(
            tooltip: 'Мои приглашения',
            icon: const Icon(Icons.confirmation_number_outlined),
            onPressed: () => context.push('/tickets'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(eventsProvider);
          ref.invalidate(activatedCodesProvider);
        },
        child: eventsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => _ErrorState(
            message: '$e',
            onRetry: () => ref.invalidate(eventsProvider),
          ),
          data: (events) => ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              // 1. Кнопка ввода кода
              GradientBanner(
                title: 'Есть код приглашения?\nВведите его здесь',
                onTap: () => context.push('/enter-code'),
              ),
              const SizedBox(height: 12),
              
              // 2. Новая кнопка правил (в таком же стиле)
              GradientBanner(
                title: 'Правила квеста\nНажмите, чтобы прочитать',
                onTap: () => context.push('/rules'),
                icon: Icons.assignment_outlined, // Иконка правил
              ),
              const SizedBox(height: 16),

              // 3. Список эвентов
              if (events.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 80),
                  child: Center(
                    child: Text('Пока нет активных эвентов', style: AppText.soft),
                  ),
                )
              else
                ...events.map((e) {
                  final hasTicket = codes.containsKey(e.id);
                  return EventCard(
                    event: e,
                    hasTicket: hasTicket,
                    onAction: () => hasTicket
                        ? context.push('/events/${e.id}')
                        : context.push('/enter-code'),
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }
}

// _InstructionBanner и _ErrorState оставляем внизу файла
class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 120),
        const Icon(Icons.cloud_off, size: 48, color: AppColors.inkSoft),
        const SizedBox(height: 12),
        Center(child: Text(message, style: AppText.soft, textAlign: TextAlign.center)),
        const SizedBox(height: 16),
        Center(child: TextButton(onPressed: onRetry, child: const Text('Повторить'))),
      ],
    );
  }
}