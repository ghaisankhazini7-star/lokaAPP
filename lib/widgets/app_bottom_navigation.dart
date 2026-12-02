// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';

/// Floating black pill bottom navigation bar matching the design reference.
class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    required this.selectedIndex,
    required this.onSelect,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(
          AppTheme.navBarHorizontalMargin,
          0,
          AppTheme.navBarHorizontalMargin,
          12,
        ),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Container(
              key: const ValueKey('floating-bottom-navigation'),
              height: AppTheme.navBarHeight,
              padding: const EdgeInsets.all(AppTheme.navBarPadding),
              decoration: BoxDecoration(
                color: AppColors.pureBlack,
                borderRadius: BorderRadius.circular(50),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x22000000),
                    blurRadius: 18,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _NavItem(
                    icon: Icons.home_outlined,
                    selectedIcon: Icons.home_rounded,
                    label: 'Home',
                    selected: selectedIndex == 0,
                    onTap: () => onSelect(0),
                  ),
                  _NavItem(
                    icon: Icons.explore_outlined,
                    selectedIcon: Icons.explore_rounded,
                    label: 'Explore',
                    selected: selectedIndex == 1,
                    onTap: () => onSelect(1),
                  ),
                  _NavItem(
                    icon: Icons.favorite_border_rounded,
                    selectedIcon: Icons.favorite_rounded,
                    label: 'Favorites',
                    selected: selectedIndex == 2,
                    onTap: () => onSelect(2),
                  ),
                  _NavItem(
                    icon: Icons.person_outline_rounded,
                    selectedIcon: Icons.person_rounded,
                    label: 'Profile',
                    selected: selectedIndex == 3,
                    onTap: () => onSelect(3),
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

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final duration = AppTheme.motionDuration(
      context,
      const Duration(milliseconds: 250),
    );

    return Semantics(
      button: true,
      label: label,
      selected: selected,
      child: AnimatedContainer(
        key: selected ? const ValueKey('active-nav-indicator') : null,
        duration: duration,
        curve: Curves.easeOutCubic,
        width: AppTheme.navBarActiveSize,
        height: AppTheme.navBarActiveSize,
        decoration: BoxDecoration(
          color: selected ? AppColors.surface : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Material(
          color: Colors.transparent,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            splashColor: selected
                ? AppColors.primary.withValues(alpha: 0.08)
                : AppColors.surface.withValues(alpha: 0.14),
            highlightColor: Colors.transparent,
            child: Center(
              child: AnimatedSwitcher(
                duration: duration,
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeOutCubic,
                child: Icon(
                  selected ? selectedIcon : icon,
                  key: ValueKey(selected),
                  color: selected ? Colors.black : AppColors.navInactive,
                  size: 23,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
