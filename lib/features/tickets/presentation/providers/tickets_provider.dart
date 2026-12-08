import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/storage/local_tickets.dart';
import '../../data/tickets_repository.dart';
import '../../domain/ticket.dart';

final ticketsRepositoryProvider = Provider((ref) => TicketsRepository());

/// Билеты этого устройства.
final myTicketsProvider = FutureProvider<List<Ticket>>((ref) {
  return ref.watch(ticketsRepositoryProvider).fetchMyTickets();
});

/// Карта eventId -> код билета из локального хранилища.
/// Нужна, чтобы на списке эвентов показать, куда уже есть доступ.
final activatedCodesProvider = FutureProvider<Map<String, String>>((ref) {
  return LocalTickets.instance.all();
});
