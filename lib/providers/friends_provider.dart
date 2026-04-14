import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/utils/logger.dart';
import '../core/services/relations_service.dart';
import '../features/friends/services/friends_service.dart';
import '../models/state/friends_state.dart';
import 'auth_provider.dart';

part 'friends_provider.g.dart';

@riverpod
class FriendsNotifier extends _$FriendsNotifier {
  @override
  Future<FriendsState> build() async {
    // Watch auth state to reload friends when auth changes
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return const FriendsState();
    }

    // Load friends data for authenticated user
    return await _loadFriendsData(user.id);
  }

  /// Load all friends data
  Future<FriendsState> _loadFriendsData(String userId) async {
    try {
      AppLogger.info('Loading friends data for user: $userId');

      final supabase = Supabase.instance.client;

      // Load friends using manual join (same approach as FriendsService)
      final friendsResponse = await supabase
          .from('friends')
          .select('friend_id, created_at')
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      AppLogger.info('Found ${friendsResponse.length} friendships');

      List<Map<String, dynamic>> friends = [];
      if (friendsResponse.isNotEmpty) {
        // Get profiles for friends
        final friendIds = friendsResponse.map((f) => f['friend_id']).toList();
        final profiles = await supabase
            .from('profiles')
            .select(
              'user_id, first_name, last_name, username, bio, occupation, cities, emojis, phone, email',
            )
            .inFilter('user_id', friendIds);

        AppLogger.info('Fetched ${profiles.length} friend profiles');

        // Combine the data
        for (final friendship in friendsResponse) {
          final profile = profiles.firstWhere(
            (p) => p['user_id'] == friendship['friend_id'],
            orElse: () => <String, dynamic>{},
          );

          if (profile.isNotEmpty) {
            friends.add({
              'friend_id': friendship['friend_id'],
              'created_at': friendship['created_at'],
              'profile': profile,
            });
          }
        }
      }

      // Load pending requests (received) using FriendsService
      final pendingRequests = await FriendsService.getFriendRequests();

      // For sent requests, we don't need to query the friends table since friend requests
      // are handled through the friend_invites table. We'll get them from the service.
      final sentRequests = <Map<String, dynamic>>[];

      AppLogger.success('Friends data loaded successfully');

      return FriendsState(
        friends: friends,
        pendingRequests: pendingRequests,
        sentRequests: sentRequests,
        lastUpdated: DateTime.now(),
      );
    } catch (error) {
      AppLogger.error('Error loading friends data: $error');
      return FriendsState(error: error.toString());
    }
  }

  /// Send friend request
  Future<bool> sendFriendRequest(String friendId) async {
    try {
      final user = ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('User not authenticated');
      }

      AppLogger.info('Sending friend request to: $friendId');

      final success = await FriendsService.sendFriendRequest(friendId);

      if (success) {
        AppLogger.success('Friend request sent successfully');
        await _refreshFriendsData();
        return true;
      } else {
        throw Exception('Failed to send friend request');
      }
    } catch (error) {
      AppLogger.error('Send friend request failed: $error');
      _setError(error.toString());
      return false;
    }
  }

  /// Accept friend request
  Future<bool> acceptFriendRequest(String requestId) async {
    try {
      AppLogger.info('Accepting friend request: $requestId');

      final success = await FriendsService.acceptFriendRequest(requestId);

      if (success) {
        AppLogger.success('Friend request accepted successfully');
        await _refreshFriendsData();
        return true;
      } else {
        throw Exception('Failed to accept friend request');
      }
    } catch (error) {
      AppLogger.error('Accept friend request failed: $error');
      _setError(error.toString());
      return false;
    }
  }

  /// Decline friend request (with confirmation)
  Future<bool> declineFriendRequest(String requestId, BuildContext context) async {
    final bool? shouldDecline = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3F3F4A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Decline Friend Request',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
          content: const Text(
            'Are you sure you want to decline this friend request?',
            style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text(
                'No',
                style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text(
                'Yes, Decline',
                style: TextStyle(
                  color: Colors.red,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldDecline != true) return false;

    try {
      AppLogger.info('Declining friend request: $requestId');

      final success = await FriendsService.declineFriendRequest(requestId);

      if (success) {
        AppLogger.success('Friend request declined successfully');
        await _refreshFriendsData();
        return true;
      } else {
        throw Exception('Failed to decline friend request');
      }
    } catch (error) {
      AppLogger.error('Decline friend request failed: $error');
      _setError(error.toString());
      return false;
    }
  }

  /// Cancel sent friend request (with confirmation)
  Future<bool> cancelFriendRequest(String requestId, BuildContext context) async {
    final bool? shouldCancel = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3F3F4A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Cancel Friend Request',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
          content: const Text(
            'Are you sure you want to cancel this friend request?',
            style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text(
                'No',
                style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text(
                'Yes, Cancel',
                style: TextStyle(
                  color: Colors.red,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldCancel != true) return false;

    try {
      AppLogger.info('Cancelling friend request: $requestId');

      final success = await FriendsService.cancelFriendRequest(requestId);

      if (success) {
        AppLogger.success('Friend request cancelled successfully');
        await _refreshFriendsData();
        return true;
      } else {
        throw Exception('Failed to cancel friend request');
      }
    } catch (error) {
      AppLogger.error('Cancel friend request failed: $error');
      _setError(error.toString());
      return false;
    }
  }

  /// Remove friend
  Future<bool> removeFriend(String friendId) async {
    try {
      AppLogger.info('Removing friend: $friendId');

      final success = await FriendsService.removeFriend(friendId);

      if (success) {
        AppLogger.success('Friend removed successfully');
        await _refreshFriendsData();
        return true;
      } else {
        throw Exception('Failed to remove friend');
      }
    } catch (error) {
      AppLogger.error('Remove friend failed: $error');
      _setError(error.toString());
      return false;
    }
  }

  /// Load friend suggestions
  Future<void> loadSuggestions() async {
    final currentState = state.whenOrNull(data: (v) => v) ?? const FriendsState();
    _trySetState(AsyncValue.data(currentState.copyWith(isLoadingSuggestions: true)));

    try {
      final user = ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('User not authenticated');
      }

      AppLogger.info('Loading friend suggestions');

      final suggestions = await FriendsService.getFriendSuggestions();

      AppLogger.success('Friend suggestions loaded successfully');

      _trySetState(AsyncValue.data(
        currentState.copyWith(
          suggestions: suggestions,
          isLoadingSuggestions: false,
        ),
      ));
    } catch (error) {
      AppLogger.error('Load suggestions failed: $error');

      _trySetState(AsyncValue.data(
        currentState.copyWith(
          isLoadingSuggestions: false,
          error: error.toString(),
        ),
      ));
    }
  }

  /// Load mutual friends with another user
  Future<void> loadMutualFriends(String userId) async {
    try {
      final currentUser = ref.read(currentUserProvider);
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      AppLogger.info('Loading mutual friends with user: $userId');

      final mutualFriends = await FriendsService.getMutualFriends(userId);

      AppLogger.success('Mutual friends loaded successfully');

      final currentState = state.whenOrNull(data: (v) => v) ?? const FriendsState();
      _trySetState(AsyncValue.data(
        currentState.copyWith(mutualFriends: mutualFriends),
      ));
    } catch (error) {
      AppLogger.error('Load mutual friends failed: $error');
      _setError(error.toString());
    }
  }

  /// Get relationship status with another user
  Future<String> getRelationshipStatus(String userId) async {
    try {
      // Check cache first
      final currentState = state.whenOrNull(data: (v) => v);
      final cachedRelation = currentState?.relationshipCache[userId];
      if (cachedRelation != null) {
        return cachedRelation;
      }

      final currentUser = ref.read(currentUserProvider);
      if (currentUser == null) {
        return 'Unknown';
      }

      final relation = await RelationsService.getDisplayRelation(
        currentUser.id,
        userId,
      );

      // Update cache
      if (currentState != null) {
        final updatedCache = {
          ...currentState.relationshipCache,
          userId: relation,
        };

        _trySetState(AsyncValue.data(
          currentState.copyWith(relationshipCache: updatedCache),
        ));
      }

      return relation;
    } catch (error) {
      AppLogger.error('Get relationship status failed: $error');
      return 'Unknown';
    }
  }

  /// Refresh friends data
  Future<void> refreshFriends() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    await _refreshFriendsData();
  }

  /// Helper method to refresh friends data
  Future<void> _refreshFriendsData() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    final currentState = state.whenOrNull(data: (v) => v) ?? const FriendsState();
    _trySetState(AsyncValue.data(currentState.copyWith(isLoading: true, error: null)));

    try {
      final updatedState = await _loadFriendsData(user.id);
      _trySetState(AsyncValue.data(updatedState));
    } catch (error) {
      _trySetState(AsyncValue.data(
        currentState.copyWith(isLoading: false, error: error.toString()),
      ));
    }
  }

  /// Helper method to set error
  void _setError(String error) {
    final currentState = state.whenOrNull(data: (v) => v) ?? const FriendsState();
    _trySetState(AsyncValue.data(currentState.copyWith(error: error)));
  }

  /// Safely set state, ignoring writes on a disposed notifier.
  void _trySetState(AsyncValue<FriendsState> value) {
    try {
      state = value;
    } on StateError {
      // Provider was disposed while an async operation was in-flight.
      // This is expected during hot-restart or auth state changes; ignore.
    }
  }

  /// Clear error state
  void clearError() {
    final currentState = state.whenOrNull(data: (v) => v);
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(error: null));
    }
  }
}

