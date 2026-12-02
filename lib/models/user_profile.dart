class UserProfile {
  const UserProfile({
    required this.email,
    this.fullName = '',
    this.phone = '',
    this.birthDate = '',
    this.gender = '',
    this.address = '',
    this.bio = '',
    this.avatarPath,
  });

  final String email;
  final String fullName;
  final String phone;
  final String birthDate;
  final String gender;
  final String address;
  final String bio;
  final String? avatarPath;

  UserProfile copyWith({
    String? email,
    String? fullName,
    String? phone,
    String? birthDate,
    String? gender,
    String? address,
    String? bio,
    String? avatarPath,
  }) {
    return UserProfile(
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      bio: bio ?? this.bio,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }
}
