import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/core/services/friend_request_notification_service.dart';
import 'package:striide_flutter/features/friends/services/friends_service.dart';
import 'package:striide_flutter/features/profile/screens/others_profile_screen.dart';
import 'dart:async';

class FriendsScreen extends StatefulWidget {
  final String? userId; // Optional user ID to view their friends
  final String? userName; // Optional user name for the header
  final bool isViewingOwnFriends; // Whether viewing own friends or others'

  const FriendsScreen({
    super.key,
    this.userId,
    this.userName,
    this.isViewingOwnFriends = true,
  });

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen>
    with WidgetsBindingObserver {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _friends = [];
  List<Map<String, dynamic>> _friendRequests = [];
  List<Map<String, dynamic>> _filteredFriends = [];
  bool _isLoading = true;
  bool _hasRequests = false;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _searchController.addListener(_filterFriends);
    _loadData();

    // Set up periodic refresh for friend requests (only for own friends)
    if (widget.isViewingOwnFriends) {
      _setupPeriodicRefresh();
      // Mark friend requests as viewed when screen opens
      _markRequestsAsViewed();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _searchController.dispose();
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Refresh data when app comes back to foreground
    if (state == AppLifecycleState.resumed && widget.isViewingOwnFriends) {
      AppLogger.info('App resumed, refreshing friend requests');
      _loadData();
    }
  }

  void _setupPeriodicRefresh() {
    // Refresh friend requests every 30 seconds when viewing own friends (reduced for better performance)
    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if (mounted && widget.isViewingOwnFriends) {
        AppLogger.info('Periodic refresh of friend requests');
        _refreshFriendRequestsOnly();
      }
    });
  }

  Future<void> _refreshFriendRequestsOnly() async {
    try {
      if (!widget.isViewingOwnFriends) return;

      final requests = await FriendsService.getFriendRequests();

      if (mounted) {
        setState(() {
          _friendRequests = requests;
          _hasRequests = requests.isNotEmpty;
        });

        // Debug logging
        AppLogger.info('Refreshed friend requests: ${requests.length} found');
      }
    } catch (e) {
      AppLogger.error('Failed to refresh friend requests: $e');
    }
  }

  Future<void> _markRequestsAsViewed() async {
    // Mark friend requests as viewed to clear notifications
    await FriendRequestNotificationService.markFriendRequestsAsViewed();
  }

  void _filterFriends() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredFriends = _friends;
      } else {
        _filteredFriends =
            _friends.where((friend) {
              final profile = friend['profiles'] as Map<String, dynamic>?;
              if (profile == null) return false;

              final firstName =
                  (profile['first_name'] ?? '').toString().toLowerCase();
              final lastName =
                  (profile['last_name'] ?? '').toString().toLowerCase();
              final username =
                  (profile['username'] ?? '').toString().toLowerCase();
              final fullName = '$firstName $lastName'.trim();

              return fullName.contains(query) ||
                  firstName.contains(query) ||
                  lastName.contains(query) ||
                  username.contains(query);
            }).toList();

        // Maintain relationship-based sorting even after filtering
        _filteredFriends.sort((a, b) {
          final relationshipA =
              a['relationship_status'] as String? ?? 'Unknown';
          final relationshipB =
              b['relationship_status'] as String? ?? 'Unknown';

          final priorityA = _getRelationshipPriority(relationshipA);
          final priorityB = _getRelationshipPriority(relationshipB);

          if (priorityA != priorityB) {
            return priorityA.compareTo(priorityB);
          }

          // If same priority, sort by name
          final profileA = a['profiles'] as Map<String, dynamic>?;
          final profileB = b['profiles'] as Map<String, dynamic>?;

          final nameA =
              '${profileA?['first_name'] ?? ''} ${profileA?['last_name'] ?? ''}'
                  .trim();
          final nameB =
              '${profileB?['first_name'] ?? ''} ${profileB?['last_name'] ?? ''}'
                  .trim();

          return nameA.compareTo(nameB);
        });
      }
    });
  }

  Future<void> _loadData() async {
    try {
      if (widget.isViewingOwnFriends) {
        // Load current user's friends and friend requests
        final futures = await Future.wait([
          FriendsService.getUserFriends(),
          FriendsService.getFriendRequests(),
        ]);

        final friends = futures[0];
        final requests = futures[1];

        setState(() {
          _friends = friends;
          _friendRequests = requests;
          _filteredFriends = _friends;
          _hasRequests = requests.isNotEmpty;
          _isLoading = false;
        });
      } else {
        // Load friend's friends for viewing
        final friends = await FriendsService.getFriendsForUser(widget.userId!);

        // Sort friends by relationship type before setting state
        final sortedFriends = await _sortFriendsByRelationship(friends);

        setState(() {
          _friends = sortedFriends;
          _filteredFriends = _friends;
          _isLoading = false;
        });
      }
    } catch (e) {
      AppLogger.error('Error loading friends data: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _acceptFriendRequest(String inviterId) async {
    try {
      AppLogger.info('Accepting friend request from: $inviterId');

      final success = await FriendsService.acceptFriendRequest(inviterId);

      if (success) {
        AppLogger.info('Friend request accepted, refreshing data');

        // Remove the request from local state immediately for better UX
        setState(() {
          _friendRequests.removeWhere((req) => req['inviter_id'] == inviterId);
          _hasRequests = _friendRequests.isNotEmpty;
        });

        // Refresh the complete data to ensure consistency
        await _loadData();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Friend request accepted! 🎉'),
              backgroundColor: Color(0xFF4CAF50),
              duration: Duration(seconds: 3),
            ),
          );
        }
      } else {
        AppLogger.warning('Failed to accept friend request');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to accept friend request'),
              backgroundColor: Color(0xFFFF5252),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      AppLogger.error('Error accepting friend request: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error accepting friend request'),
            backgroundColor: Color(0xFFFF5252),
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _rejectFriendRequest(String inviterId) async {
    final bool? shouldReject = await showDialog<bool>(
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

    if (shouldReject != true) return;

    try {
      AppLogger.info('Rejecting friend request from: $inviterId');

      final success = await FriendsService.rejectFriendRequest(inviterId);

      if (success) {
        AppLogger.info('Friend request rejected, updating UI');

        // Remove the request from local state
        setState(() {
          _friendRequests.removeWhere((req) => req['inviter_id'] == inviterId);
          _hasRequests = _friendRequests.isNotEmpty;
        });

        // Reset the notification count so a future resend triggers the bar again
        await FriendRequestNotificationService.markFriendRequestsAsViewed();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Friend request declined'),
              backgroundColor: Color(0xFF757575),
              duration: Duration(seconds: 2),
            ),
          );
        }
      } else {
        AppLogger.warning('Failed to reject friend request');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to decline friend request'),
              backgroundColor: Color(0xFFFF5252),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      AppLogger.error('Error rejecting friend request: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error declining friend request'),
            backgroundColor: Color(0xFFFF5252),
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<List<Map<String, dynamic>>> _sortFriendsByRelationship(
    List<Map<String, dynamic>> friends,
  ) async {
    if (friends.isEmpty) return friends;

    final currentUser = Supabase.instance.client.auth.currentUser;
    if (currentUser == null) return friends;

    // Extract all friend user IDs for batch processing
    final friendUserIds = <String>[];
    final friendsMap = <String, Map<String, dynamic>>{};

    for (final friend in friends) {
      final profile = friend['profiles'] as Map<String, dynamic>?;
      if (profile == null) continue;

      final friendUserId = profile['user_id'] as String?;
      if (friendUserId == null) continue;

      friendUserIds.add(friendUserId);
      friendsMap[friendUserId] = friend;
    }

    if (friendUserIds.isEmpty) return friends;

    // Batch get relationship statuses
    final relationshipStatuses = await _getBatchRelationshipStatuses(
      currentUser.id,
      friendUserIds,
    );

    // Add relationship status to each friend
    final friendsWithRelationship = <Map<String, dynamic>>[];

    for (final friendUserId in friendUserIds) {
      final friend = friendsMap[friendUserId];
      if (friend == null) continue;

      final relationshipStatus =
          relationshipStatuses[friendUserId] ?? 'Unknown';

      friendsWithRelationship.add({
        ...friend,
        'relationship_status': relationshipStatus,
      });
    }

    // Sort by relationship priority: My friend -> [Name]'s circle -> No relation -> Myself -> Unknown
    friendsWithRelationship.sort((a, b) {
      final relationshipA = a['relationship_status'] as String;
      final relationshipB = b['relationship_status'] as String;

      final priorityA = _getRelationshipPriority(relationshipA);
      final priorityB = _getRelationshipPriority(relationshipB);

      if (priorityA != priorityB) {
        return priorityA.compareTo(priorityB);
      }

      // If same priority, sort by name
      final profileA = a['profiles'] as Map<String, dynamic>?;
      final profileB = b['profiles'] as Map<String, dynamic>?;

      final nameA =
          '${profileA?['first_name'] ?? ''} ${profileA?['last_name'] ?? ''}'
              .trim();
      final nameB =
          '${profileB?['first_name'] ?? ''} ${profileB?['last_name'] ?? ''}'
              .trim();

      return nameA.compareTo(nameB);
    });

    return friendsWithRelationship;
  }

  /// Batch get relationship statuses for multiple users
  Future<Map<String, String>> _getBatchRelationshipStatuses(
    String currentUserId,
    List<String> targetUserIds,
  ) async {
    final results = <String, String>{};

    try {
      final supabase = Supabase.instance.client;

      // Get all direct friendships in batch
      final friendships = await supabase
          .from('friends')
          .select('user_id, friend_id')
          .or('user_id.eq.$currentUserId,friend_id.eq.$currentUserId');

      // Create a set of direct friend IDs
      final directFriends = <String>{};
      for (final friendship in friendships) {
        final userId1 = friendship['user_id'] as String;
        final userId2 = friendship['friend_id'] as String;

        if (userId1 == currentUserId) {
          directFriends.add(userId2);
        } else if (userId2 == currentUserId) {
          directFriends.add(userId1);
        }
      }

      // Process each target user
      for (final targetUserId in targetUserIds) {
        if (targetUserId == currentUserId) {
          results[targetUserId] = 'Myself';
        } else if (directFriends.contains(targetUserId)) {
          results[targetUserId] = 'My friend';
        } else {
          // For non-direct friends, we'd need to check friend-of-friend relationships
          // For performance, we'll mark as 'No relation' for now
          // In a real app, you might want to batch this check too
          results[targetUserId] = 'No relation';
        }
      }
    } catch (e) {
      AppLogger.error('Error getting batch relationship statuses: $e');
      // Fill with unknown statuses
      for (final targetUserId in targetUserIds) {
        results[targetUserId] = 'Unknown';
      }
    }

    return results;
  }

  int _getRelationshipPriority(String relationship) {
    if (relationship == 'My friend') return 1;
    if (relationship.contains('\'s circle')) return 2;
    if (relationship == 'No relation') return 3;
    if (relationship == 'Myself') return 4;
    return 5; // Unknown or other
  }

  Future<void> _removeFriend(String friendId) async {
    final bool? shouldUnfriend = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3F3F4A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Unfriend',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
          content: const Text(
            'Are you sure you want to unfriend this person?',
            style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white70, fontFamily: 'Nunito'),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text(
                'Unfriend',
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

    if (shouldUnfriend == true) {
      final success = await FriendsService.removeFriend(friendId);
      if (success) {
        setState(() {
          _friends.removeWhere(
            (friend) => friend['profiles']['user_id'] == friendId,
          );
          _filteredFriends.removeWhere(
            (friend) => friend['profiles']['user_id'] == friendId,
          );
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Friend removed'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  /// Gets relationship context for a friend (e.g., mutual friends count)

  Future<bool> _onWillPop() async {
    // Handle back button press - navigate back to home instead of exiting app
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/profile');
    }
    return false; // Prevent default back button behavior
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return PopScope(
      canPop: false, // Disable default back behavior
      onPopInvoked: (didPop) async {
        if (!didPop) {
          await _onWillPop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF282632),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            UIUtils.verticalSpace32,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                  child: CustomBackButton(
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/home');
                      }
                    },
                    borderRadius: 100 * UIUtils.widthMultiplier,
                  ),
                ),

                Text(
                  textAlign: TextAlign.center,
                  widget.isViewingOwnFriends
                      ? 'My friend circle'
                      : '${widget.userName ?? "User"}\'s circle',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w600,
                    fontSize: UIUtils.responsiveFontSize(20),
                  ),
                ),

                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        context.go('/invite');
                      },
                      icon: const Icon(Icons.person_add, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),

            // Friend request banner (only show for own friends)
            if (_hasRequests && widget.isViewingOwnFriends)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(color: const Color(0xFFe3ceff)),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'You have ${_friendRequests.length} friend request${_friendRequests.length > 1 ? 's' : ''}',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF282632),
                          fontSize: UIUtils.responsiveFontSize(14),
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Friends count
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.isViewingOwnFriends
                      ? 'My friends : ${_friends.length}'
                      : '${widget.userName ?? "User"}\'s friends : ${_friends.length}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: UIUtils.responsiveFontSize(18),
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // Search bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF3F3F4A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: UIUtils.responsiveFontSize(16),
                  fontFamily: 'Nunito',
                ),
                decoration: InputDecoration(
                  fillColor: const Color(0xFF3F3F4A),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(0xFF9e88b2),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  hintText: 'Search by first or last name',
                  hintStyle: TextStyle(
                    color: Color(0xFF9e88b2),
                    fontSize: UIUtils.responsiveFontSize(16),
                    fontFamily: 'Nunito',
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  suffixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ),
            ),

            UIUtils.verticalSpace24,

            // Content
            Expanded(
              child:
                  _isLoading
                      ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFE5B73B),
                        ),
                      )
                      : RefreshIndicator(
                        onRefresh: () async {
                          AppLogger.info('Pull-to-refresh triggered');
                          await _loadData();
                        },
                        color: const Color(0xFFE5B73B),
                        backgroundColor: const Color(0xFF3F3F4A),
                        child:
                            _friends.isEmpty && _friendRequests.isEmpty
                                ? SingleChildScrollView(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  child: SizedBox(
                                    height:
                                        MediaQuery.of(context).size.height *
                                        0.6,
                                    child: _buildEmptyState(),
                                  ),
                                )
                                : ListView(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                  ),
                                  children: [
                                    // Friend requests (only show for own friends)
                                    if (widget.isViewingOwnFriends) ...[
                                      ..._friendRequests.map(
                                        (request) =>
                                            _buildFriendRequestCard(request),
                                      ),
                                    ],

                                    // Friends list
                                    ..._filteredFriends.map(
                                      (friend) => _buildFriendCard(friend),
                                    ),
                                  ],
                                ),
                      ),
            ),
          ],
        ),
      ), // Close PopScope
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline,
            size: 64,
            color: Colors.white.withOpacity(0.5),
          ),
          UIUtils.verticalSpace16,
          Text(
            widget.isViewingOwnFriends
                ? 'No friends yet'
                : '${widget.userName ?? "User"} has no friends',
            style: TextStyle(
              color: Colors.white,
              fontSize: UIUtils.responsiveFontSize(18),
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
          UIUtils.verticalSpace8,
          Text(
            widget.isViewingOwnFriends
                ? 'Start building your friend circle by inviting people!'
                : '',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: UIUtils.responsiveFontSize(14),
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w400,
            ),
          ),
          if (widget.isViewingOwnFriends) ...[
            UIUtils.verticalSpace24,
            ElevatedButton(
              onPressed: () {
                context.go('/invite');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFe3ceff),
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Invite Friends',
                style: TextStyle(
                  color: const Color(0xFF282632),
                  fontSize: UIUtils.responsiveFontSize(16),
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFriendRequestCard(Map<String, dynamic> request) {
    final profile = request['profiles'] as Map<String, dynamic>?;
    if (profile == null) {
      return const SizedBox.shrink();
    }

    final firstName = profile['first_name'] ?? '';
    final lastName = profile['last_name'] ?? '';
    final username = profile['username'] ?? '';
    final inviterId = profile['user_id'] ?? '';
    // inviteToken is no longer used since it doesn't exist in the schema
    final cities = profile['cities'] as List<dynamic>? ?? [];
    final emojis = profile['emojis'] as List<dynamic>? ?? [];

    // Build display name with full name
    String displayName = firstName;
    if (lastName.isNotEmpty && firstName != '[My Friend]') {
      displayName = '$firstName $lastName';
    }

    // Build location string with first 2 cities and their emojis
    String locationText = '';
    if (cities.isNotEmpty) {
      final displayCities = cities.take(2).toList();
      final displayEmojis = emojis.take(2).toList();

      List<String> cityEmojiPairs = [];
      for (int i = 0; i < displayCities.length; i++) {
        final city = displayCities[i].toString();
        final emoji =
            i < displayEmojis.length ? displayEmojis[i].toString() : '';
        cityEmojiPairs.add('$emoji $city'.trim());
      }
      locationText = cityEmojiPairs.join(', ');
    }

    return GestureDetector(
      onTap: () {
        // Navigate to the requester's profile
        Navigator.push(
          context,
          AppAnimations.slideTransition(
            OthersProfileScreen(friendData: profile),
            begin: const Offset(1.0, 0.0),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        decoration: BoxDecoration(color: const Color(0xFFe3ceff)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              displayName,
                              style: TextStyle(
                                color: Color(0xFF282632),
                                fontSize: UIUtils.responsiveFontSize(16),
                                fontFamily: 'Nunito',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      UIUtils.verticalSpace(2),
                      if (username.isNotEmpty)
                        Text(
                          '@$username',
                          style: TextStyle(
                            color: Color(0xFF282632),
                            fontSize: UIUtils.responsiveFontSize(14),
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                    ],
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          Icons.check,
                          color: Colors.black,
                          size: 20,
                        ),
                        onPressed: () => _acceptFriendRequest(inviterId),
                      ),
                    ),
                    UIUtils.horizontalSpace8,
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          Icons.close,
                          color: Colors.black,
                          size: 20,
                        ),
                        onPressed: () => _rejectFriendRequest(inviterId),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            UIUtils.verticalSpace4,
            if (locationText.isNotEmpty)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      locationText,
                      style: TextStyle(
                        color: Color(0xFF282632),
                        fontSize: UIUtils.responsiveFontSize(14),
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFriendCard(Map<String, dynamic> friend) {
    final profile = friend['profiles'] as Map<String, dynamic>?;
    if (profile == null) return const SizedBox.shrink();

    final firstName = profile['first_name'] ?? '';
    final lastName = profile['last_name'] ?? '';
    final username = profile['username'] ?? '';
    final friendId = profile['user_id'] ?? '';
    final cities = profile['cities'] as List<dynamic>? ?? [];
    final emojis = profile['emojis'] as List<dynamic>? ?? [];

    String displayName = firstName;
    if (lastName.isNotEmpty && firstName != '[My Friend]') {
      displayName = '$firstName $lastName';
    }

    // Build location string with first 2 cities and their emojis
    String locationText = '';
    if (cities.isNotEmpty) {
      final displayCities = cities.take(2).toList();
      final displayEmojis = emojis.take(2).toList();

      List<String> cityEmojiPairs = [];
      for (int i = 0; i < displayCities.length; i++) {
        final city = displayCities[i].toString();
        final emoji =
            i < displayEmojis.length ? displayEmojis[i].toString() : '';
        cityEmojiPairs.add('$emoji $city'.trim());
      }
      locationText = cityEmojiPairs.join(', ');
    }

    return FriendCardWithRelation(
      profile: profile,
      displayName: displayName,
      username: username,
      friendId: friendId,
      locationText: locationText,
      isViewingOwnFriends: widget.isViewingOwnFriends,
      onRemoveFriend: _removeFriend,
    );
  }
}

class FriendCardWithRelation extends StatefulWidget {
  final Map<String, dynamic> profile;
  final String displayName;
  final String username;
  final String friendId;
  final String locationText;
  final bool isViewingOwnFriends;
  final Function(String) onRemoveFriend;

  const FriendCardWithRelation({
    super.key,
    required this.profile,
    required this.displayName,
    required this.username,
    required this.friendId,
    required this.locationText,
    required this.isViewingOwnFriends,
    required this.onRemoveFriend,
  });

  @override
  State<FriendCardWithRelation> createState() => _FriendCardWithRelationState();
}

class _FriendCardWithRelationState extends State<FriendCardWithRelation> {
  String _relationshipStatus = 'My friend';
  int _mutualFriendsCount = 0;
  bool _isLoadingRelation = false;
  bool _requestSent = false;
  bool _isSendingRequest = false;

  @override
  void initState() {
    super.initState();
    // Only load detailed relationship info if not viewing own friends
    if (!widget.isViewingOwnFriends) {
      _loadRelationshipInfo();
    }
  }

  Future<void> _loadRelationshipInfo() async {
    try {
      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser == null) return;

      setState(() {
        _isLoadingRelation = true;
      });

      final detailedRelation = await RelationsService.getDetailedRelationship(
        currentUser.id,
        widget.friendId,
      );

      final displayRelation = await RelationsService.getDisplayRelation(
        currentUser.id,
        widget.friendId,
      );

      if (mounted) {
        setState(() {
          _relationshipStatus = displayRelation;
          _mutualFriendsCount = detailedRelation['mutual_friends_count'] ?? 0;
          _isLoadingRelation = false;
        });
      }
    } catch (e) {
      AppLogger.error('Error loading relationship info: $e');
      if (mounted) {
        setState(() {
          _relationshipStatus = 'Unknown';
          _isLoadingRelation = false;
        });
      }
    }
  }

  Future<void> _sendFriendRequest() async {
    if (_isSendingRequest || _requestSent) return;
    setState(() => _isSendingRequest = true);
    try {
      final success = await FriendsService.sendFriendRequest(widget.friendId);
      if (mounted) {
        setState(() {
          _requestSent = success;
          _isSendingRequest = false;
        });
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Friend request sent!'),
              backgroundColor: Color(0xFF4CAF50),
              duration: Duration(seconds: 2),
            ),
          );
        }
      }
    } catch (e) {
      AppLogger.error('Error sending friend request: $e');
      if (mounted) setState(() => _isSendingRequest = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // Check if this is the current user's own profile
        final currentUser = Supabase.instance.client.auth.currentUser;
        if (currentUser != null && currentUser.id == widget.friendId) {
          // Don't navigate to others profile for own profile
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'This is your own profile. Use the Profile tab to view it.',
              ),
              backgroundColor: Color(0xFF2196F3),
            ),
          );
          return;
        }

        // Navigate to others profile screen
        Navigator.push(
          context,
          AppAnimations.fadeSlideTransition(
            OthersProfileScreen(friendData: widget.profile),
            begin: const Offset(0.3, 0.0),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        decoration: BoxDecoration(color: const Color(0xFF3F3F4A)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.displayName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: UIUtils.responsiveFontSize(16),
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      UIUtils.verticalSpace(2),
                      if (widget.username.isNotEmpty)
                        Text(
                          '@${widget.username}',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: UIUtils.responsiveFontSize(14),
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      // Show mutual friends count if not viewing own friends and not "Myself" or "My friend"
                      if (!widget.isViewingOwnFriends &&
                          _mutualFriendsCount > 0 &&
                          _relationshipStatus != 'Myself' &&
                          _relationshipStatus != 'My friend')
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            '$_mutualFriendsCount mutual friend${_mutualFriendsCount == 1 ? '' : 's'}',
                            style: TextStyle(
                              color: Colors.orange,
                              fontSize: UIUtils.responsiveFontSize(12),
                              fontFamily: 'Nunito',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                // Show unfriend button (own circle) or add-friend button (others' circle)
                if (widget.isViewingOwnFriends)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF8E7CC3),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: InkWell(
                      onTap: () => widget.onRemoveFriend(widget.friendId),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 16,
                          ),
                          UIUtils.horizontalSpace4,
                          Text(
                            'Unfriend',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: UIUtils.responsiveFontSize(12),
                              fontFamily: 'Nunito',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (_isLoadingRelation)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                    ),
                  )
                else if (_relationshipStatus != 'My friend' &&
                    _relationshipStatus != 'Myself')
                  GestureDetector(
                    onTap: _sendFriendRequest,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _requestSent
                            ? Colors.grey.shade700
                            : const Color(0xFFE5B73B),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: _isSendingRequest
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _requestSent
                                      ? Icons.check
                                      : Icons.person_add_outlined,
                                  color: Colors.black,
                                  size: 14,
                                ),
                                UIUtils.horizontalSpace4,
                                Text(
                                  _requestSent ? 'Sent' : 'Add friend',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: UIUtils.responsiveFontSize(12),
                                    fontFamily: 'Nunito',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
              ],
            ),
            UIUtils.verticalSpace4,
            if (widget.locationText.isNotEmpty)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.locationText,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: UIUtils.responsiveFontSize(14),
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

}