// Helper providers for easier access
@riverpod
List<Map<String, dynamic>> userFriends(Ref ref) {
  final friendsState = ref.watch(friendsProvider);
  return friendsState.whenOrNull(data: (state) => state.friends) ?? [];
}

@riverpod
Future<List<Map<String, dynamic>>> pendingFriendRequests(
  Ref ref,
) async {
  // Make this provider independent - don't rely on the failing friendsProvider
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];

  try {
    AppLogger.info(
      '🔄 PendingFriendRequests: Loading requests directly from service...',
    );
    final requests = await FriendsService.getFriendRequests();
    AppLogger.success(
      '✅ PendingFriendRequests: Loaded ${requests.length} pending requests',
    );
    return requests;
  } catch (e) {
    AppLogger.error('❌ PendingFriendRequests: Failed to load: $e');
    return [];
  }
}

@riverpod
List<Map<String, dynamic>> sentFriendRequests(Ref ref) {
  final friendsState = ref.watch(friendsProvider);
  return friendsState.whenOrNull(data: (state) => state.sentRequests) ?? [];
}

@riverpod
List<Map<String, dynamic>> friendSuggestions(Ref ref) {
  final friendsState = ref.watch(friendsProvider);
  return friendsState.whenOrNull(data: (state) => state.suggestions) ?? [];
}

@riverpod
bool isFriendsLoading(Ref ref) {
  final friendsState = ref.watch(friendsProvider);
  return friendsState.whenOrNull(data: (state) => state.isLoading) ?? false;
}
