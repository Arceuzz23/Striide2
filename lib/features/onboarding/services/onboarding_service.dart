import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/utils/logger.dart';
import 'package:striide_flutter/features/onboarding/models/onboarding_data.dart';

/// Thrown when the current session is no longer valid (e.g. project reset).
class StaleSessionException implements Exception {
  final String message;
  StaleSessionException([this.message = 'Session is no longer valid. Please sign in again.']);
  @override
  String toString() => message;
}

/// Returns true only when the Supabase auth server explicitly rejects the JWT
/// (HTTP 401 / 403). Network errors must NOT be treated as stale sessions.
bool _isAuthRejection(Object e) {
  if (e is AuthApiException) {
    final code = e.statusCode;
    return code == '401' || code == '403' ||
        (e.code != null && e.code!.contains('user_not_found'));
  }
  if (e is AuthRetryableFetchException) return false;
  if (e is SocketException) return false;
  return false;
}

class OnboardingService {
  static final _supabase = Supabase.instance.client;

  /// Validates the session against the server before performing DB operations.
  /// Only signs out (and throws [StaleSessionException]) on an explicit server
  /// rejection. Network failures are ignored so a temporary loss of connectivity
  /// does not log the user out.
  static Future<void> _assertValidSession() async {
    try {
      await _supabase.auth.getUser();
    } catch (e) {
      if (_isAuthRejection(e)) {
        await _supabase.auth.signOut();
        throw StaleSessionException();
      }
      // Network / timeout — proceed; the DB call below will fail gracefully.
      AppLogger.warning('getUser failed (network?) – skipping session check: $e');
    }
  }

  /// Save complete profile data to Supabase
  static Future<bool> saveProfile(OnboardingData data) async {
    // Confirm the session is still valid before touching the database.
    await _assertValidSession();

    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        AppLogger.error('No authenticated user found');
        return false;
      }

      AppLogger.info('Saving profile for user: ${user.id}');

      // Prepare profile data for database
      final profileData = data.toProfileData();
      profileData['user_id'] = user.id;

      // Add user email if available and not already set
      if (user.email != null && profileData['email'] == null) {
        profileData['email'] = user.email;
      }

      // Log the data being saved (for debugging)
      AppLogger.info('Profile data: $profileData');

      // Check if profile already exists
      final existingProfile =
          await _supabase
              .from('profiles')
              .select('user_id')
              .eq('user_id', user.id)
              .maybeSingle();

