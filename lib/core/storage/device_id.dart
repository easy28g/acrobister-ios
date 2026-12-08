import 'dart:math';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Постоянный идентификатор устройства.
/// Генерируется один раз при первом запуске и хранится в Keychain/Keystore.
/// К нему привязывается активированный билет — один код работает
/// только на одном телефоне.
class DeviceId {
  DeviceId._();
  static final DeviceId instance = DeviceId._();

  static const _key = 'device_id';
  final _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  String? _cached;

  Future<String> get() async {
    if (_cached != null) return _cached!;

    var id = await _storage.read(key: _key);
    if (id == null || id.isEmpty) {
      id = _generate();
      await _storage.write(key: _key, value: id);
    }
    _cached = id;
    return id;
  }

  String _generate() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final rnd = Random.secure();
    return List.generate(32, (_) => chars[rnd.nextInt(chars.length)]).join();
  }
}
