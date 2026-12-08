import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/gradient_banner.dart';
import '../../../core/widgets/full_screen_image.dart'; 
import 'providers/events_provider.dart';
import 'widgets/day_card.dart';

class EventDetailScreen extends ConsumerWidget {
  final String eventId;
  const EventDetailScreen({super.key, required this.eventId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daysAsync = ref.watch(eventDaysProvider(eventId));
    final event = ref.watch(singleEventProvider(eventId));

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220.0,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            leading: BackButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.black.withValues(alpha: 0.3)),
              ),
              onPressed: () => context.pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                event?.title ?? 'Карты зон',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  shadows: [Shadow(offset: Offset(0, 1), blurRadius: 4, color: Colors.black54)],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  if (event != null && event.coverUrl.isNotEmpty)
                    Hero(
                      tag: 'event_image_${event.id}',
                      child: CachedNetworkImage(imageUrl: event.coverUrl, fit: BoxFit.cover),
                    )
                  else
                    Container(decoration: const BoxDecoration(gradient: AppColors.logoGradient)),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                GradientBanner(
                  title: 'Мои приглашения\nПосмотреть купленные билеты',
                  onTap: () => context.push('/tickets'),
                  icon: Icons.confirmation_number_outlined,
                ),
                const SizedBox(height: 12),
                GradientBanner(
                  title: 'Правила квеста\nНажмите, чтобы прочитать',
                  onTap: () => context.push('/rules'),
                  icon: Icons.article_outlined,
                ),
                const SizedBox(height: 20),
                ...daysAsync.when(
                  loading: () => [const Center(child: CircularProgressIndicator())],
                  error: (e, _) => [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            const Icon(Icons.lock_outline, size: 48, color: AppColors.inkSoft),
                            const SizedBox(height: 12),
                            Text('$e', style: AppText.soft, textAlign: TextAlign.center),
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: () => ref.invalidate(eventDaysProvider(eventId)),
                              child: const Text('Повторить'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  data: (days) => days.isEmpty
                      ? [
                          const SizedBox(height: 40),
                          Center(child: Text('Карты пока не опубликованы', style: AppText.soft)),
                        ]
                      : days.map((d) => DayCard(
                          day: d,
                          onTap: () {
                            if (d.zoneImageUrl.isNotEmpty) {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => FullScreenImage(
                                    imageUrl: d.zoneImageUrl,
                                    title: d.title,
                                  ),
                                ),
                              );
                            }
                          },
                        )).toList(),
                ),
              ]),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.camera_alt, color: Colors.white),
        label: const Text('Я нашёл приз', style: TextStyle(color: Colors.white)),
        onPressed: () => context.push('/events/$eventId/upload'),
      ),
    );
  }
}