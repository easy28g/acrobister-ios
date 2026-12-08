class Ticket {
  final String id;
  final String eventId;
  final String eventTitle;
  final String coverUrl;
  final String code;

  /// Данные, указанные покупателем на сайте при оплате
  final String name;
  final String phone;
  final String email;

  final DateTime date;
  final String time;
  final String status; // new / active / used

  const Ticket({
    required this.id,
    required this.eventId,
    required this.eventTitle,
    required this.coverUrl,
    required this.code,
    required this.name,
    required this.phone,
    required this.email,
    required this.date,
    required this.time,
    required this.status,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
        id: json['id']?.toString() ?? '',
        eventId: json['eventId']?.toString() ?? '',
        eventTitle: json['eventTitle'] ?? '',
        coverUrl: json['coverUrl'] ?? '',
        code: json['code'] ?? '',
        name: json['name'] ?? '',
        phone: json['phone'] ?? '',
        email: json['email'] ?? '',
        date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
        time: json['time'] ?? '',
        status: json['status'] ?? 'active',
      );
}
