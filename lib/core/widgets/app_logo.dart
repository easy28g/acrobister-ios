import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Круглый логотип-осьминог в серебристом кольце (по макету OCTOPOD).
/// Осьминог нарисован упрощённо через CustomPainter — заменяемо на asset.
class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 96});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFFF4F6F8), Color(0xFFD8DEE6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: Colors.white, width: size * 0.05),
      ),
      child: Padding(
        padding: EdgeInsets.all(size * 0.2),
        child: CustomPaint(painter: _OctopusPainter()),
      ),
    );
  }
}

class _OctopusPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s.width * 0.06
      ..strokeCap = StrokeCap.round
      ..shader = AppColors.logoGradient.createShader(Offset.zero & s);

    final cx = s.width / 2;

    // голова
    canvas.drawCircle(Offset(cx, s.height * 0.34), s.width * 0.16, paint);

    // глаза
    final eye = Paint()..color = AppColors.deepTeal;
    canvas.drawCircle(
        Offset(cx - s.width * 0.06, s.height * 0.34), s.width * 0.02, eye);
    canvas.drawCircle(
        Offset(cx + s.width * 0.06, s.height * 0.34), s.width * 0.02, eye);

    // щупальца — несколько дуг вниз
    for (int i = 0; i < 5; i++) {
      final dx = (i - 2) * s.width * 0.13;
      final path = Path()
        ..moveTo(cx + dx * 0.4, s.height * 0.48)
        ..quadraticBezierTo(
          cx + dx, s.height * 0.72,
          cx + dx * 1.1, s.height * 0.9,
        );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}