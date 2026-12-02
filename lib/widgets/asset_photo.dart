// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// Displays a bundled destination image with a layout-safe loading fallback.
class AssetPhoto extends StatelessWidget {
  static const int cacheWidth = 800;

  const AssetPhoto({
    required this.assetPath,
    this.fallbackIcon = Icons.landscape_outlined,
    this.fallbackLabel,
    super.key,
  });

  final String assetPath;
  final IconData fallbackIcon;
  final String? fallbackLabel;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      fit: BoxFit.cover,
      cacheWidth: cacheWidth,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded || frame != null) return child;
        return const ColoredBox(
          color: AppColors.imagePlaceholder,
          child: Center(
            child: Icon(
              Icons.image_outlined,
              size: 24,
              color: AppColors.textMuted,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => ColoredBox(
        color: AppColors.imagePlaceholder,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(fallbackIcon, size: 42, color: AppColors.textMuted),
                if (fallbackLabel != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    fallbackLabel!,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
