import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/logger.dart';

part 'auth_provider.g.dart';

// Simple providers for auth state
@riverpod
User? currentUser(CurrentUserRef ref) {
  return Supabase.instance.client.auth.currentUser;
}

@riverpod
bool isAuthenticated(IsAuthenticatedRef ref) {
  return Supabase.instance.client.auth.currentUser != null;
}

@riverpod
Session? currentSession(CurrentSessionRef ref) {
  return Supabase.instance.client.auth.currentSession;
}

// Auth service functions
class AuthService {
  /// Send a 6-digit email OTP to [email].
  /// User enters the code in the app (OTP flow, no magic link).
  static Future<void> sendEmailOTP(String email) async {
    try {
      AppLogger.info('Sending email OTP to: $email');
      await Supabase.instance.client.auth.signInWithOtp(email: email);
      AppLogger.success('Email OTP sent');
    } catch (error) {
      AppLogger.error('Failed to send email OTP: $error');
      rethrow;
    }
  }

  /// Send OTP to phone number
  static Future<void> sendOTP(String phoneNumber) async {
    try {
      AppLogger.info('Sending OTP to: $phoneNumber');
      await Supabase.instance.client.auth.signInWithOtp(phone: phoneNumber);
      AppLogger.success('OTP sent successfully');
    } catch (error) {
      AppLogger.error('Failed to send OTP: $error');
      rethrow;
    }
  }

  /// Verify OTP
  static Future<AuthResponse> verifyOTP(
    String token,
    String phoneNumber,
  ) async {
    try {
      AppLogger.info('Verifying OTP for: $phoneNumber');
      final response = await Supabase.instance.client.auth.verifyOTP(
        token: token,
        type: OtpType.sms,
        phone: phoneNumber,
      );
      AppLogger.success('OTP verified successfully');
      return response;
    } catch (error) {
      AppLogger.error('OTP verification failed: $error');
      rethrow;
    }
  }

  /// Sign out
  static Future<void> signOut() async {
    try {
      AppLogger.info('Signing out user');
      await Supabase.instance.client.auth.signOut();
      AppLogger.success('User signed out successfully');
    } catch (error) {
      AppLogger.error('Logout error: $error');
      rethrow;
    }
  }

  /// Update user profile
  static Future<UserResponse> updateUser(
    Map<String, dynamic> attributes,
  ) async {
    try {
      AppLogger.info('Updating user profile');
      final response = await Supabase.instance.client.auth.updateUser(
        UserAttributes(data: attributes),
      );
      AppLogger.success('User profile updated successfully');
      return response;
    } catch (error) {
      AppLogger.error('User update failed: $error');
      rethrow;
    }
  }

  /// Delete user account
  static Future<void> deleteUser() async {
    try {
      final userId = Supabase.instance.client.auth.currentUser?.id;
      if (userId == null) {
        throw Exception('No user logged in');
      }

      AppLogger.info('Deleting user account');
      await Supabase.instance.client.auth.admin.deleteUser(userId);
      AppLogger.success('User account deleted successfully');
    } catch (error) {
      AppLogger.error('User deletion failed: $error');
      rethrow;
    }
  }
}
