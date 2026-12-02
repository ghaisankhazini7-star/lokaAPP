// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../models/destination.dart';
import 'circle_action_button.dart';
import 'asset_photo.dart';

/// Compact 2-column grid card used on the Explore search screen.
class ExploreDestinationCard extends StatelessWidget {
  const ExploreDestinationCard({
    required this.destination,
    required this.heroTag,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onTap,
    super.key,
  });

  final Destination destination;
  final String heroTag;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Hero(
            tag: heroTag,
            child: AssetPhoto(
              assetPath: destination.imageAsset,
              fallbackLabel: destination.name,
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.35, 1.0],
                colors: [Color(0x05000000), Color(0xCC000000)],
              ),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: const SizedBox.expand(),
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: CircleActionButton(
              icon: isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              onPressed: onFavoriteToggle,
              foreground: isFavorite
                  ? AppColors.favoriteActive
                  : AppColors.surface,
              background: Colors.black.withValues(alpha: 0.34),
              borderColor: Colors.white.withValues(alpha: 0.4),
              size: 36,
              iconSize: 18,
              semanticLabel: 'Toggle favorite for ${destination.name}',
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: GestureDetector(
              onTap: onTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    destination.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.surface,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    destination.location,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.80),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: AppColors.ratingAmber,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        destination.rating,
                        style: const TextStyle(
                          color: AppColors.surface,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
