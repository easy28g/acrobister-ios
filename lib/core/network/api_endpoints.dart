class Api {
  Api._();

  // Эвенты
  static const String events = '/api/events';
  static String eventDays(String eventId, String code) =>
      '/api/events/$eventId/days?code=$code';

  // Билеты
  static const String myTickets = '/api/tickets';
  static const String activate = '/api/tickets/activate';

  // Отправка фото находки
  static String submitFind(String eventId, String code) =>
      '/api/events/$eventId/find?code=$code';
}
