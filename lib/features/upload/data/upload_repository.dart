import 'dart:io';
import 'package:dio/dio.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/local_tickets.dart';

class UploadRepository {
  final _dio = DioClient.instance.dio;

  /// Отправка фото найденного автомобиля. Участник опознаётся кодом билета.
  Future<void> uploadFind(String eventId, File photo) async {
    final code = await LocalTickets.instance.codeFor(eventId);
    if (code == null) {
      throw ApiException('Нет активного билета для этого эвента',
          statusCode: 403);
    }
    try {
      final form = FormData.fromMap({
        'photo': await MultipartFile.fromFile(photo.path, filename: 'find.jpg'),
      });
      await _dio.post(Api.submitFind(eventId, code), data: form);
    } catch (e) {
      throw DioClient.toApiException(e);
    }
  }
}