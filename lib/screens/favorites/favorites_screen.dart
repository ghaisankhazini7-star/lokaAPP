// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../models/destination.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/pill_button.dart';
import '../../widgets/press_scale.dart';

/// Displays destinations bookmarked by the user during the session.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    required this.favorites,
    required this.onFavoriteToggle,
    required this.onOpenDetail,
    required this.onExploreTap,
    super.key,
  });

  final List<Destination> favorites;
  final ValueChanged<Destination> onFavoriteToggle;
  final void Function(Destination, String) onOpenDetail;
  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    final bottomClearance = AppTheme.navBarClearance(context);

    return SafeArea(
      bottom: false,
      child: AnimatedSwitcher(
        duration: AppTheme.motionDuration(context),
        switchInCurve: AppTheme.easeCurve,
        switchOutCurve: AppTheme.easeCurve,
        child: favorites.isEmpty
            ? Center(
                key: const ValueKey('favorites-empty'),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(30, 24, 30, bottomClearance),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            color: AppColors.inputBackground,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.borderLight),
                          ),
                          child: const Icon(
                            Icons.favorite_border_rounded,
                            size: 36,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'No saved places yet',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Save destinations you love and find them here.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 14,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 24),
                        PillButton(
                          label: 'Explore places',
                          onPressed: onExploreTap,
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : ListView.builder(
                key: const ValueKey('favorites-list'),
                physics: const BouncingScrollPhysics(),
                scrollCacheExtent: const ScrollCacheExtent.pixels(500),
                itemCount: favorites.length * 2 + 1,
                padding: EdgeInsets.fromLTRB(
                  AppTheme.screenPadding,
                  20,
                  AppTheme.screenPadding,
                  bottomClearance,
                ),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        const Expanded(
                          child: Text(
                            'Saved Places',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                        Text(
                          '${favorites.length} saved',
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    );
                  }
                  if (index == 1) return const SizedBox(height: 18);

                  final favoriteIndex = index - 2;
                  if (favoriteIndex.isOdd) return const SizedBox(height: 16);

                  final destination = favorites[favoriteIndex ~/ 2];
                  final heroTag = 'destination-${destination.name}-favorite';
                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: RepaintBoundary(
                        child: PressScale(
                          child: DestinationCard(
                            destination: destination,
                            heroTag: heroTag,
                            height: 300,
                            isFavorite: true,
                            onFavoriteToggle: () =>
                                onFavoriteToggle(destination),
                            onTap: () => onOpenDetail(destination, heroTag),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
