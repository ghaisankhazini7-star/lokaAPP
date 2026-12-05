// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/destination_data.dart';
import '../../models/destination.dart';
import '../../widgets/asset_photo.dart';
import '../../widgets/category_pill.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/profile_avatar.dart';
import '../../widgets/press_scale.dart';

/// Home discovery screen matching the reference hero carousel layout.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.profileName,
    required this.profileImagePath,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onOpenDetail,
    required this.onSearchTap,
    required this.onProfileTap,
    super.key,
  });

  final String profileName;
  final String? profileImagePath;
  final bool Function(Destination) isFavorite;
  final ValueChanged<Destination> onFavoriteToggle;
  final void Function(Destination, String) onOpenDetail;
  final VoidCallback onSearchTap;
  final VoidCallback onProfileTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.80);
  final PageController _allDestinationsController = PageController(
    viewportFraction: 0.82,
  );
  final ValueNotifier<int> _currentPage = ValueNotifier<int>(0);
  final ValueNotifier<int> _allDestinationsPage = ValueNotifier<int>(0);
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      for (final destination in destinationsData.take(2)) {
        precacheImage(
          ResizeImage(
            AssetImage(destination.imageAsset),
            width: AssetPhoto.cacheWidth,
          ),
          context,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _allDestinationsController.dispose();
    _currentPage.dispose();
    _allDestinationsPage.dispose();
    super.dispose();
  }

  void _selectCategory(String category) {
    final duration = AppTheme.motionDuration(
      context,
      const Duration(milliseconds: 260),
    );
    setState(() {
      _selectedCategory = category;
    });
    _currentPage.value = 0;
    _allDestinationsPage.value = 0;
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        0,
        duration: duration,
        curve: AppTheme.easeCurve,
      );
    }
    if (_allDestinationsController.hasClients) {
      _allDestinationsController.animateToPage(
        0,
        duration: duration,
        curve: AppTheme.easeCurve,
      );
    }
  }

  void _showCategoryFilterSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (sheetContext) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 6, 22, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter by category',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final category in destinationCategories)
                    CategoryPill(
                      label: category,
                      selected: category == _selectedCategory,
                      unselectedColor: AppColors.surfaceSubtle,
                      onTap: () {
                        _selectCategory(category);
                        Navigator.of(sheetContext).pop();
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _selectedCategory == 'All'
        ? destinationsData
        : destinationsData
              .where((item) => item.category == _selectedCategory)
              .toList();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final scaleDuration = AppTheme.motionDuration(
      context,
      const Duration(milliseconds: 220),
    );

    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          0,
          18,
          0,
          AppTheme.navBarClearance(context),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.screenPadding,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.profileName.trim().isEmpty
                            ? 'Hello'
                            : 'Hello, ${widget.profileName.trim().split(' ').first}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      const Text(
                        AppStrings.greetingSubtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Semantics(
                  button: true,
                  label: 'Open profile',
                  child: Material(
                    color: Colors.transparent,
                    shape: const CircleBorder(),
                    child: InkWell(
                      onTap: widget.onProfileTap,
                      customBorder: const CircleBorder(),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.surface,
                          border: Border.all(color: AppColors.borderLight),
                        ),
                        child: ProfileAvatar(
                          radius: 21,
                          imagePath: widget.profileImagePath,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.screenPadding,
            ),
            child: Container(
              height: 54,
              padding: const EdgeInsets.only(left: 16, right: 6),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppTheme.pillRadius),
                border: Border.all(color: AppColors.borderLight),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0A000000),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: widget.onSearchTap,
                      borderRadius: BorderRadius.circular(AppTheme.pillRadius),
                      child: const SizedBox(
                        height: 54,
                        child: Row(
                          children: [
                            Icon(
                              Icons.search_rounded,
                              size: 22,
                              color: AppColors.textPrimary,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                AppStrings.searchHint,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Tooltip(
                    message: 'Filter categories',
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Material(
                          color: AppColors.pureBlack,
                          shape: const CircleBorder(),
                          child: InkWell(
                            onTap: _showCategoryFilterSheet,
                            customBorder: const CircleBorder(),
                            child: const SizedBox(
                              width: 42,
                              height: 42,
                              child: Icon(
                                Icons.tune_rounded,
                                color: AppColors.surface,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                        if (_selectedCategory != 'All')
                          Positioned(
                            right: 1,
                            top: 1,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: AppColors.indonesiaRed,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.surface,
                                  width: 1.5,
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
          ),
          const SizedBox(height: 22),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppTheme.screenPadding),
            child: Text(
              AppStrings.exploreHorizons,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.screenPadding,
              ),
              scrollDirection: Axis.horizontal,
              scrollCacheExtent: const ScrollCacheExtent.pixels(500),
              physics: const BouncingScrollPhysics(),
              itemCount: destinationCategories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 9),
              itemBuilder: (context, index) {
                final category = destinationCategories[index];
                return CategoryPill(
                  label: category,
                  selected: category == _selectedCategory,
                  onTap: () => _selectCategory(category),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppTheme.screenPadding,
                vertical: 32,
              ),
              child: Center(
                child: Text('No destinations in this category yet.'),
              ),
            )
          else ...[
            SizedBox(
              height: 372,
              child: PageView.builder(
                controller: _pageController,
                allowImplicitScrolling: true,
                physics: const BouncingScrollPhysics(
                  parent: PageScrollPhysics(),
                ),
                itemCount: items.length,
                onPageChanged: (index) => _currentPage.value = index,
                itemBuilder: (context, index) {
                  final destination = items[index];
                  final heroTag = 'destination-${destination.name}-featured';
                  return ValueListenableBuilder<int>(
                    valueListenable: _currentPage,
                    builder: (context, currentPage, child) => AnimatedScale(
                      scale: (index == currentPage || reduceMotion)
                          ? 1.0
                          : 0.91,
                      duration: scaleDuration,
                      curve: Curves.easeOut,
                      child: child,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: RepaintBoundary(
                        child: PressScale(
                          child: DestinationCard(
                            destination: destination,
                            heroTag: heroTag,
                            height: 372,
                            isFavorite: widget.isFavorite(destination),
                            onFavoriteToggle: () =>
                                widget.onFavoriteToggle(destination),
                            onTap: () =>
                                widget.onOpenDetail(destination, heroTag),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (items.length > 1) ...[
              const SizedBox(height: 12),
              ValueListenableBuilder<int>(
                valueListenable: _currentPage,
                builder: (context, currentPage, _) => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < items.length; i++)
                      AnimatedContainer(
                        duration: AppTheme.motionDuration(context),
                        curve: AppTheme.easeCurve,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: i == currentPage ? 18 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: i == currentPage
                              ? AppColors.primary
                              : AppColors.borderLight,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.screenPadding,
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      AppStrings.allDestinations,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: widget.onSearchTap,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      minimumSize: const Size(0, 36),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 246,
              child: PageView.builder(
                key: const ValueKey('all-destinations-carousel'),
                controller: _allDestinationsController,
                allowImplicitScrolling: true,
                physics: const BouncingScrollPhysics(
                  parent: PageScrollPhysics(),
                ),
                itemCount: items.length,
                onPageChanged: (index) => _allDestinationsPage.value = index,
                itemBuilder: (context, index) {
                  final destination = items[index];
                  final heroTag = 'destination-${destination.name}-all';
                  return ValueListenableBuilder<int>(
                    valueListenable: _allDestinationsPage,
                    builder: (context, currentPage, child) => AnimatedScale(
                      scale: (index == currentPage || reduceMotion)
                          ? 1.0
                          : 0.95,
                      duration: scaleDuration,
                      curve: Curves.easeOut,
                      child: child,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: RepaintBoundary(
                        child: PressScale(
                          child: DestinationCard(
                            destination: destination,
                            heroTag: heroTag,
                            height: 240,
                            isFavorite: widget.isFavorite(destination),
                            onFavoriteToggle: () =>
                                widget.onFavoriteToggle(destination),
                            onTap: () =>
                                widget.onOpenDetail(destination, heroTag),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
