// ignore_for_file: deprecated_member_use
import 'dart:io';

import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({required this.radius, this.imagePath, super.key});

  final double radius;
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    final file = imagePath == null ? null : File(imagePath!);

    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.avatarBackground,
      child: ClipOval(
        child: SizedBox.square(
          dimension: radius * 2,
          child: file == null
              ? _AvatarFallback(size: radius)
              : Image.file(
                  file,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _AvatarFallback(size: radius),
                ),
        ),
      ),
    );
  }
}

class _AvatarFallback extends StatelessWidget {
  const _AvatarFallback({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.avatarBackground,
      child: Center(
        child: Icon(
          Icons.person_rounded,
          size: size * 1.05,
          color: AppColors.avatarInk,
        ),
      ),
    );
  }
}
