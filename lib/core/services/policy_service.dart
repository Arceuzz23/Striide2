import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/core.dart';

/// Service for managing terms and conditions and privacy policy data
/// Fetches policy data from Supabase database
class PolicyService {
  static const PolicyService _instance = PolicyService._internal();
  factory PolicyService() => _instance;
  const PolicyService._internal();

  static final SupabaseClient _supabase = Supabase.instance.client;

  /// Fetches the Terms of Service content from Supabase
  Future<PolicyData> getTermsOfService() async {
    try {
      AppLogger.info('Fetching Terms of Service from Supabase...');

      final response =
          await _supabase
              .from('terms_and_conditions')
              .select('*')
              .order('created_at', ascending: false)
              .limit(1)
              .single();

      AppLogger.info('Successfully fetched Terms of Service');
      return PolicyData.fromJson(response);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to fetch Terms of Service from Supabase: $e',
        e,
        stackTrace,
      );
      // Return fallback content if database fetch fails
      return PolicyData(
        id: 'fallback_terms',
        title: 'Terms of Service',
        content: _getFallbackTermsContent(),
        lastUpdated: DateTime.now(),
        version: '1.0',
      );
    }
  }

  /// Fetches the Privacy Policy content from Supabase
  Future<PolicyData> getPrivacyPolicy() async {
    try {
      AppLogger.info('Fetching Privacy Policy from Supabase...');

      final response =
          await _supabase
              .from('privacy_policy')
              .select('*')
              .order('created_at', ascending: false)
              .limit(1)
              .single();

      AppLogger.info('Successfully fetched Privacy Policy');
      return PolicyData.fromJson(response);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to fetch Privacy Policy from Supabase: $e',
        e,
        stackTrace,
      );
      // Return fallback content if database fetch fails
      return PolicyData(
        id: 'fallback_privacy',
        title: 'Privacy Policy',
        content: _getFallbackPrivacyContent(),
        lastUpdated: DateTime.now(),
        version: '1.0',
      );
    }
  }

  /// Fallback Terms of Service content when database is unavailable
  String _getFallbackTermsContent() {
    return """
Welcome to Striide! These Terms of Service govern your use of our platform.

1. ACCEPTANCE OF TERMS
By accessing and using Striide, you accept and agree to be bound by the terms and provision of this agreement.

2. DESCRIPTION OF SERVICE
Striide is a social platform that connects people through shared experiences and location-based interactions.

3. USER RESPONSIBILITIES
- You are responsible for maintaining the confidentiality of your account
- You agree to provide accurate and current information
- You will not use the service for any unlawful purposes

4. PRIVACY AND DATA PROTECTION
Your privacy is important to us. Please review our Privacy Policy to understand how we collect and use your information.

5. CONTENT GUIDELINES
- Users must not post offensive, harmful, or inappropriate content
- Respect other users and maintain a positive community environment
- Report any violations of community guidelines

6. LIMITATION OF LIABILITY
Striide shall not be liable for any direct, indirect, incidental, special, or consequential damages.

7. MODIFICATIONS
We reserve the right to modify these terms at any time. Continued use of the service constitutes acceptance of modified terms.

8. TERMINATION
We may terminate or suspend your account at any time for violations of these terms.

For questions about these terms, please contact us at ${AppConstants.supportEmail}.

Last updated: ${DateTime.now().year}
""";
  }

  /// Fallback Privacy Policy content when database is unavailable
  String _getFallbackPrivacyContent() {
    return """
PRIVACY POLICY

At Striide, we are committed to protecting your privacy and personal information.

1. INFORMATION WE COLLECT
- Personal Information: Name, email, phone number, profile information
- Location Data: GPS coordinates, city information (with your consent)
- Usage Data: App interactions, features used, session duration
- Device Information: Device type, operating system, unique identifiers

2. HOW WE USE YOUR INFORMATION
- To provide and improve our services
- To personalize your experience
- To communicate with you about updates and features
- To ensure platform security and prevent fraud
- To analyze usage patterns and improve our platform

3. INFORMATION SHARING
We do not sell your personal information. We may share information:
- With your consent
- For legal compliance
- With service providers who assist our operations
- In case of business transfers or mergers

4. DATA SECURITY
We implement industry-standard security measures to protect your information:
- Encryption of sensitive data
- Secure data transmission
- Regular security audits
- Limited access to personal information

5. YOUR RIGHTS
You have the right to:
- Access your personal information
- Correct inaccurate information
- Delete your account and associated data
- Control privacy settings
- Opt-out of certain data collection

6. LOCATION DATA
- Location sharing is optional and can be disabled
- We use location data to connect you with nearby users
- You can control location sharing in your privacy settings

7. DATA RETENTION
We retain your information for as long as your account is active or as needed to provide services.

8. CHILDREN'S PRIVACY
Our service is not intended for children under 13. We do not knowingly collect information from children.

9. INTERNATIONAL TRANSFERS
Your information may be transferred to and processed in countries other than your own.

10. CONTACT US
For privacy-related questions, contact us at:
Email: ${AppConstants.supportEmail}
Website: ${AppConstants.privacyPolicyUrl}

This policy was last updated on ${DateTime.now().year}.
""";
  }
}

/// Data model for policy content using Freezed for immutability and JSON serialization
class PolicyData {
  final String id;
  final String title;
  final String content;
  final DateTime lastUpdated;
  final String version;

  const PolicyData({
    required this.id,
    required this.title,
    required this.content,
    required this.lastUpdated,
    required this.version,
  });

  /// Creates a PolicyData instance from Supabase JSON response
  factory PolicyData.fromJson(Map<String, dynamic> json) {
    return PolicyData(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      content: json['data'] ?? '', // 'data' field contains the policy content
      lastUpdated:
          DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      version: json['version'] ?? '1.0',
    );
  }

  /// Converts PolicyData to JSON for database operations
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'data': content,
      'created_at': lastUpdated.toIso8601String(),
      'version': version,
    };
  }

  /// Creates a copy of this PolicyData with the given fields replaced with new values
  PolicyData copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? lastUpdated,
    String? version,
  }) {
    return PolicyData(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      version: version ?? this.version,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PolicyData &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          content == other.content &&
          lastUpdated == other.lastUpdated &&
          version == other.version;

  @override
  int get hashCode =>
      id.hashCode ^
      title.hashCode ^
      content.hashCode ^
      lastUpdated.hashCode ^
      version.hashCode;

  @override
  String toString() {
    return 'PolicyData(id: $id, title: $title, version: $version, lastUpdated: $lastUpdated)';
  }
}
