// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/destination.dart';
import 'circle_action_button.dart';
import 'network_photo.dart';

/// Horizontal tour card shown under "Upcoming tours" on the Detail screen.
class TourPackageCard extends StatelessWidget {
  const TourPackageCard({
    required this.tour,
    required this.isSaved,
    required this.onSaveTap,
    required this.onActionTap,
    super.key,
  });

  final TourPackage tour;
  final bool isSaved;
  final VoidCallback onSaveTap;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        width: 224,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppTheme.compactCardRadius),
          border: Border.all(color: AppColors.borderLight),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppTheme.compactCardRadius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onActionTap,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 112,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: NetworkPhoto(
                            url: tour.imageUrl,
                            fallbackLabel: tour.title,
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: CircleActionButton(
                            icon: isSaved
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            onPressed: onSaveTap,
                            foreground: isSaved
                                ? AppColors.favoriteActive
                                : AppColors.textPrimary,
                            background: AppColors.surface,
                            size: 32,
                            iconSize: 17,
                            semanticLabel: 'Save ${tour.title}',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    tour.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${tour.duration}  •  ${tour.price}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 16,
                        color: AppColors.ratingAmber,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        tour.rating,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          tour.reviews,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                      CircleActionButton(
                        icon: Icons.arrow_forward_rounded,
                        onPressed: onActionTap,
                        background: AppColors.pureBlack,
                        foreground: AppColors.surface,
                        size: 36,
                        iconSize: 18,
                        semanticLabel: 'View ${tour.title}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
