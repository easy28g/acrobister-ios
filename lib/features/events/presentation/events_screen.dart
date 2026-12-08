import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/quick_actions_panel.dart';
import '../../../core/widgets/shimmer_loading.dart';
import '../../../core/widgets/empty_state.dart'; 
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
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(eventsProvider);
          ref.invalidate(activatedCodesProvider);
        },
        child: eventsAsync.when(
          loading: () => ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: const [
              Row(
                children: [
                  Expanded(child: ShimmerBox(height: 100, borderRadius: BorderRadius.all(Radius.circular(16)))),
                  SizedBox(width: 12),
                  Expanded(child: ShimmerBox(height: 100, borderRadius: BorderRadius.all(Radius.circular(16)))),
                  SizedBox(width: 12),
                  Expanded(child: ShimmerBox(height: 100, borderRadius: BorderRadius.all(Radius.circular(16)))),
                ],
              ),
              SizedBox(height: 24),
              EventCardSkeleton(),
              EventCardSkeleton(),
              EventCardSkeleton(),
            ],
          ),
          error: (e, _) => _ErrorState(
            message: '$e',
            onRetry: () => ref.invalidate(eventsProvider),
          ),
          data: (events) => ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              QuickActionsPanel(
                onEnterCode: () => context.push('/enter-code'),
                onMyTickets: () => context.push('/tickets'),
                onRules: () => context.push('/rules'),
              ),
              const SizedBox(height: 24),
              if (events.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: EmptyState(
                    title: 'Пока тихо...',
                    subtitle: 'Новые квесты появятся здесь. Следите за обновлениями!',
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