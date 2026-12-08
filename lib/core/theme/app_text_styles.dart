import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

class AppText {
  AppText._();

  static const TextStyle h1 = TextStyle(
    fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.ink, letterSpacing: -0.3);

  static const TextStyle h2 = TextStyle(
    fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primary);

  static const TextStyle title = TextStyle(
    fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.ink);

  static const TextStyle body = TextStyle(
    fontSize: 15, color: AppColors.ink, height: 1.4);

  static const TextStyle soft = TextStyle(
    fontSize: 13, color: AppColors.inkSoft);

  static const TextStyle button = TextStyle(
    fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.3);
}
