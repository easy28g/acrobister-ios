/// Единая модель ошибки для всего приложения.
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;

  /// Сообщение сервера показываем в приоритете — оно точнее.
  factory ApiException.fromStatus(int? code, [String? serverMessage]) {
    switch (code) {
      case 400:
        return ApiException(serverMessage ?? 'Неверный запрос', statusCode: code);
      case 403:
        return ApiException(serverMessage ?? 'Нужен активный билет', statusCode: code);
      case 404:
        return ApiException(serverMessage ?? 'Такого кода не существует', statusCode: code);
      case 409:
        return ApiException(serverMessage ?? 'Билет уже активирован', statusCode: code);
      case 500:
      case 502:
      case 503:
        return ApiException('Сервер недоступен, попробуйте позже', statusCode: code);
      default:
        return ApiException(serverMessage ?? 'Что-то пошло не так', statusCode: code);
    }
  }
}
