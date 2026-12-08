class EventDay {
  final int dayNumber;
  final String title;
  final String description;
  final String zoneImageUrl; // карта зоны с бэкенда
  final DateTime? date;

  const EventDay({
    required this.dayNumber,
    required this.title,
    required this.description,
    required this.zoneImageUrl,
    this.date,
  });

  factory EventDay.fromJson(Map<String, dynamic> json) => EventDay(
        dayNumber: json['dayNumber'] ?? 0,
        title: json['title'] ?? '',
        description: json['description'] ?? '',
        zoneImageUrl: json['zoneImageUrl'] ?? '',
        date: DateTime.tryParse(json['date'] ?? ''),
      );
}
