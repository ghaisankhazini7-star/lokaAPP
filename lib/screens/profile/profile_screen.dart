// ignore_for_file: deprecated_member_use
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../models/user_profile.dart';
import '../../widgets/profile_avatar.dart';
import '../../widgets/pill_button.dart';

/// User profile screen with illustrated avatar, UI-only menus, and logout.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    required this.profile,
    required this.savedCount,
    required this.onSavedTap,
    required this.onProfileChanged,
    required this.onLogOut,
    super.key,
  });

  final UserProfile profile;
  final int savedCount;
  final VoidCallback onSavedTap;
  final Future<bool> Function(UserProfile) onProfileChanged;
  final VoidCallback onLogOut;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _imagePicker = ImagePicker();

  Future<void> _editProfile() async {
    final updatedProfile = await showModalBottomSheet<UserProfile>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => _EditProfileSheet(profile: widget.profile),
    );
    if (updatedProfile == null || !mounted) return;

    final saved = await widget.onProfileChanged(updatedProfile);
    if (!saved && mounted) {
      _showPrototypeNotice(context, 'Profile could not be saved. Try again.');
    }
  }

  Future<void> _changeProfilePhoto() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
      );
      if (image == null || !mounted) return;

      final directory = await getApplicationSupportDirectory();
      final storedImage = await File(image.path).copy(
        '${directory.path}${Platform.pathSeparator}profile-avatar-${DateTime.now().microsecondsSinceEpoch}',
      );
      final saved = await widget.onProfileChanged(
        widget.profile.copyWith(avatarPath: storedImage.path),
      );
      if (!saved && mounted) {
        _showPrototypeNotice(context, 'Profile photo could not be saved.');
      }
    } on PlatformException catch (error) {
      if (!mounted) return;
      _showPrototypeNotice(
        context,
        'Could not select or save the photo: ${error.message ?? error.code}',
      );
    } on FileSystemException catch (error) {
      if (!mounted) return;
      _showPrototypeNotice(
        context,
        'Could not save the selected photo: ${error.message}',
      );
    }
  }

  void _showPrototypeNotice(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      key: const ValueKey('profile-background'),
      color: AppColors.background,
      child: SafeArea(
        bottom: false,
        child: ListView(
          key: const ValueKey('profile-scroll'),
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            AppTheme.screenPadding,
            20,
            AppTheme.screenPadding,
            AppTheme.navBarClearance(context),
          ),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Profile',
                      style: TextStyle(
                        color: AppColors.ink,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0D1A1A1A),
                            blurRadius: 16,
                            offset: Offset(0, 5),
                          ),
                        ],
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Row(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.primary,
                                    width: 1,
                                  ),
                                ),
                                child: ProfileAvatar(
                                  radius: 29,
                                  imagePath: widget.profile.avatarPath,
                                ),
                              ),
                              Positioned(
                                right: -3,
                                bottom: -3,
                                child: Semantics(
                                  button: true,
                                  label: 'Change profile photo',
                                  child: Tooltip(
                                    message: 'Change photo',
                                    child: Material(
                                      color: AppColors.primary,
                                      shape: const CircleBorder(),
                                      child: InkWell(
                                        onTap: _changeProfilePhoto,
                                        customBorder: const CircleBorder(),
                                        child: const SizedBox(
                                          width: 28,
                                          height: 28,
                                          child: Icon(
                                            Icons.camera_alt_outlined,
                                            color: AppColors.surface,
                                            size: 15,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.profile.fullName.isEmpty
                                      ? 'Complete your profile'
                                      : widget.profile.fullName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.ink,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.profile.email,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 12,
                                  ),
                                ),
                                if (widget.profile.bio.isNotEmpty) ...[
                                  const SizedBox(height: 3),
                                  Text(
                                    widget.profile.bio,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: AppColors.textMuted,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.deepTeal,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'Explorer Member',
                                    style: TextStyle(
                                      color: AppColors.surface,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          DecoratedBox(
                            decoration: const BoxDecoration(
                              color: AppColors.softBlueGrey,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              onPressed: _editProfile,
                              tooltip: 'Edit profile',
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: AppColors.deepTeal,
                                size: 19,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      clipBehavior: Clip.antiAlias,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0D1A1A1A),
                            blurRadius: 16,
                            offset: Offset(0, 5),
                          ),
                        ],
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: IntrinsicHeight(
                        child: Row(
                          children: [
                            _ProfileStat(
                              value: '${widget.savedCount}',
                              label: 'Saved',
                              onTap: widget.onSavedTap,
                            ),
                            const VerticalDivider(
                              width: 1,
                              thickness: 1,
                              indent: 6,
                              endIndent: 6,
                              color: AppColors.borderLight,
                            ),
                            _ProfileStat(
                              value: '4',
                              label: 'Trips',
                              onTap: () => _showPrototypeNotice(
                                context,
                                'Trip History is a UI preview in this prototype.',
                              ),
                            ),
                            const VerticalDivider(
                              width: 1,
                              thickness: 1,
                              indent: 6,
                              endIndent: 6,
                              color: AppColors.borderLight,
                            ),
                            _ProfileStat(
                              value: '12',
                              label: 'Reviews',
                              onTap: () => _showPrototypeNotice(
                                context,
                                'Your Reviews is a UI preview in this prototype.',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Material(
                      color: AppColors.surface,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          _ProfileMenuTile(
                            icon: Icons.favorite_border_rounded,
                            title: 'Saved Places',
                            onTap: widget.onSavedTap,
                          ),
                          const Divider(
                            height: 1,
                            indent: 68,
                            endIndent: 16,
                            color: AppColors.borderLight,
                          ),
                          _ProfileMenuTile(
                            icon: Icons.luggage_outlined,
                            title: 'Trip History',
                            onTap: () => _showPrototypeNotice(
                              context,
                              'Trip History is a UI preview in this prototype.',
                            ),
                          ),
                          const Divider(
                            height: 1,
                            indent: 68,
                            endIndent: 16,
                            color: AppColors.borderLight,
                          ),
                          _ProfileMenuTile(
                            icon: Icons.settings_outlined,
                            title: 'App Settings',
                            onTap: () => _showPrototypeNotice(
                              context,
                              'App Settings is a UI preview in this prototype.',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 54,
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: widget.onLogOut,
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text(
                          AppStrings.logOut,
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.destructiveBackground,
                          foregroundColor: AppColors.destructive,
                          shape: const StadiumBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({
    required this.value,
    required this.label,
    required this.onTap,
  });

  final String value;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Column(
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.ink,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      minVerticalPadding: 10,
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.softBlueGrey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.deepTeal, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.ink,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textMuted,
      ),
    );
  }
}

class _EditProfileSheet extends StatefulWidget {
  const _EditProfileSheet({required this.profile});

  final UserProfile profile;

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(
    text: widget.profile.fullName,
  );
  late final _emailController = TextEditingController(
    text: widget.profile.email,
  );
  late final _bioController = TextEditingController(text: widget.profile.bio);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.of(context).pop(
      widget.profile.copyWith(
        fullName: _nameController.text.trim(),
        email: _emailController.text.trim(),
        bio: _bioController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        AppTheme.screenPadding,
        18,
        AppTheme.screenPadding,
        24 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.dragHandle,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Edit profile',
              style: TextStyle(
                color: AppColors.ink,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: _profileSheetInput('Name', Icons.person_outline),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter your name'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: _profileSheetInput('Email', Icons.mail_outline),
              validator: (value) => value == null || !value.trim().contains('@')
                  ? 'Enter a valid email'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _bioController,
              minLines: 2,
              maxLines: 3,
              maxLength: 120,
              decoration: _profileSheetInput('Bio', Icons.notes_rounded),
            ),
            const SizedBox(height: 8),
            PillButton(
              label: 'Simpan Perubahan',
              onPressed: _save,
              background: AppColors.primary,
              foreground: AppColors.surface,
            ),
          ],
        ),
      ),
    );
  }
}

InputDecoration _profileSheetInput(String label, IconData icon) {
  return InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon, color: AppColors.textMuted),
    filled: true,
    fillColor: AppColors.inputBackground,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppTheme.inputRadius),
      borderSide: const BorderSide(color: AppColors.borderLight),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppTheme.inputRadius),
      borderSide: const BorderSide(color: AppColors.borderLight),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppTheme.inputRadius),
      borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
    ),
  );
}
