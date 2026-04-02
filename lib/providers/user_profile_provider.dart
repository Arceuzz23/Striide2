import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/utils/logger.dart';
import '../features/profile/models/profile_model.dart';
import '../models/state/user_profile_state.dart';
import 'auth_provider.dart';

part 'user_profile_provider.g.dart';

@riverpod
class UserProfileNotifier extends _$UserProfileNotifier {
  @override
  Future<UserProfileState> build() async {
    // Watch auth state to automatically reload profile when auth changes
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return const UserProfileState();
    }

    // Load profile for authenticated user
    return await _loadProfile(user.id);
  }

  /// Load user profile from database
  Future<UserProfileState> _loadProfile(String userId) async {
    try {
      AppLogger.info('Loading profile for user: $userId');

      final supabase = Supabase.instance.client;
      final response =
          await supabase
              .from('profiles')
              .select('*')
              .eq('user_id', userId)
              .maybeSingle();

      if (response == null) {
        AppLogger.warning('No profile found for user: $userId');
        return const UserProfileState(
          error: 'Profile not found. Please complete your profile setup.',
        );
      }

      final profile = ProfileModel.fromJson(response);
      AppLogger.success('Profile loaded successfully for user: $userId');

      return UserProfileState(profile: profile, lastUpdated: DateTime.now());
    } catch (error) {
      AppLogger.error('Error loading profile: $error');
      return UserProfileState(error: error.toString());
    }
  }

  /// Update user profile
  Future<void> updateProfile(Map<String, dynamic> data) async {
    final currentState = state.valueOrNull ?? const UserProfileState();

    // Set updating state
    state = AsyncValue.data(
      currentState.copyWith(isUpdating: true, error: null),
    );

    try {
      final user = ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('User not authenticated');
      }

      AppLogger.info('Updating profile for user: ${user.id}');

      // Add timestamp
      final updateData = {
        ...data,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      };

      final supabase = Supabase.instance.client;
      await supabase.from('profiles').update(updateData).eq('user_id', user.id);

      AppLogger.success('Profile updated successfully');

      // Reload profile to get updated data
      final updatedState = await _loadProfile(user.id);
      state = AsyncValue.data(updatedState.copyWith(isUpdating: false));
    } catch (error) {
      AppLogger.error('Profile update failed: $error');

      state = AsyncValue.data(
        currentState.copyWith(isUpdating: false, error: error.toString()),
      );
    }
  }

  /// Refresh profile data
  Future<void> refreshProfile() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    final currentState = state.valueOrNull ?? const UserProfileState();
    state = AsyncValue.data(
      currentState.copyWith(isLoading: true, error: null),
    );

    try {
      final updatedState = await _loadProfile(user.id);
      state = AsyncValue.data(updatedState);
    } catch (error) {
      state = AsyncValue.data(
        currentState.copyWith(isLoading: false, error: error.toString()),
      );
    }
  }

  /// Clear error state
  void clearError() {
    final currentState = state.valueOrNull;
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(error: null));
    }
  }

  /// Clear profile (on logout)
  void clearProfile() {
    state = const AsyncValue.data(UserProfileState());
  }
}

// Helper providers for easier access
@riverpod
ProfileModel? currentUserProfile(CurrentUserProfileRef ref) {
  final profileState = ref.watch(userProfileNotifierProvider);
  return profileState.whenOrNull(data: (state) => state.profile);
}

@riverpod
bool isProfileLoading(IsProfileLoadingRef ref) {
  final profileState = ref.watch(userProfileNotifierProvider);
  return profileState.whenOrNull(data: (state) => state.isLoading) ?? false;
}

@riverpod
bool isProfileUpdating(IsProfileUpdatingRef ref) {
  final profileState = ref.watch(userProfileNotifierProvider);
  return profileState.whenOrNull(data: (state) => state.isUpdating) ?? false;
}

@riverpod
String? profileError(ProfileErrorRef ref) {
  final profileState = ref.watch(userProfileNotifierProvider);
  return profileState.whenOrNull(data: (state) => state.error);
}
