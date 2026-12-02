import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';

class ProfileStore {
  static const _emailKey = 'profile.email';
  static const _nameKey = 'profile.fullName';
  static const _phoneKey = 'profile.phone';
  static const _birthDateKey = 'profile.birthDate';
  static const _genderKey = 'profile.gender';
  static const _addressKey = 'profile.address';
  static const _bioKey = 'profile.bio';
  static const _avatarPathKey = 'profile.avatarPath';

  Future<UserProfile?> load() async {
    final preferences = await SharedPreferences.getInstance();
    final email = preferences.getString(_emailKey);
    if (email == null || email.isEmpty) return null;

    return UserProfile(
      email: email,
      fullName: preferences.getString(_nameKey) ?? '',
      phone: preferences.getString(_phoneKey) ?? '',
      birthDate: preferences.getString(_birthDateKey) ?? '',
      gender: preferences.getString(_genderKey) ?? '',
      address: preferences.getString(_addressKey) ?? '',
      bio: preferences.getString(_bioKey) ?? '',
      avatarPath: preferences.getString(_avatarPathKey),
    );
  }

  Future<bool> save(UserProfile profile) async {
    final preferences = await SharedPreferences.getInstance();
    final results = await Future.wait([
      preferences.setString(_emailKey, profile.email),
      preferences.setString(_nameKey, profile.fullName),
      preferences.setString(_phoneKey, profile.phone),
      preferences.setString(_birthDateKey, profile.birthDate),
      preferences.setString(_genderKey, profile.gender),
      preferences.setString(_addressKey, profile.address),
      preferences.setString(_bioKey, profile.bio),
      if (profile.avatarPath != null)
        preferences.setString(_avatarPathKey, profile.avatarPath!)
      else
        preferences.remove(_avatarPathKey),
    ]);
    return results.every((saved) => saved);
  }
}