      if (existingProfile != null) {
        // Update existing profile (remove created_at to avoid overwriting)
        final updateData = Map<String, dynamic>.from(profileData);
        updateData.remove('created_at');
        updateData.remove('friends');
        updateData.remove('reports');

        await _supabase
            .from('profiles')
            .update(updateData)
            .eq('user_id', user.id)
            .select()
            .single();

        AppLogger.success('Profile updated successfully');
        return true;
      } else {
        // Insert new profile
        await _supabase
            .from('profiles')
            .insert(profileData)
            .select()
            .single();

        AppLogger.success('Profile created successfully');
        return true;
      }
    } on PostgrestException catch (error) {
      AppLogger.error(
        'Supabase error saving profile: ${error.message} (Code: ${error.code})',
      );

      if (error.code == '23503') {
        // FK violation — the authenticated user no longer exists in auth.users.
        // This happens with stale cached sessions after a project reset.
        // Only act if we can confirm connectivity (to avoid false logouts).
        AppLogger.error('FK violation: user does not exist in auth.users – treating as stale session');
        try {
          await _supabase.auth.getUser();
          // getUser succeeded but FK still failed — genuinely stale.
          await _supabase.auth.signOut();
          throw StaleSessionException();
        } on StaleSessionException {
          rethrow;
        } catch (_) {
          // Network error — do not sign out, just surface a regular failure.
          AppLogger.error('Cannot confirm stale session (network error) – not signing out');
        }
        return false;
      }

      switch (error.code) {
        case '23505':
          AppLogger.error('Username or email already exists');
          break;
        case '23514':
          AppLogger.error('Data validation failed');
          break;
        default:
          AppLogger.error('Database error: ${error.message}');
      }
      return false;
    } catch (error) {
      if (error is StaleSessionException) rethrow;
      AppLogger.error('Unexpected error saving profile: $error');
      return false;
    }
  }

  /// Check if username is available
  static Future<bool> isUsernameAvailable(String username) async {
    try {
      if (username.trim().isEmpty) return false;

      final cleanUsername = username.toLowerCase().trim();
      final response =
          await _supabase
              .from('profiles')
              .select('username')
              .eq('username', cleanUsername)
              .maybeSingle();

      return response == null;
    } catch (error) {
      AppLogger.error('Error checking username availability: $error');
      return false;
    }
  }

  /// Get current user profile
  static Future<Map<String, dynamic>?> getUserProfile() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return null;

      final response =
          await _supabase
              .from('profiles')
              .select('*')
              .eq('user_id', user.id)
              .maybeSingle();

      return response;
    } catch (error) {
      AppLogger.error('Error fetching user profile: $error');
      return null;
    }
  }

  /// Update specific profile field
  static Future<bool> updateProfileField(String field, dynamic value) async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return false;

      await _supabase
          .from('profiles')
          .update({
            field: value,
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          })
          .eq('user_id', user.id);

      return true;
    } catch (error) {
      AppLogger.error('Error updating profile field $field: $error');
      return false;
    }
  }

  /// Create initial profile entry (called after user registration)
  static Future<bool> createInitialProfile(
    String userId, {
    String? email,
  }) async {
    try {
      final initialData = {
        'user_id': userId,
        'email': email,
        'friends': 0,
        'reports': 0,
        'created_at': DateTime.now().toUtc().toIso8601String(),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      };

      await _supabase.from('profiles').insert(initialData);

      AppLogger.success('Initial profile created for user: $userId');
      return true;
    } catch (error) {
      AppLogger.error('Error creating initial profile: $error');
      return false;
    }
  }

  /// Format cities and emojis for storage
  static Map<String, dynamic> formatCitiesAndEmojis(
    List<String> cities,
    List<String> emojis,
  ) {
    final filteredCities = cities.where((city) => city.isNotEmpty).toList();
    final correspondingEmojis = <String>[];

    for (int i = 0; i < cities.length; i++) {
      if (cities[i].isNotEmpty && i < emojis.length) {
        correspondingEmojis.add(emojis[i]);
      }
    }

    return {'cities': filteredCities, 'emojis': correspondingEmojis};
  }

  /// Validate profile data before saving
  static Map<String, String> validateProfileData(OnboardingData data) {
    final errors = <String, String>{};

    // Required field validations
    if (data.firstName.trim().isEmpty) {
      errors['first_name'] = 'First name is required';
    }

    if (data.lastName.trim().isEmpty) {
      errors['last_name'] = 'Last name is required';
    }

    if (data.username.trim().isEmpty) {
      errors['username'] = 'Username is required';
    } else if (data.username.trim().length < 3) {
      errors['username'] = 'Username must be at least 3 characters';
    } else if (data.username.trim().length > 30) {
      errors['username'] = 'Username must be at most 30 characters';
    } else if (!RegExp(r'^[a-zA-Z0-9][a-zA-Z0-9._]*[a-zA-Z0-9]$').hasMatch(data.username.trim()) && data.username.trim().length > 1) {
      errors['username'] = 'Username must start and end with a letter or number. Can contain letters, numbers, periods, and underscores';
    } else if (data.username.trim().length == 1 && !RegExp(r'^[a-zA-Z0-9]$').hasMatch(data.username.trim())) {
      errors['username'] = 'Single character username must be a letter or number';
    } else if (!RegExp(r'^[a-zA-Z0-9._]+$').hasMatch(data.username.trim())) {
      errors['username'] = 'Username can only contain letters, numbers, periods, and underscores';
    }

    if (data.occupation.trim().isEmpty) {
      errors['occupation'] = 'Occupation is required';
    }

    if (data.gender.trim().isEmpty) {
      errors['gender'] = 'Gender is required';
    }

    if (data.birthday == null) {
      errors['birthday'] = 'Birthday is required';
    }

    return errors;
  }
}
