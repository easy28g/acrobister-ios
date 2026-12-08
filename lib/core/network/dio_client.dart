import 'package:dio/dio.dart';
import '../constants/app_constants.dart';
import '../storage/device_id.dart';
import 'api_exception.dart';

/// Настроенный dio. Токенов нет — участники не авторизуются.
/// В каждый запрос подставляется идентификатор устройства.
class DioClient {
  DioClient._();
  static final DioClient instance = DioClient._();

  late final Dio dio = _build();

  Dio _build() {
    final d = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Content-Type': 'application/json'},
    ));

    d.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        options.headers['X-Device-Id'] = await DeviceId.instance.get();
        handler.next(options);
      },
    ));

    return d;
  }

  /// Превращает DioException в понятный ApiException.
  static ApiException toApiException(Object error) {
    if (error is DioException) {
      if (error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.connectionTimeout) {
        return ApiException('Нет соединения с сервером');
      }
      final code = error.response?.statusCode;
      final msg = error.response?.data is Map
          ? (error.response?.data['message'] as String?)
          : null;
      return ApiException.fromStatus(code, msg);
    }
    return ApiException('Неизвестная ошибка');
  }
}
