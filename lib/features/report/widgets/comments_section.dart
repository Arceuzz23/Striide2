import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/core.dart';
import 'comment_likes_screen.dart';
import 'reply_likes_screen.dart';
import '../../profile/screens/others_profile_screen.dart';

class CommentsSection extends StatefulWidget {
  final String reportId;

  const CommentsSection({super.key, required this.reportId});

  @override
  State<CommentsSection> createState() => _CommentsSectionState();
}

class _CommentsSectionState extends State<CommentsSection>
    with TickerProviderStateMixin {
  List<Map<String, dynamic>> _comments = [];
  Map<String, List<Map<String, dynamic>>> _replies = {}; // commentId -> replies
  Map<String, int> _visibleRepliesCount = {}; // commentId -> visible count
  Map<String, bool> _repliesExpanded = {}; // commentId -> is expanded
  bool _isLoading = true;
  bool _isSubmitting = false;
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _textFieldFocusNode = FocusNode();

  // Reply functionality
  String? _replyingToCommentId;
  String? _replyingToUserName;
  bool _isSubmittingReply = false;

  // Animation controllers
  late AnimationController _listAnimationController;
  List<AnimationController> _itemAnimationControllers = [];

  @override
  void initState() {
    super.initState();
    _listAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _loadComments();
  }

  @override
  void dispose() {
    _commentController.dispose();
    _textFieldFocusNode.dispose();
    _listAnimationController.dispose();
    for (final controller in _itemAnimationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _initializeItemAnimations() {
    // Dispose existing controllers
    for (final controller in _itemAnimationControllers) {
      controller.dispose();
    }

    // Create new controllers for each comment
    _itemAnimationControllers = List.generate(
      _comments.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 300 + (index * 100)),
        vsync: this,
      ),
    );

    // Start animations with stagger
    for (int i = 0; i < _itemAnimationControllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 150), () {
        if (mounted) {
          _itemAnimationControllers[i].forward();
        }
      });
    }
  }

  Future<void> _loadComments() async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) return;

      // Load comments from database
      final commentsResponse = await supabase
          .from('report_comments')
          .select('*')
          .eq('report_id', widget.reportId)
          .order('created_at', ascending: true);

      if (commentsResponse.isEmpty) {
        if (mounted) {
          setState(() {
            _comments = [];
            _isLoading = false;
          });
          _listAnimationController.forward();
        }
        return;
      }

      // Extract unique user IDs and comment IDs for batch processing
      final userIds = <String>{};
      final commentIds = <String>[];
      
      for (final comment in commentsResponse) {
        userIds.add(comment['user_id'] as String);
        commentIds.add(comment['id'].toString());
      }

      // Batch fetch all required data in parallel
      final futures = await Future.wait([
        // Batch fetch all profiles
        supabase
            .from('profiles')
            .select('user_id, first_name, last_name')
            .inFilter('user_id', userIds.toList()),
        // Batch fetch all comment likes
        supabase
            .from('comment_likes')
            .select('comment_id, user_id')
            .inFilter('comment_id', commentIds),
        // Load replies in parallel
        _loadReplies(commentIds),
      ]);

      final profilesResponse = futures[0] as List<dynamic>;
      final likesResponse = futures[1] as List<dynamic>;

      // Create lookup maps for faster access
      final profilesMap = <String, Map<String, dynamic>>{};
      for (final profile in profilesResponse) {
        profilesMap[profile['user_id']] = profile;
      }

      final likesMap = <String, List<String>>{};
      final userLikesSet = <String>{};
      for (final like in likesResponse) {
        final commentId = like['comment_id'].toString();
        final userId = like['user_id'] as String;
        
        likesMap.putIfAbsent(commentId, () => []).add(userId);
        if (userId == currentUser.id) {
          userLikesSet.add(commentId);
        }
      }

      // Process comments with cached data
      final commentsWithProfiles = <Map<String, dynamic>>[];

      for (final comment in commentsResponse) {
        final userId = comment['user_id'] as String;
        final commentId = comment['id'].toString();

        try {
          // Get display name from cached profiles
          String displayName = 'Unknown User';
          final profile = profilesMap[userId];
          if (profile != null) {
            final firstName = profile['first_name'] ?? '';
            final lastName = profile['last_name'] ?? '';
            displayName = '$firstName $lastName'.trim();
            if (displayName.isEmpty) {
              displayName = 'Unknown User';
            }
          }

          // Get relationship status (this is still individual but faster than before)
          final relationship = await RelationsService.getDisplayRelation(
            currentUser.id,
            userId,
          );

          // Get likes data from cached results
          final commentLikes = likesMap[commentId] ?? [];
          final isLikedByUser = userLikesSet.contains(commentId);

          commentsWithProfiles.add({
            ...comment,
            'display_name': displayName,
            'relationship': relationship,
            'likes_count': commentLikes.length,
            'is_liked_by_user': isLikedByUser,
          });
        } catch (e) {
          AppLogger.warning(
            'Failed to process comment for user $userId: $e',
          );
          commentsWithProfiles.add({
            ...comment,
            'display_name': 'Unknown User',
            'relationship': 'Unknown',
            'likes_count': 0,
            'is_liked_by_user': false,
          });
        }
      }

      if (mounted) {
        setState(() {
          _comments = commentsWithProfiles;
          _isLoading = false;
        });
        _initializeItemAnimations();
        _listAnimationController.forward();
      }
    } catch (e) {
      AppLogger.error('Error loading comments: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadReplies(List<String> commentIds) async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null || commentIds.isEmpty) return;

      // Load all replies for these comments
      final repliesResponse = await supabase
          .from('comment_replies')
          .select('*')
          .inFilter('comment_id', commentIds)
          .order('created_at', ascending: true);

      if (repliesResponse.isEmpty) {
        // Initialize empty state for comments
        final visibleCount = <String, int>{};
        final expandedState = <String, bool>{};
        for (final commentId in commentIds) {
          visibleCount[commentId] = 0;
          expandedState[commentId] = false;
        }

        if (mounted) {
          setState(() {
            _replies = {};
            _visibleRepliesCount = visibleCount;
            _repliesExpanded = expandedState;
          });
        }
        return;
      }

      // Extract unique user IDs and reply IDs for batch processing
      final userIds = <String>{};
      final replyIds = <String>[];
      
      for (final reply in repliesResponse) {
        userIds.add(reply['user_id'] as String);
        replyIds.add(reply['id'].toString());
      }

      // Batch fetch all required data in parallel
      final futures = await Future.wait([
        // Batch fetch all profiles
        supabase
            .from('profiles')
            .select('user_id, first_name, last_name')
            .inFilter('user_id', userIds.toList()),
        // Batch fetch all reply likes
        supabase
            .from('reply_likes')
            .select('reply_id, user_id')
            .inFilter('reply_id', replyIds),
      ]);

      final profilesResponse = futures[0] as List<dynamic>;
      final likesResponse = futures[1] as List<dynamic>;

      // Create lookup maps for faster access
      final profilesMap = <String, Map<String, dynamic>>{};
      for (final profile in profilesResponse) {
        profilesMap[profile['user_id']] = profile;
      }

      final likesMap = <String, List<String>>{};
      final userLikesSet = <String>{};
      for (final like in likesResponse) {
        final replyId = like['reply_id'].toString();
        final userId = like['user_id'] as String;
        
        likesMap.putIfAbsent(replyId, () => []).add(userId);
        if (userId == currentUser.id) {
          userLikesSet.add(replyId);
        }
      }

      // Process replies with cached data
      final repliesMap = <String, List<Map<String, dynamic>>>{};

      for (final reply in repliesResponse) {
        final commentId = reply['comment_id'] as String;
        final userId = reply['user_id'] as String;
        final replyId = reply['id'].toString();

        try {
          // Get display name from cached profiles
          String displayName = 'Unknown User';
          final profile = profilesMap[userId];
          if (profile != null) {
            final firstName = profile['first_name'] ?? '';
            final lastName = profile['last_name'] ?? '';
            displayName = '$firstName $lastName'.trim();
            if (displayName.isEmpty) {
              displayName = 'Unknown User';
            }
          }

          // Get relationship status (still individual but faster)
          final relationship = await RelationsService.getDisplayRelation(
            currentUser.id,
            userId,
          );

          // Get likes data from cached results
          final replyLikes = likesMap[replyId] ?? [];
          final isLikedByUser = userLikesSet.contains(replyId);

          final replyWithProfile = {
            ...reply,
            'display_name': displayName,
            'relationship': relationship,
            'likes_count': replyLikes.length,
            'is_liked_by_user': isLikedByUser,
          };

          if (!repliesMap.containsKey(commentId)) {
            repliesMap[commentId] = [];
          }
          repliesMap[commentId]!.add(replyWithProfile);
        } catch (e) {
          AppLogger.warning(
            'Failed to process reply for user $userId: $e',
          );
        }
      }

      // Initialize visible replies count and expanded state for each comment
      final visibleCount = <String, int>{};
      final expandedState = <String, bool>{};
      for (final commentId in commentIds) {
        visibleCount[commentId] = 0; // Initially show no replies
        expandedState[commentId] = false; // Initially collapsed
      }

      if (mounted) {
        setState(() {
          _replies = repliesMap;
          _visibleRepliesCount = visibleCount;
          _repliesExpanded = expandedState;
        });
      }
    } catch (e) {
      AppLogger.error('Error loading replies: $e');
    }
  }

  Future<void> _addComment() async {
    if (_commentController.text.trim().isEmpty || _isSubmitting) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      await supabase.from('report_comments').insert({
        'report_id': widget.reportId,
        'user_id': currentUser.id,
        'comment_text': _commentController.text.trim(),
      });

      _commentController.clear();
      await _loadComments(); // Reload comments

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Comment added successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      AppLogger.error('Error adding comment: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to add comment: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Future<void> _addReply(String commentId) async {
    if (_commentController.text.trim().isEmpty || _isSubmittingReply) return;

    setState(() {
      _isSubmittingReply = true;
    });

    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      await supabase.from('comment_replies').insert({
        'comment_id': commentId,
        'user_id': currentUser.id,
        'reply_text': _commentController.text.trim(),
      });

      _commentController.clear();
      _cancelReply();

      await _loadComments(); // Reload comments and replies

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Reply added successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      AppLogger.error('Error adding reply: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to add reply: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmittingReply = false;
        });
      }
    }
  }

  Future<void> _toggleLike(String commentId) async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) return;

      // Find the comment in our local state
      final commentIndex = _comments.indexWhere((c) => c['id'] == commentId);
      if (commentIndex == -1) return;

      final comment = _comments[commentIndex];
      final currentLikesCount = comment['likes_count'] ?? 0;
      final isCurrentlyLiked = comment['is_liked_by_user'] ?? false;

      // Optimistically update the UI first
      setState(() {
        _comments[commentIndex] = {
          ..._comments[commentIndex],
          'is_liked_by_user': !isCurrentlyLiked,
          'likes_count': isCurrentlyLiked ? currentLikesCount - 1 : currentLikesCount + 1,
        };
      });

      // Then perform the database operation
      if (isCurrentlyLiked) {
        // Unlike
        await supabase
            .from('comment_likes')
            .delete()
            .eq('comment_id', commentId)
            .eq('user_id', currentUser.id);
      } else {
        // Like
        await supabase.from('comment_likes').insert({
          'comment_id': commentId,
          'user_id': currentUser.id,
        });
      }

    } catch (e) {
      AppLogger.error('Error toggling like: $e');
      
      // Revert the optimistic update on error
      final commentIndex = _comments.indexWhere((c) => c['id'] == commentId);
      if (commentIndex != -1) {
        final comment = _comments[commentIndex];
        final currentLikesCount = comment['likes_count'] ?? 0;
        final isCurrentlyLiked = comment['is_liked_by_user'] ?? false;
        
        setState(() {
          _comments[commentIndex] = {
            ..._comments[commentIndex],
            'is_liked_by_user': !isCurrentlyLiked,
            'likes_count': isCurrentlyLiked ? currentLikesCount - 1 : currentLikesCount + 1,
          };
        });
      }
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to update like. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showLikes(String commentId) {
    CommentLikesScreen.show(context, commentId);
  }

  Future<void> _navigateToUserProfile(String? userId) async {
    if (userId == null || userId.isEmpty) {
      AppLogger.info('Cannot navigate to profile: no userId provided');
      return;
    }

    // Check if this is the current user's own profile
    final currentUser = Supabase.instance.client.auth.currentUser;
    if (currentUser != null && currentUser.id == userId) {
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

    try {
      AppLogger.info('Fetching profile data for user: $userId');

      // Fetch the user's profile data from database
      final supabase = Supabase.instance.client;
      final profileResponse = await supabase
          .from('profiles')
          .select('*')
          .eq('user_id', userId)
          .maybeSingle();

      if (profileResponse == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('User profile not found'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      AppLogger.success('Successfully fetched profile data');

      // Navigate to OthersProfileScreen with the profile data
      if (mounted) {
        Navigator.push(
          context,
          AppAnimations.fadeSlideTransition(
            OthersProfileScreen(friendData: profileResponse),
            begin: const Offset(0.3, 0.0),
          ),
        );
      }
    } catch (e) {
      AppLogger.error('Error navigating to user profile: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load user profile: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _toggleReplyLike(String commentId, String replyId) async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) return;

      // Find the reply in our local state
      final commentReplies = _replies[commentId] ?? [];
      final replyIndex = commentReplies.indexWhere((r) => r['id'] == replyId);
      if (replyIndex == -1) return;

      final reply = commentReplies[replyIndex];
      final currentLikesCount = reply['likes_count'] ?? 0;
      final isCurrentlyLiked = reply['is_liked_by_user'] ?? false;

      // Optimistically update the UI first
      setState(() {
        _replies[commentId]![replyIndex] = {
          ..._replies[commentId]![replyIndex],
          'is_liked_by_user': !isCurrentlyLiked,
          'likes_count': isCurrentlyLiked ? currentLikesCount - 1 : currentLikesCount + 1,
        };
      });

      // Then perform the database operation
      if (isCurrentlyLiked) {
        // Unlike
        await supabase
            .from('reply_likes')
            .delete()
            .eq('reply_id', replyId)
            .eq('user_id', currentUser.id);
      } else {
        // Like
        await supabase.from('reply_likes').insert({
          'reply_id': replyId,
          'user_id': currentUser.id,
        });
      }

    } catch (e) {
      AppLogger.error('Error toggling reply like: $e');
      
      // Revert the optimistic update on error
      final commentReplies = _replies[commentId] ?? [];
      final replyIndex = commentReplies.indexWhere((r) => r['id'] == replyId);
      if (replyIndex != -1) {
        final reply = commentReplies[replyIndex];
        final currentLikesCount = reply['likes_count'] ?? 0;
        final isCurrentlyLiked = reply['is_liked_by_user'] ?? false;
        
        setState(() {
          _replies[commentId]![replyIndex] = {
            ..._replies[commentId]![replyIndex],
            'is_liked_by_user': !isCurrentlyLiked,
            'likes_count': isCurrentlyLiked ? currentLikesCount - 1 : currentLikesCount + 1,
          };
        });
      }
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to update like. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showReplyLikes(String replyId) {
    ReplyLikesScreen.show(context, replyId);
  }

  void _startReplyToComment(String commentId, String userName) {
    setState(() {
      _replyingToCommentId = commentId;
      _replyingToUserName = userName;
    });

    // Focus on the text field properly
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _textFieldFocusNode.requestFocus();
      }
    });
  }

  void _cancelReply() {
    setState(() {
      _replyingToCommentId = null;
      _replyingToUserName = null;
    });
    _commentController.clear();
    _textFieldFocusNode.unfocus();
  }

  void _showDeleteCommentDialog(Map<String, dynamic> comment) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3F3F4A),
          title: const Text(
            'Delete Comment',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Are you sure you want to delete this comment?',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Color(0xFF9E9E9E)),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _deleteComment(comment['id'].toString());
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteComment(String commentId) async {
    try {
      final supabase = Supabase.instance.client;
      
      // Delete the comment
      await supabase
          .from('report_comments')
          .delete()
          .eq('id', commentId);

      // Reload comments to refresh the UI
      await _loadComments();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Comment deleted successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      AppLogger.error('Error deleting comment: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to delete comment: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _getTimeElapsed(String? createdAt) {
    if (createdAt == null) return '';
    
    try {
      final createdDate = DateTime.parse(createdAt);
      final now = DateTime.now();
      final difference = now.difference(createdDate);

      if (difference.inDays > 0) {
        return '${difference.inDays}d';
      } else if (difference.inHours > 0) {
        return '${difference.inHours}h';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes}m';
      } else {
        return 'now';
      }
    } catch (e) {
      return '';
    }
  }

  void _toggleReplies(String commentId) {
    setState(() {
      final isExpanded = _repliesExpanded[commentId] ?? false;
      if (!isExpanded) {
        // Show first 10 replies
        _repliesExpanded[commentId] = true;
        _visibleRepliesCount[commentId] = 10;
      } else {
        // Hide replies
        _repliesExpanded[commentId] = false;
        _visibleRepliesCount[commentId] = 0;
      }
    });
  }

  void _showMoreReplies(String commentId) {
    setState(() {
      final currentCount = _visibleRepliesCount[commentId] ?? 10;
      _visibleRepliesCount[commentId] = currentCount + 10;
    });
  }

  bool _hasMoreReplies(String commentId) {
    final totalReplies = _replies[commentId]?.length ?? 0;
    final visibleCount = _visibleRepliesCount[commentId] ?? 0;
    final isExpanded = _repliesExpanded[commentId] ?? false;
    return isExpanded && totalReplies > visibleCount;
  }

  bool _hasReplies(String commentId) {
    final totalReplies = _replies[commentId]?.length ?? 0;
    return totalReplies > 0;
  }

  bool _areRepliesExpanded(String commentId) {
    return _repliesExpanded[commentId] ?? false;
  }

  List<Map<String, dynamic>> _getVisibleReplies(String commentId) {
    final allReplies = _replies[commentId] ?? [];
    final visibleCount = _visibleRepliesCount[commentId] ?? 0;
    return allReplies.take(visibleCount).toList();
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final isKeyboardVisible = keyboardHeight > 0;

    return GestureDetector(
      onTap: () {
        // Dismiss keyboard when tapping outside
        FocusScope.of(context).unfocus();
      },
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
            UIUtils.verticalSpace12,
            // Handle bar
            Container(
              height: UIUtils.spacing4,
              width: 60 * UIUtils.widthMultiplier,
              decoration: BoxDecoration(
                color: const Color(0xFF4A4A4A),
                borderRadius: BorderRadius.circular(
                  2 * UIUtils.widthMultiplier,
                ),
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                children: [
                  CustomBackButton(
                    onPressed: () => Navigator.pop(context),
                    borderRadius: 100 * UIUtils.widthMultiplier,
                  ),
                  Expanded(
                    child: Text(
                      'Comments',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: UIUtils.responsiveFontSize(16),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  UIUtils.horizontalSpace36, // To balance the back button
                ],
              ),
            ),

            // Comments list
            Expanded(
              child:
                  _isLoading
                      ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFFF6B35),
                        ),
                      )
                      : _comments.isEmpty
                      ? Center(
                        child: Text(
                          'No comments yet',
                          style: TextStyle(
                            color: const Color(0xFF6B6B6B),
                            fontSize: UIUtils.responsiveFontSize(16),
                          ),
                        ),
                      )
                      : AnimatedBuilder(
                        animation: _listAnimationController,
                        builder: (context, child) {
                          return FadeTransition(
                            opacity: _listAnimationController,
                            child: ListView.builder(
                              padding: EdgeInsets.only(
                                left: 16,
                                right: 16,
                                bottom:
                                    isKeyboardVisible
                                        ? 90
                                        : 100, // Adjust for input height
                              ),
                              itemCount: _comments.length,
                              itemBuilder: (context, index) {
                                final comment = _comments[index];
                                final commentId = comment['id'].toString();
                                final visibleReplies = _getVisibleReplies(
                                  commentId,
                                );
                                final hasMoreReplies = _hasMoreReplies(
                                  commentId,
                                );

                                return _AnimatedCommentItem(
                                  index: index,
                                  animationController:
                                      index < _itemAnimationControllers.length
                                          ? _itemAnimationControllers[index]
                                          : null,
                                  child: Column(
                                    children: [
                                      _CommentItem(
                                        comment: comment,
                                        onLike: () => _toggleLike(commentId),
                                        onViewLikes:
                                            () => _showLikes(commentId),
                                        onReply:
                                            () => _startReplyToComment(
                                              commentId,
                                              comment['display_name'] ??
                                                  'Unknown User',
                                            ),
                                        onDelete: () => _showDeleteCommentDialog(comment),
                                        isReplyingTo:
                                            _replyingToCommentId == commentId,
                                        timeElapsed: _getTimeElapsed(comment['created_at']),
                                        hasReplies: _hasReplies(commentId),
                                        repliesExpanded: _areRepliesExpanded(commentId),
                                        repliesCount: _replies[commentId]?.length ?? 0,
                                        onToggleReplies: () => _toggleReplies(commentId),
                                        onNavigateToProfile: _navigateToUserProfile,
                                      ),

                                      // Show visible replies when expanded
                                      if (_areRepliesExpanded(commentId) && visibleReplies.isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 24,
                                            top: 8,
                                          ),
                                          child: Column(
                                            children: [
                                              ...visibleReplies.map(
                                                (reply) => _ReplyItem(
                                                  reply: reply,
                                                  timeElapsed: _getTimeElapsed(reply['created_at']),
                                                  onNavigateToProfile: _navigateToUserProfile,
                                                  onLike: () => _toggleReplyLike(commentId, reply['id']),
                                                  onViewLikes: () => _showReplyLikes(reply['id']),
                                                ),
                                              ),
                                              
                                              // Show "Load more" button if there are more replies
                                              if (hasMoreReplies)
                                                Padding(
                                                  padding: const EdgeInsets.only(
                                                    top: 8,
                                                    bottom: 8,
                                                  ),
                                                  child: GestureDetector(
                                                    onTap: () => _showMoreReplies(commentId),
                                                    child: Text(
                                                      'Load more',
                                                      style: TextStyle(
                                                        color: const Color(0xFFFF6B35),
                                                        fontSize: UIUtils.responsiveFontSize(12),
                                                        fontWeight: FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
            ),

            // Comment/Reply input - Positioned above keyboard
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              transform:
                  isKeyboardVisible
                      ? Matrix4.translationValues(0, -keyboardHeight, 0)
                      : Matrix4.identity(),
              child: Container(
                padding: EdgeInsets.all(UIUtils.spacing16),
                decoration: const BoxDecoration(
                  color: Color(0xFF292732),
                  border: Border(
                    top: BorderSide(color: Color(0xFF3A3A3A), width: 1),
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Reply context (when replying)
                      if (_replyingToCommentId != null)
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: UIUtils.spacing12,
                            vertical: UIUtils.spacing8,
                          ),
                          margin: EdgeInsets.only(bottom: UIUtils.spacing8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3A3A3A),
                            borderRadius: BorderRadius.circular(
                              UIUtils.spacing8,
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Replying to $_replyingToUserName',
                                  style: TextStyle(
                                    color: const Color(0xFFFF6B35),
                                    fontSize: UIUtils.responsiveFontSize(12),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: _cancelReply,
                                child: Icon(
                                  Icons.close,
                                  color: const Color(0xFF9E9E9E),
                                  size: UIUtils.spacing16,
                                ),
                              ),
                            ],
                          ),
                        ),

                      // Input row
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF3A3A3A),
                                borderRadius: BorderRadius.circular(
                                  25 * UIUtils.widthMultiplier,
                                ),
                              ),
                              child: TextField(
                                controller: _commentController,
                                focusNode: _textFieldFocusNode,
                                style: const TextStyle(color: Colors.white),
                                maxLines: null,
                                textInputAction: TextInputAction.newline,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  fillColor: Colors.transparent,
                                  hintText:
                                      _replyingToCommentId != null
                                          ? 'Write a reply...'
                                          : 'Add a comment...',
                                  hintStyle: const TextStyle(
                                    color: Color(0xFF9E9E9E),
                                  ),
                                  focusedBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(25),
                                    ),
                                  ),
                                  enabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(25),
                                    ),
                                  ),
                                  errorBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(25),
                                    ),
                                  ),
                                  disabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(25),
                                    ),
                                  ),
                                  border: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(25),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          UIUtils.horizontalSpace8,
                          GestureDetector(
                            onTap:
                                (_isSubmitting || _isSubmittingReply)
                                    ? null
                                    : (_replyingToCommentId != null
                                        ? () => _addReply(_replyingToCommentId!)
                                        : _addComment),
                            child: Container(
                              width: 50 * UIUtils.widthMultiplier,
                              height: 50 * UIUtils.heightMultiplier,
                              decoration: const BoxDecoration(
                                color: Color(0xFFe3ceff),
                                shape: BoxShape.circle,
                              ),
                              child:
                                  (_isSubmitting || _isSubmittingReply)
                                      ? Center(
                                        child: SizedBox(
                                          width: UIUtils.iconSizeMedium,
                                          height: UIUtils.iconSizeMedium,
                                          child: CircularProgressIndicator(
                                            strokeWidth:
                                                2 * UIUtils.widthMultiplier,
                                            color: Colors.white,
                                          ),
                                        ),
                                      )
                                      : Icon(
                                        Icons.send_rounded,
                                        color: Colors.black,
                                        size: UIUtils.iconSizeMedium,
                                      ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedCommentItem extends StatelessWidget {
  final int index;
  final AnimationController? animationController;
  final Widget child;

  const _AnimatedCommentItem({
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
              begin: const Offset(0, 0.3),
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

class _CommentItem extends StatelessWidget {
  final Map<String, dynamic> comment;
  final VoidCallback onLike;
  final VoidCallback onViewLikes;
  final VoidCallback onReply;
  final VoidCallback? onDelete;
  final bool isReplyingTo;
  final String timeElapsed;
  final bool hasReplies;
  final bool repliesExpanded;
  final int repliesCount;
  final VoidCallback? onToggleReplies;
  final Function(String?)? onNavigateToProfile;

  const _CommentItem({
    required this.comment,
    required this.onLike,
    required this.onViewLikes,
    required this.onReply,
    required this.isReplyingTo,
    required this.timeElapsed,
    this.onDelete,
    this.hasReplies = false,
    this.repliesExpanded = false,
    this.repliesCount = 0,
    this.onToggleReplies,
    this.onNavigateToProfile,
  });

  @override
  Widget build(BuildContext context) {
    final likesCount = comment['likes_count'] ?? 0;
    final isLikedByUser = comment['is_liked_by_user'] ?? false;
    final currentUser = Supabase.instance.client.auth.currentUser;
    final isUserComment = currentUser?.id == comment['user_id'];

    return GestureDetector(
      onLongPress: isUserComment && onDelete != null ? onDelete : null,
      child: Container(
        margin: EdgeInsets.only(bottom: UIUtils.spacing20),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User info
          Row(
            children: [
              GestureDetector(
                onTap: () => onNavigateToProfile?.call(comment['user_id']),
                child: Text(
                  comment['display_name'] ?? 'Unknown User',
                  style: TextStyle(
                    color: const Color(0xFFe3ceff),
                    fontSize: UIUtils.responsiveFontSize(14),
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                    decorationColor: const Color(0xFFe3ceff).withOpacity(0.7),
                  ),
                ),
              ),
              UIUtils.horizontalSpace8,
              Text(
                comment['relationship'] ?? '',
                style: TextStyle(
                  color: const Color(0xFF9E9E9E),
                  fontSize: UIUtils.responsiveFontSize(10),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          UIUtils.verticalSpace8,

          // Comment text + Like button
          Row(
            children: [
              Expanded(
                child: Text(
                  comment['comment_text'] ?? '',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: UIUtils.responsiveFontSize(12),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              // Agree button
              GestureDetector(
                onTap: onLike,
                child: Row(
                  children: [
                    Icon(
                      isLikedByUser
                          ? Icons.thumb_up_alt
                          : Icons.thumb_up_alt_outlined,
                      color: isLikedByUser
                          ? const Color(0xFFFF6B35)
                          : const Color(0xFF9E9E9E),
                      size: UIUtils.responsiveFontSize(20),
                    ),
                    UIUtils.horizontalSpace4,
                    GestureDetector(
                      onTap: onViewLikes,
                      child: Text(
                        likesCount.toString().padLeft(2, '0'),
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          decorationColor: const Color(0xFF9E9E9E),
                          color: const Color(0xFF9E9E9E),
                          fontSize: UIUtils.responsiveFontSize(14),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          UIUtils.verticalSpace12,

          // Actions row
          Row(
            children: [
              GestureDetector(
                onTap: onReply,
                child: Text(
                  'Reply',
                  style: TextStyle(
                    color:
                        isReplyingTo
                            ? const Color(0xFFFF6B35)
                            : const Color(0xFF9E9E9E),
                    fontSize: UIUtils.responsiveFontSize(10),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              
              if (hasReplies) ...[
                UIUtils.horizontalSpace16,
                GestureDetector(
                  onTap: onToggleReplies,
                  child: Text(
                    repliesExpanded
                        ? 'Hide replies ($repliesCount)'
                        : 'View replies ($repliesCount)',
                    style: TextStyle(
                      color: const Color(0xFF9E9E9E),
                      fontSize: UIUtils.responsiveFontSize(10),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],

              const Spacer(),
              
              Text(
                timeElapsed,
                style: TextStyle(
                  color: const Color(0xFF9E9E9E),
                  fontSize: UIUtils.responsiveFontSize(9),
                  fontWeight: FontWeight.w400,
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

class _ReplyItem extends StatelessWidget {
  final Map<String, dynamic> reply;
  final String timeElapsed;
  final Function(String?)? onNavigateToProfile;
  final VoidCallback? onLike;
  final VoidCallback? onViewLikes;

  const _ReplyItem({
    required this.reply,
    required this.timeElapsed,
    this.onNavigateToProfile,
    this.onLike,
    this.onViewLikes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: UIUtils.spacing12),
      padding: EdgeInsets.all(UIUtils.spacing12),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2831),
        borderRadius: BorderRadius.circular(UIUtils.spacing8),
        border: Border.all(color: const Color(0xFF3A3A3A), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User info
          Row(
            children: [
              GestureDetector(
                onTap: () => onNavigateToProfile?.call(reply['user_id']),
                child: Text(
                  reply['display_name'] ?? 'Unknown User',
                  style: TextStyle(
                    color: const Color(0xFFe3ceff),
                    fontSize: UIUtils.responsiveFontSize(12),
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: const Color(0xFFe3ceff).withOpacity(0.7),
                  ),
                ),
              ),
              UIUtils.horizontalSpace(6),
              Text(
                reply['relationship'] ?? '',
                style: TextStyle(
                  color: const Color(0xFF9E9E9E),
                  fontSize: UIUtils.responsiveFontSize(9),
                  fontWeight: FontWeight.w400,
                ),
              ),

            ],
          ),

          UIUtils.verticalSpace(6),

          // Reply text + Like button
          Row(
            children: [
              Expanded(
                child: Text(
                  reply['reply_text'] ?? '',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: UIUtils.responsiveFontSize(13),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              // Like button
              if (onLike != null)
                GestureDetector(
                  onTap: onLike,
                  child: Row(
                    children: [
                      Icon(
                        (reply['is_liked_by_user'] ?? false)
                            ? Icons.thumb_up_alt
                            : Icons.thumb_up_alt_outlined,
                        color: const Color(0xFF9E9E9E),
                        size: UIUtils.iconSizeSmall,
                      ),
                      UIUtils.horizontalSpace4,
                      GestureDetector(
                        onTap: onViewLikes,
                        child: Text(
                          ((reply['likes_count'] ?? 0).toString().padLeft(2, '0')),
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: const Color(0xFF9E9E9E),
                            color: const Color(0xFF9E9E9E),
                            fontSize: UIUtils.responsiveFontSize(11),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          
          UIUtils.verticalSpace(4),
          
          // Time elapsed
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              timeElapsed,
              style: TextStyle(
                color: const Color(0xFF9E9E9E),
                fontSize: UIUtils.responsiveFontSize(9),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
