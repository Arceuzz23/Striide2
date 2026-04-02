class ProfileModel {
  final String id;
  final String? firstName;
  final String? lastName;
  final String? username;
  final String? occupation;
  final String? gender;
  final DateTime? birthday;
  final String? bio;
  final String? phone;
  final String? email;
  final List<String>? cities;
  final List<String>? emojis;
  final int? friends;
  final int? reports;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ProfileModel({
    required this.id,
    this.firstName,
    this.lastName,
    this.username,
    this.occupation,
    this.gender,
    this.birthday,
    this.bio,
    this.phone,
    this.email,
    this.cities,
    this.emojis,
    this.friends,
    this.reports,
    this.createdAt,
    this.updatedAt,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: (json['user_id'] as String?) ?? (json['id'] as String?) ?? '',
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      username: json['username'] as String?,
      occupation: json['occupation'] as String?,
      gender: json['gender'] as String?,
      birthday: _parseDate(json['birthday']),
      bio: json['bio'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      cities: json['cities'] != null ? List<String>.from(json['cities'] as List) : null,
      emojis: json['emojis'] != null ? List<String>.from(json['emojis'] as List) : null,
      friends: (json['friends'] as num?)?.toInt(),
      reports: (json['reports'] as num?)?.toInt(),
      createdAt: _parseDate(json['created_at']),
      updatedAt: _parseDate(json['updated_at']),
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    try {
      return DateTime.parse(value.toString());
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': id,
      'first_name': firstName,
      'last_name': lastName,
      'username': username,
      'occupation': occupation,
      'gender': gender,
      'birthday': birthday?.toIso8601String(),
      'bio': bio,
      'phone': phone,
      'email': email,
      'cities': cities,
      'emojis': emojis,
      'friends': friends,
      'reports': reports,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  String get fullName => '${firstName ?? ''} ${lastName ?? ''}'.trim();

  String get initials {
    final first = firstName?.isNotEmpty == true ? firstName![0] : '';
    final last = lastName?.isNotEmpty == true ? lastName![0] : '';
    return '$first$last';
  }

  String get formattedBirthday {
    if (birthday == null) return '';
    return '${birthday!.day.toString().padLeft(2, '0')}/${birthday!.month.toString().padLeft(2, '0')}/${birthday!.year.toString().substring(2)}';
  }

  String get memberSince {
    if (createdAt == null) return '';
    final monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${monthNames[createdAt!.month - 1]} ${createdAt!.year}';
  }

  List<Map<String, String>> get locationInfo {
    final List<Map<String, String>> locations = [];
    if (cities != null && emojis != null) {
      for (int i = 0; i < cities!.length && i < emojis!.length; i++) {
        if (cities![i].isNotEmpty) {
          locations.add({'city': cities![i], 'emoji': emojis![i]});
        }
      }
    }
    return locations;
  }
}
