import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/device_id.dart';
import '../../../core/storage/local_tickets.dart';
import '../domain/ticket.dart';

class TicketsRepository {
  final _dio = DioClient.instance.dio;

  /// Билеты, активированные на этом устройстве.
  Future<List<Ticket>> fetchMyTickets() async {
    try {
      final resp = await _dio.get(Api.myTickets);
      return (resp.data as List).map((e) => Ticket.fromJson(e)).toList();
    } catch (e) {
      throw DioClient.toApiException(e);
    }
  }

  /// Активация кода, полученного на почту после покупки на сайте.
  /// Личные данные не запрашиваем — они уже привязаны к билету.
  Future<Ticket> activate(String code) async {
    final normalized = code.trim().toUpperCase();
    try {
      final deviceId = await DeviceId.instance.get();
      final resp = await _dio.post(Api.activate, data: {
        'code': normalized,
        'deviceId': deviceId,
      });
      final ticket = Ticket.fromJson(resp.data);
      // Запоминаем локально нормализованный код, чтобы последующие
      // запросы карт/фото шли с тем же регистром, что и при активации.
      await LocalTickets.instance.save(ticket.eventId, normalized);
      return ticket;
    } catch (e) {
      throw DioClient.toApiException(e);
    }
  }
}