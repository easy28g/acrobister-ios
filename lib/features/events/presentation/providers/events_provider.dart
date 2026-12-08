import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/events_repository.dart';
import '../../domain/event.dart';           // было ../../domain
import '../../domain/event_day.dart';       // было ../../domain

final eventsRepositoryProvider = Provider((ref) => EventsRepository());

final eventsProvider = FutureProvider<List<Event>>((ref) {
  return ref.watch(eventsRepositoryProvider).fetchEvents();
});

final eventDaysProvider =
    FutureProvider.family<List<EventDay>, String>((ref, eventId) {
  return ref.watch(eventsRepositoryProvider).fetchDays(eventId);
});

final singleEventProvider = Provider.family<Event?, String>((ref, eventId) {
  final events = ref.watch(eventsProvider).valueOrNull;
  if (events == null) return null;
  try {
    return events.firstWhere((e) => e.id == eventId);
  } catch (_) {
    return null;
  }
});