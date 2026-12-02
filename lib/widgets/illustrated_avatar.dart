// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// Minimalist illustrated avatar (never uses a photo of another real person).
class IllustratedAvatar extends StatelessWidget {
  const IllustratedAvatar({required this.size, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.avatarBackground,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.surface, width: 2.5),
      ),
      child: CustomPaint(painter: _AvatarPainter()),
    );
  }
}

class _AvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = AppColors.avatarInk
      ..style = PaintingStyle.fill;

    // Head circle
    canvas.drawCircle(
      Offset(center.dx, size.height * 0.39),
      size.width * 0.17,
      paint,
    );

    // Shoulders arc clipped inside avatar circle
    final clipPath = Path()..addOval(Offset.zero & size);
    canvas.save();
    canvas.clipPath(clipPath);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx, size.height * 0.88),
        width: size.width * 0.62,
        height: size.height * 0.44,
      ),
      paint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
