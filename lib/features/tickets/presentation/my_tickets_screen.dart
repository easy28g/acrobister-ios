import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/gradient_button.dart';
import '../domain/ticket.dart';
import 'invitation_sheet.dart';
import 'providers/tickets_provider.dart';

class MyTicketsScreen extends ConsumerWidget {
  const MyTicketsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketsAsync = ref.watch(myTicketsProvider);
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: const Text('Мои приглашения'),
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(myTicketsProvider),
        child: ticketsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => ListView(children: [
            const SizedBox(height: 120),
            const Icon(Icons.cloud_off, size: 48, color: AppColors.inkSoft),
            const SizedBox(height: 12),
            Center(child: Text('$e', style: AppText.soft, textAlign: TextAlign.center)),
          ]),
          data: (tickets) => tickets.isEmpty
              ? ListView(children: [
                  const SizedBox(height: 100),
                  const Icon(Icons.confirmation_number_outlined,
                      size: 48, color: AppColors.inkSoft),
                  const SizedBox(height: 12),
                  const Center(child: const Text('У вас пока нет приглашений', style: AppText.soft)),
                  const SizedBox(height: 20),
                  Center(
                    child: TextButton.icon(
                      onPressed: () => context.push('/enter-code'),
                      icon: const Icon(Icons.add),
                      label: const Text('Ввести код'),
                    ),
                  ),
                ])
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  children: tickets.map((t) => _TicketCard(ticket: t)).toList(),
                ),
        ),
      ),
    );
  }
}

class _TicketCard extends StatelessWidget {
  final Ticket ticket;
  const _TicketCard({required this.ticket});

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
          AspectRatio(
            aspectRatio: 16 / 6,
            child: ticket.coverUrl.isEmpty
                ? Container(decoration: const BoxDecoration(gradient: AppColors.logoGradient))
                : CachedNetworkImage(imageUrl: ticket.coverUrl, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ticket.eventTitle, style: AppText.title),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 16, color: AppColors.primary),
                    const SizedBox(width: 6),
                    Expanded(child: Text(ticket.name, style: AppText.body)),
                    Text('${df.format(ticket.date)}   ${ticket.time}', style: AppText.soft),
                  ],
                ),
                const SizedBox(height: 14),
                GradientButton(
                  label: 'ПОКАЗАТЬ ПРИГЛАШЕНИЕ',
                  icon: Icons.badge_outlined,
                  onPressed: () => InvitationSheet.show(context, ticket),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
