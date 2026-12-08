import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Коды билетов, активированных на этом устройстве.
/// Хранятся локально, чтобы приложение знало, к каким эвентам
/// у участника есть доступ — аккаунтов в системе нет.
class LocalTickets {
  LocalTickets._();
  static final LocalTickets instance = LocalTickets._();

  static const _key = 'activated_codes';
  final _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  /// eventId -> код билета
  Future<Map<String, String>> all() async {
    final raw = await _storage.read(key: _key);
    if (raw == null || raw.isEmpty) return {};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return map.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      return {};
    }
  }

  Future<void> save(String eventId, String code) async {
    final map = await all();
    map[eventId] = code;
    await _storage.write(key: _key, value: jsonEncode(map));
  }

  /// Код билета для конкретного эвента, если он активирован.
  Future<String?> codeFor(String eventId) async => (await all())[eventId];

  Future<void> remove(String eventId) async {
    final map = await all();
    map.remove(eventId);
    await _storage.write(key: _key, value: jsonEncode(map));
  }

  Future<void> clear() => _storage.delete(key: _key);
}
