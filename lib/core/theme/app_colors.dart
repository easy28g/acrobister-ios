import 'package:material_ui/material_ui.dart';

/// Палитра ACROBISTER / OCTOPOD — голубой→бирюзовый градиент.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF1E88E5);      // основной синий
  static const Color primaryDark = Color(0xFF0D6EBD);
  static const Color teal = Color(0xFF17A5C4);         // бирюзовый акцент
  static const Color deepTeal = Color(0xFF0E6E8C);

  static const Color bg = Color(0xFFF2F4F7);           // фон экранов
  static const Color card = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF17324D);          // основной текст
  static const Color inkSoft = Color(0xFF5B7086);      // вторичный текст
  static const Color line = Color(0xFFE2E8F0);

  static const Color danger = Color(0xFFE53935);
  static const Color success = Color(0xFF2E7D32);

  /// Фирменный градиент кнопок и логотипа.
  static const LinearGradient brandGradient = LinearGradient(
    colors: [Color(0xFF2AA9E0), Color(0xFF1E7CC4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient logoGradient = LinearGradient(
    colors: [Color(0xFF34B3D9), Color(0xFF0E5E86)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
