// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/destination.dart';
import 'circle_action_button.dart';
import 'asset_photo.dart';

/// Reusable hero destination card matching the reference carousel card design.
class DestinationCard extends StatelessWidget {
  const DestinationCard({
    required this.destination,
    required this.heroTag,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onTap,
    this.height = 350,
    super.key,
  });

  final Destination destination;
  final String heroTag;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    final compact = height < 300;
    final horizontalInset = compact ? 14.0 : 18.0;
    final bottomInset = compact ? 14.0 : 18.0;

    return SizedBox(
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          compact ? 24 : AppTheme.cardRadius,
        ),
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
                  stops: [0.30, 1.0],
                  colors: [Color(0x08000000), Color(0xD9000000)],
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
              top: compact ? 12 : 16,
              right: compact ? 12 : 16,
              child: CircleActionButton(
                icon: isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                onPressed: onFavoriteToggle,
                foreground: isFavorite
                    ? AppColors.favoriteActive
                    : AppColors.surface,
                background: Colors.black.withValues(alpha: 0.34),
                borderColor: Colors.white.withValues(alpha: 0.45),
                size: compact ? 38 : 40,
                iconSize: compact ? 19 : 20,
                semanticLabel: 'Toggle favorite for ${destination.name}',
              ),
            ),
            Positioned(
              left: horizontalInset,
              right: horizontalInset,
              bottom: bottomInset,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    destination.location,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: compact ? 12 : 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    destination.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.surface,
                      fontSize: compact ? 20 : 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: compact ? 8 : 10),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.34),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: AppColors.ratingAmber,
                              size: 15,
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
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          destination.reviews,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.surface,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: compact ? 10 : 14),
                  Material(
                    color: Colors.black.withValues(alpha: 0.40),
                    borderRadius: BorderRadius.circular(AppTheme.pillRadius),
                    child: InkWell(
                      onTap: onTap,
                      borderRadius: BorderRadius.circular(AppTheme.pillRadius),
                      child: Container(
                        height: compact ? 44 : 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            AppTheme.pillRadius,
                          ),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: compact ? 40 : 46),
                            const Expanded(
                              child: Center(
                                child: Text(
                                  AppStrings.seeMore,
                                  style: TextStyle(
                                    color: AppColors.surface,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: compact ? 36 : 42,
                              height: compact ? 36 : 42,
                              margin: const EdgeInsets.only(right: 4),
                              decoration: const BoxDecoration(
                                color: AppColors.surface,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.chevron_right_rounded,
                                color: AppColors.textPrimary,
                                size: compact ? 20 : 22,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
