import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/core.dart';

/// Simplified Friend Invite Service for generating invite links
class FriendInviteService {
  static final _supabase = Supabase.instance.client;
  static const String _profilesTableName = 'profiles';

  /// Generates a simple friend invite link for the current user
  static Future<String?> generateFriendInviteLink() async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        AppLogger.warning('User not authenticated');
        return null;
      }

      final inviterUserId = currentUser.id;

      // Create a simple invite link without complex token logic
      final inviteLink =
          'https://striide.app/friend-invite?inviter_id=$inviterUserId';

      AppLogger.success('Friend invite link generated successfully');
      return inviteLink;
    } catch (e) {
      AppLogger.error('Failed to generate invite link: $e');
      return null;
    }
  }

  /// Gets user profile information
  static Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    try {
      final response =
          await _supabase
              .from(_profilesTableName)
              .select(
                'user_id, first_name, last_name, username, bio, occupation',
              )
              .eq('user_id', userId)
              .maybeSingle();

      return response;
    } catch (e) {
      AppLogger.error('Failed to get user profile: $e');
      return null;
    }
  }
}
