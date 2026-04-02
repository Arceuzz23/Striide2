class OnboardingData {
  // Screen 1 - Private data
  String occupation;
  String gender;
  DateTime? birthday;

  // Screen 2 - Public data
  String firstName;
  String lastName;
  String username;
  String bio;
  List<String> cities;
  List<String> emojis;

  // Additional schema fields (optional/future use)
  String? phone;
  String? email;

  OnboardingData({
    this.occupation = '',
    this.gender = '',
    this.birthday,
    this.firstName = '',
    this.lastName = '',
    this.username = '',
    this.bio = '',
    this.cities = const ['', '', ''],
    this.emojis = const ['🏠', '📊', '💼'],
    this.phone,
    this.email,
  });

  bool get isStep1Valid =>
      occupation.isNotEmpty && gender.isNotEmpty && birthday != null;

  bool get isStep2Valid =>
      firstName.isNotEmpty && lastName.isNotEmpty && username.isNotEmpty;

  String get formattedBio {
    List<String> bioParts = [];

    // Add cities with emojis (guard against mismatched list lengths)
    for (int i = 0; i < cities.length; i++) {
      if (cities[i].isNotEmpty) {
        final emoji = i < emojis.length ? emojis[i] : '📍';
        bioParts.add('$emoji ${cities[i]}');
      }
    }

    // Add bio text if present
    if (bio.isNotEmpty) {
      bioParts.add(bio);
    }

    return bioParts.join(' • ');
  }

  Map<String, dynamic> toProfileData() {
    final now = DateTime.now().toUtc();

    // Filter out empty cities and corresponding emojis
    final filteredCities = <String>[];
    final filteredEmojis = <String>[];

    for (int i = 0; i < cities.length; i++) {
      if (cities[i].isNotEmpty) {
        filteredCities.add(cities[i]);
        if (i < emojis.length) {
          filteredEmojis.add(emojis[i]);
        }
      }
    }

    return {
      'first_name': firstName.trim(),
      'last_name': lastName.trim(),
      'username': username.toLowerCase().trim(),
      'bio': formattedBio,
      'occupation': occupation.trim(),
      'gender': gender.trim(),
      'birthday': birthday != null
          ? '${birthday!.year.toString().padLeft(4, '0')}-${birthday!.month.toString().padLeft(2, '0')}-${birthday!.day.toString().padLeft(2, '0')}'
          : null,
      'cities': filteredCities,
      'emojis': filteredEmojis,
      'phone': phone?.trim(),
      'email': email?.trim(),
      'created_at': now.toIso8601String(),
      'updated_at': now.toIso8601String(),
      'friends': 0, // Initialize with 0 friends
      'reports': 0, // Initialize with 0 reports
    };
  }

  OnboardingData copyWith({
    String? occupation,
    String? gender,
    DateTime? birthday,
    String? firstName,
    String? lastName,
    String? username,
    String? bio,
    List<String>? cities,
    List<String>? emojis,
    String? phone,
    String? email,
  }) {
    return OnboardingData(
      occupation: occupation ?? this.occupation,
      gender: gender ?? this.gender,
      birthday: birthday ?? this.birthday,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      username: username ?? this.username,
      bio: bio ?? this.bio,
      cities: cities ?? this.cities,
      emojis: emojis ?? this.emojis,
      phone: phone ?? this.phone,
      email: email ?? this.email,
    );
  }
}
