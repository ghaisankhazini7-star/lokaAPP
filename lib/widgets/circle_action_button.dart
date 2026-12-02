// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// Circular icon button used for back, favorite, and filter actions.
class CircleActionButton extends StatelessWidget {
  const CircleActionButton({
    required this.icon,
    required this.onPressed,
    this.foreground = AppColors.textPrimary,
    this.background = AppColors.surface,
    this.borderColor,
    this.size = 42,
    this.iconSize = 20,
    this.semanticLabel,
    super.key,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final Color foreground;
  final Color background;
  final Color? borderColor;
  final double size;
  final double iconSize;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: background,
        shape: CircleBorder(
          side: borderColor != null
              ? BorderSide(color: borderColor!, width: 1)
              : BorderSide.none,
        ),
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(icon, color: foreground, size: iconSize),
          ),
        ),
      ),
    );
  }
}
