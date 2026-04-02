import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/core.dart';

class CommentLikesScreen {
  static void show(BuildContext context, String commentId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _CommentLikesModal(commentId: commentId),
    );
  }
}

class _CommentLikesModal extends StatefulWidget {
  final String commentId;

  const _CommentLikesModal({required this.commentId});

  @override
  State<_CommentLikesModal> createState() => _CommentLikesModalState();
}

class _CommentLikesModalState extends State<_CommentLikesModal>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _listAnimationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;
  List<AnimationController> _itemAnimationControllers = [];

  List<Map<String, dynamic>> _likers = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: UIUtils.mediumDuration,
      vsync: this,
    );

    _listAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
    _loadLikers();
  }

  void _initializeItemAnimations() {
    // Dispose existing controllers
    for (final controller in _itemAnimationControllers) {
      controller.dispose();
    }

    // Create new controllers for each liker
    _itemAnimationControllers = List.generate(
      _likers.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 400 + (index * 80)),
        vsync: this,
      ),
    );

    // Start list animation first
    _listAnimationController.forward();

    // Start item animations with stagger
    for (int i = 0; i < _itemAnimationControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 200 + (i * 120)), () {
        if (mounted) {
          _itemAnimationControllers[i].forward();
        }
      });
    }
  }

  Future<void> _loadLikers() async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Get users who liked this comment
      final response = await supabase
          .from('comment_likes')
          .select('user_id, created_at')
          .eq('comment_id', widget.commentId)
          .order('created_at', ascending: true);

      AppLogger.info(
        'Found ${response.length} likes for comment ${widget.commentId}',
      );

      if (response.isEmpty) {
        if (mounted) {
          setState(() {
            _likers = [];
            _isLoading = false;
          });
          _listAnimationController.forward();
        }
        return;
      }

      // Extract user IDs from likes
      final userIds =
          response.map((like) => like['user_id'] as String).toList();

      // Batch fetch all profiles at once (following FriendsService pattern)
      final profiles = await supabase
          .from('profiles')
          .select(
            'user_id, first_name, last_name, username, bio, occupation, cities, emojis',
          )
          .inFilter('user_id', userIds);

      AppLogger.info('Fetched ${profiles.length} profiles for likers');

      // Create a map for easier lookup
      final profileMap = <String, Map<String, dynamic>>{};
      for (final profile in profiles) {
        profileMap[profile['user_id']] = profile;
      }

      // Check friend invites in batch (using correct table name from schema)
      final pendingInvites = await supabase
          .from('friend_invites')
          .select('invited_id')
          .eq('inviter_id', currentUser.id)
          .eq('status', 'pending')
          .inFilter('invited_id', userIds);

      final pendingUserIds =
          pendingInvites.map((req) => req['invited_id'] as String).toSet();

      // Process each liker with their profile data
      final likersWithProfiles = <Map<String, dynamic>>[];

      for (final like in response) {
        final userId = like['user_id'] as String;
        final profile = profileMap[userId];

        // Determine display name using the same pattern as other services
        String displayName = 'User';
        if (profile != null) {
          final firstName = profile['first_name']?.toString() ?? '';
          final lastName = profile['last_name']?.toString() ?? '';
          final fullName = '$firstName $lastName'.trim();

          if (fullName.isNotEmpty && fullName != ' ') {
            displayName = fullName;
          } else if (profile['username']?.toString().trim().isNotEmpty ==
              true) {
            displayName = profile['username'].toString().trim();
          }
        }

        // Get relationship using RelationsService
        String relationship = 'Unknown connection';
        try {
          relationship = await RelationsService.getDisplayRelation(
            currentUser.id,
            userId,
          );
          AppLogger.info(
            'Relationship for $userId ($displayName): $relationship',
          );
        } catch (e) {
          AppLogger.warning('Failed to get relationship for $userId: $e');

          // Fallback: check if they are friends directly using the friends table
          final friendshipCheck =
              await supabase
                  .from('friends')
                  .select('id')
                  .or(
                    'and(user_id.eq.$userId,friend_id.eq.${currentUser.id}),and(user_id.eq.${currentUser.id},friend_id.eq.$userId)',
                  )
                  .maybeSingle();

          if (friendshipCheck != null) {
            relationship = 'Your friend';
          } else if (userId == currentUser.id) {
            relationship = 'You';
          } else {
            relationship = 'Unknown connection';
          }
        }

        // Check if this user is a friend or current user
        final isFriend =
            relationship.toLowerCase().contains('friend') ||
            relationship.toLowerCase() == 'you';

        final hasRequestSent = pendingUserIds.contains(userId);

        likersWithProfiles.add({
          'user_id': userId,
          'created_at': like['created_at'],
          'display_name': displayName,
          'relationship': relationship,
          'is_friend': isFriend,
          'is_current_user': userId == currentUser.id,
          'has_request_sent': hasRequestSent,
        });
      }

      if (mounted) {
        setState(() {
          _likers = likersWithProfiles;
          _isLoading = false;
        });
        _initializeItemAnimations();
      }

      AppLogger.success(
        'Successfully loaded ${likersWithProfiles.length} likers with profiles',
      );
    } catch (e) {
      AppLogger.error('Failed to load likers: $e');
      if (mounted) {
        setState(() {
          _error = 'Failed to load likes: $e';
          _isLoading = false;
        });
        _listAnimationController.forward();
      }
    }
  }

  Future<void> _sendFriendRequest(String userId) async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) return;

      // Check if invite already exists (using correct table name)
      final existingInvite =
          await supabase
              .from('friend_invites')
              .select('id')
              .eq('inviter_id', currentUser.id)
              .eq('invited_id', userId)
              .maybeSingle();

      if (existingInvite != null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Friend request already sent'),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      // Send friend invite (using correct table and column names)
      await supabase.from('friend_invites').insert({
        'inviter_id': currentUser.id,
        'invited_id': userId,
        'status': 'pending',
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Friend request sent'),
            backgroundColor: Colors.green,
          ),
        );
      }

      // Reload the data to update the UI
      await _loadLikers();
    } catch (e) {
      AppLogger.error('Error sending friend request: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send friend request: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _listAnimationController.dispose();
    for (final controller in _itemAnimationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            _slideAnimation.value * MediaQuery.of(context).size.height * 0.3,
          ),
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.82,
              decoration: const BoxDecoration(
                color: Color(0xFF292732),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0),
                ),
              ),
              child: Column(
                children: [
                  // Handle bar
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    height: 4,
                    width: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4A4A4A),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  // Header
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 20,
                    ),
                    child: Row(
                      children: [
                        CustomBackButton(
                          onPressed: () => Navigator.pop(context),
                          size: 32,
                          borderRadius: 16,
                          iconSize: 16,
                        ),
                        const Expanded(
                          child: Text(
                            'View Likes',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Nunito',
                            ),
                          ),
                        ),
                        const SizedBox(width: 32), // Balance the back button
                      ],
                    ),
                  ),

                  // Content
                  Expanded(child: _buildLikersList()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLikersList() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFFF6B35)),
      );
    }

    if (_error != null) {
      return AnimatedBuilder(
        animation: _listAnimationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: _listAnimationController,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: Color(0xFF6B6B6B),
                    size: 48,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    style: const TextStyle(
                      color: Color(0xFF6B6B6B),
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    if (_likers.isEmpty) {
      return AnimatedBuilder(
        animation: _listAnimationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: _listAnimationController,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    color: Color(0xFF6B6B6B),
                    size: 48,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No likes yet',
                    style: TextStyle(color: Color(0xFF6B6B6B), fontSize: 16),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: _likers.length,
      itemBuilder: (context, index) {
        final liker = _likers[index];
        return _AnimatedLikerItem(
          index: index,
          animationController:
              index < _itemAnimationControllers.length
                  ? _itemAnimationControllers[index]
                  : null,
          child: _LikerItem(
            username: liker['display_name'] ?? 'User',
            relationship: liker['relationship'] ?? 'Unknown connection',
            isFriend: liker['is_friend'] ?? false,
            isCurrentUser: liker['is_current_user'] ?? false,
            hasRequestSent: liker['has_request_sent'] ?? false,
            onAddFriend: () => _sendFriendRequest(liker['user_id']),
          ),
        );
      },
    );
  }
}

class _AnimatedLikerItem extends StatelessWidget {
  final int index;
  final AnimationController? animationController;
  final Widget child;

  const _AnimatedLikerItem({
    required this.index,
    required this.animationController,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (animationController == null) {
      return child;
    }

    return AnimatedBuilder(
      animation: animationController!,
      builder: (context, _) {
        return FadeTransition(
          opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(
              parent: animationController!,
              curve: Curves.easeOut,
            ),
          ),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.3, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animationController!,
                curve: Curves.easeOut,
              ),
            ),
            child: child,
          ),
        );
      },
    );
  }
}

class _LikerItem extends StatelessWidget {
  final String username;
  final String relationship;
  final bool isFriend;
  final bool isCurrentUser;
  final bool hasRequestSent;
  final VoidCallback onAddFriend;

  const _LikerItem({
    required this.username,
    required this.relationship,
    required this.isFriend,
    required this.isCurrentUser,
    required this.hasRequestSent,
    required this.onAddFriend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  username,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  relationship,
                  style: const TextStyle(
                    color: Color(0xFF9E9E9E),
                    fontSize: 12,
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          // Action button based on relationship status
          if (!isCurrentUser && !isFriend) ...[
            if (hasRequestSent)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF6B6B6B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Request sent',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            else
              GestureDetector(
                onTap: onAddFriend,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFAD7BE9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Add Friend',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
