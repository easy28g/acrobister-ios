import '../../../core/network/api_endpoints.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/local_tickets.dart';
import '../domain/event.dart';
import '../domain/event_day.dart';

class EventsRepository {
  final _dio = DioClient.instance.dio;

  /// Список эвентов — доступен без билета, это главный экран.
  Future<List<Event>> fetchEvents() async {
    try {
      final resp = await _dio.get(Api.events);
      return (resp.data as List).map((e) => Event.fromJson(e)).toList();
    } catch (e) {
      throw DioClient.toApiException(e);
    }
  }

  /// Дни с картами зон. Нужен код активированного билета.
  Future<List<EventDay>> fetchDays(String eventId) async {
    final code = await LocalTickets.instance.codeFor(eventId);
    if (code == null) {
      throw ApiException('Нет активного билета для этого эвента',
          statusCode: 403);
    }
    try {
      final resp = await _dio.get(Api.eventDays(eventId, code));
      return (resp.data as List).map((e) => EventDay.fromJson(e)).toList();
    } catch (e) {
      throw DioClient.toApiException(e);
    }
  }
}