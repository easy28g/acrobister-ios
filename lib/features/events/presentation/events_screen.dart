import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../tickets/presentation/providers/tickets_provider.dart';
import 'providers/events_provider.dart';
import 'widgets/event_card.dart';

/// Главный экран приложения. Открывается сразу — входа нет.
class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventsAsync = ref.watch(eventsProvider);
    final codesAsync = ref.watch(activatedCodesProvider);
    final codes = codesAsync.valueOrNull ?? <String, dynamic>{};

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ACROBISTER',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Правила квеста',
            icon: const Icon(Icons.menu_book), // или Icons.article_outlined
            onPressed: () => context.push('/rules'),
          ),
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
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
          error: (e, _) => _ErrorState(
            message: '$e',
            onRetry: () => ref.invalidate(eventsProvider),
          ),
          data: (events) => ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              _InstructionBanner(
                onTap: () => context.push('/enter-code'),
              ),
              const SizedBox(height: 16),

              if (events.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 80),
                  child: Center(
                    child: Text(
                      'Пока нет активных эвентов',
                      style: AppText.soft,
                    ),
                  ),
                )
              else
                ...events.map((event) {
                  final isDemoEvent = event.id == 'demo_event';
                  final hasTicket = codes.containsKey(event.id);

                  return EventCard(
                    event: event,
                    hasTicket: isDemoEvent || hasTicket,
                    onAction: () {
                      if (isDemoEvent) {
                      // Демо открывается всегда.
                        context.push('/events/${event.id}');
                      } else if (hasTicket) {
                      // Основной эвент открывается при наличии билета.
                        context.push('/events/${event.id}');
                      } else {
                      // Для основного эвента без билета требуется код.
                        context.push('/enter-code');
                      }
                    },
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }
}

class _InstructionBanner extends StatelessWidget {
  final VoidCallback onTap;

  const _InstructionBanner({
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Row(
          children: [
            Expanded(
              child: Text(
                'Есть код приглашения?\nВведите его здесь',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 120),
        const Icon(
          Icons.cloud_off,
          size: 48,
          color: AppColors.inkSoft,
        ),
        const SizedBox(height: 12),
        Center(
          child: Text(
            message,
            style: AppText.soft,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: TextButton(
            onPressed: onRetry,
            child: const Text('Повторить'),
          ),
        ),
      ],
    );
  }
}