// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';

/// Shared selectable stadium chip used for destination category filters.
class CategoryPill extends StatefulWidget {
  const CategoryPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.unselectedColor = AppColors.surface,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color unselectedColor;

  @override
  State<CategoryPill> createState() => _CategoryPillState();
}

class _CategoryPillState extends State<CategoryPill> {
  bool _pressed = false;

  void _setPressed(bool pressed) {
    if (_pressed == pressed) return;
    setState(() => _pressed = pressed);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final animDuration = AppTheme.motionDuration(
      context,
      const Duration(milliseconds: 180),
    );

    return Semantics(
      button: true,
      selected: widget.selected,
      label: '${widget.label} category',
      child: Listener(
        onPointerDown: (_) => _setPressed(true),
        onPointerUp: (_) => _setPressed(false),
        onPointerCancel: (_) => _setPressed(false),
        child: AnimatedScale(
          scale: (_pressed && !reduceMotion) ? 0.94 : 1,
          duration: AppTheme.motionDuration(
            context,
            const Duration(milliseconds: 110),
          ),
          curve: AppTheme.easeCurve,
          child: AnimatedContainer(
            duration: animDuration,
            curve: AppTheme.easeCurve,
            decoration: ShapeDecoration(
              color: widget.selected
                  ? AppColors.primary
                  : widget.unselectedColor,
              shape: StadiumBorder(
                side: BorderSide(
                  color: widget.selected
                      ? AppColors.primary
                      : AppColors.borderLight,
                ),
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: widget.onTap,
                customBorder: const StadiumBorder(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 9,
                  ),
                  child: AnimatedDefaultTextStyle(
                    duration: animDuration,
                    curve: AppTheme.easeCurve,
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      color: widget.selected
                          ? AppColors.surface
                          : AppColors.textPrimary,
                      fontSize: 13,
                      fontWeight: widget.selected
                          ? FontWeight.w600
                          : FontWeight.w500,
                    ),
                    child: Text(widget.label),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
