class AppConstants {
  AppConstants._();

  /// Базовый URL бэкенда — продакшн.
  /// Для локальной разработки временно ставь 'http://10.0.2.2:8080'
  /// (Android-эмулятор) или 'http://localhost:8080' (iOS/веб),
  /// но в релиз всегда идёт https://acrobister.com
  static const String baseUrl = 'https://acrobister.com';

  /// Сайт, где покупается билет.
  static const String siteUrl = 'https://acrobister.com';
}
