import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/events/presentation/events_screen.dart';
import '../../features/events/presentation/event_detail_screen.dart';
import '../../features/tickets/presentation/enter_code_screen.dart';
import '../../features/tickets/presentation/my_tickets_screen.dart';
import '../../features/upload/presentation/upload_find_screen.dart';
import '../../features/events/presentation/rules_screen.dart'; 

/// Маршруты. Входа нет — приложение открывается сразу на списке эвентов.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/events',
    routes: [
      GoRoute(path: '/events', builder: (_, __) => const EventsScreen()),
      GoRoute(
        path: '/events/:id',
        builder: (_, s) => EventDetailScreen(eventId: s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/events/:id/upload',
        builder: (_, s) => UploadFindScreen(eventId: s.pathParameters['id']!),
      ),
      GoRoute(path: '/tickets', builder: (_, __) => const MyTicketsScreen()),
      GoRoute(path: '/enter-code', builder: (_, __) => const EnterCodeScreen()),
      GoRoute(
        path: '/enter-code',
        builder: (context, state) => EnterCodeScreen(
          eventId: state.extra as String?,
        ),
      ),
      GoRoute(
        path: '/rules',
        builder: (_, __) => const RulesScreen(),
      ),
    ],
    errorBuilder: (_, s) => Scaffold(
      body: Center(child: Text('Маршрут не найден: ${s.uri}')),
    ),
  );
});
