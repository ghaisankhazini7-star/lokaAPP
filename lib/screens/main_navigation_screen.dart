// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../data/destination_data.dart';
import '../data/profile_store.dart';
import '../models/destination.dart';
import '../models/user_profile.dart';
import '../widgets/app_bottom_navigation.dart';
import 'detail/detail_screen.dart';
import 'favorites/favorites_screen.dart';
import 'home/explore_screen.dart';
import 'home/home_screen.dart';
import 'auth/login_screen.dart';
import 'profile/profile_screen.dart';

/// Root tab shell managing Home, Explore, Favorites, and Profile screens.
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({required this.profile, super.key});

  final UserProfile profile;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  final ValueNotifier<int> _selectedTab = ValueNotifier<int>(0);
  final Set<String> _favorites = {};
  late UserProfile _profile = widget.profile;
  late List<Widget> _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = _buildTabs();
  }

  @override
  void dispose() {
    _selectedTab.dispose();
    super.dispose();
  }

  void _selectTab(int index) {
    _selectedTab.value = index;
  }

  void _refreshTabs() {
    _tabs = _buildTabs();
    setState(() {});
  }

  Future<bool> _updateProfile(UserProfile updatedProfile) async {
    final saved = await ProfileStore().save(updatedProfile);
    if (!mounted) return false;
    if (!saved) return false;

    _profile = updatedProfile;
    _refreshTabs();
    return true;
  }

  void _logOut() {
    Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void _toggleFavorite(Destination destination) {
    if (!_favorites.add(destination.name)) {
      _favorites.remove(destination.name);
    }
    _refreshTabs();
  }

  void _openDetail(Destination destination, String heroTag) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(
          destination: destination,
          heroTag: heroTag,
          isFavorite: _favorites.contains(destination.name),
          onFavoriteToggle: () => _toggleFavorite(destination),
        ),
      ),
    );
  }

  List<Widget> _buildTabs() {
    return [
      HomeScreen(
        profileName: _profile.fullName,
        profileImagePath: _profile.avatarPath,
        isFavorite: (item) => _favorites.contains(item.name),
        onFavoriteToggle: _toggleFavorite,
        onOpenDetail: _openDetail,
        onSearchTap: () => _selectTab(1),
        onProfileTap: () => _selectTab(3),
      ),
      ExploreScreen(
        isFavorite: (item) => _favorites.contains(item.name),
        onFavoriteToggle: _toggleFavorite,
        onOpenDetail: _openDetail,
      ),
      FavoritesScreen(
        favorites: destinationsData
            .where((item) => _favorites.contains(item.name))
            .toList(),
        onFavoriteToggle: _toggleFavorite,
        onOpenDetail: _openDetail,
        onExploreTap: () => _selectTab(1),
      ),
      ProfileScreen(
        profile: _profile,
        savedCount: _favorites.length,
        onSavedTap: () => _selectTab(2),
        onProfileChanged: _updateProfile,
        onLogOut: _logOut,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: ValueListenableBuilder<int>(
        valueListenable: _selectedTab,
        builder: (context, selectedTab, _) {
          final reduceMotion = MediaQuery.disableAnimationsOf(context);
          final stack = IndexedStack(index: selectedTab, children: _tabs);
          if (reduceMotion) return stack;
          return TweenAnimationBuilder<double>(
            key: ValueKey(selectedTab),
            tween: Tween(begin: 0.0, end: 1.0),
            duration: AppTheme.motionDuration(context),
            curve: AppTheme.easeCurve,
            builder: (context, t, child) => Opacity(
              opacity: 0.7 + (0.3 * t),
              child: Transform.translate(
                offset: Offset((1 - t) * 10, 0),
                child: child,
              ),
            ),
            child: stack,
          );
        },
      ),
      bottomNavigationBar: ValueListenableBuilder<int>(
        valueListenable: _selectedTab,
        builder: (context, selectedTab, _) => AppBottomNavigation(
          selectedIndex: selectedTab,
          onSelect: _selectTab,
        ),
      ),
    );
  }
}
