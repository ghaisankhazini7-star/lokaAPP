// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class PressScale extends StatefulWidget {
  const PressScale({required this.child, super.key});

  final Widget child;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _pressed = false;

  void _setPressed(bool pressed) {
    if (_pressed == pressed) return;
    setState(() => _pressed = pressed);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: (_pressed && !reduceMotion) ? 0.975 : 1,
        duration: AppTheme.motionDuration(
          context,
          const Duration(milliseconds: 110),
        ),
        curve: AppTheme.easeCurve,
        child: widget.child,
      ),
    );
  }
}
