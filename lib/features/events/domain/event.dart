class Event {
  final String id;
  final String title;
  final String coverUrl;
  final DateTime startDate;
  final DateTime endDate;

  const Event({
    required this.id,
    required this.title,
    required this.coverUrl,
    required this.startDate,
    required this.endDate,
  });

  factory Event.fromJson(Map<String, dynamic> json) => Event(
        id: json['id']?.toString() ?? '',
        title: json['title'] ?? '',
        coverUrl: json['coverUrl'] ?? '',
        startDate: DateTime.tryParse(json['startDate'] ?? '') ?? DateTime.now(),
        endDate: DateTime.tryParse(json['endDate'] ?? '') ?? DateTime.now(),
      );
}
