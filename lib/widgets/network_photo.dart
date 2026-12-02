// ignore_for_file: deprecated_member_use
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// Caches remote tour photos with a fixed memory decode size and fallback.
class NetworkPhoto extends StatelessWidget {
  const NetworkPhoto({
    required this.url,
    this.fallbackIcon = Icons.landscape_outlined,
    this.fallbackLabel,
    super.key,
  });

  final String url;
  final IconData fallbackIcon;
  final String? fallbackLabel;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      memCacheWidth: 800,
      fadeInDuration: const Duration(milliseconds: 200),
      placeholder: (context, url) =>
          const ColoredBox(color: AppColors.imagePlaceholder),
      errorWidget: (context, url, error) => ColoredBox(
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
