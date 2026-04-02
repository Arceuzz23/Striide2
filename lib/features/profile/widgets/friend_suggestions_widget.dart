import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/features/profile/services/friend_suggestions_service.dart';
import 'package:striide_flutter/features/friends/services/friends_service.dart';
import 'package:striide_flutter/features/profile/screens/others_profile_screen.dart';
import 'package:striide_flutter/core/core.dart';

class FriendSuggestionsWidget extends StatefulWidget {
  const FriendSuggestionsWidget({super.key});

  @override
  State<FriendSuggestionsWidget> createState() =>
      _FriendSuggestionsWidgetState();
}

class _FriendSuggestionsWidgetState extends State<FriendSuggestionsWidget> {
  List<FriendSuggestion> _suggestions = [];
  bool _isLoading = true;
  String? _error;
  final Set<String> _processingRequests = {};

  @override
  void initState() {
    super.initState();
    _loadSuggestions();
  }

  Future<void> _loadSuggestions() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      final suggestions = await FriendSuggestionsService.getFriendSuggestions(
        limit: 5, // Show only 5 suggestions in profile screen
      );

      if (mounted) {
        setState(() {
          _suggestions = suggestions;
          _isLoading = false;
        });
      }
    } catch (error) {
      AppLogger.error('Error loading friend suggestions: $error');
      if (mounted) {
        setState(() {
          _error = error.toString();
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _navigateToUserProfile(FriendSuggestion suggestion) async {
    final userId = suggestion.profile.id;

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

  Future<void> _sendFriendRequest(FriendSuggestion suggestion) async {
    final userId = suggestion.profile.id;

    setState(() {
      _processingRequests.add(userId);
    });

    try {
      final success = await FriendsService.sendFriendRequest(userId);

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Friend request sent to ${suggestion.profile.fullName}',
              style: const TextStyle(fontFamily: 'Nunito'),
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );

        // Remove this suggestion from the list
        setState(() {
          _suggestions.removeWhere((s) => s.profile.id == userId);
        });
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to send friend request to ${suggestion.profile.fullName}',
              style: const TextStyle(fontFamily: 'Nunito'),
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (error) {
      AppLogger.error('Error sending friend request: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Error sending friend request: ${error.toString()}',
              style: const TextStyle(fontFamily: 'Nunito'),
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _processingRequests.remove(userId);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      
      padding: EdgeInsets.symmetric(horizontal: UIUtils.spacing24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Friend suggestions',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: UIUtils.responsiveFontSize(18),
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
              
            ],
          ),

          UIUtils.verticalSpace16,

          // Content
          if (_isLoading)
            _buildLoadingState()
          else if (_error != null)
            _buildErrorState()
          else if (_suggestions.isEmpty)
            _buildEmptyState()
          else
            _buildSuggestionsList(),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(UIUtils.spacing20),
        child: const CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFe3ceff)),
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Container(
      padding: EdgeInsets.all(UIUtils.spacing16),
      child: Column(
        children: [
          Icon(
            Icons.error_outline,
            color: Colors.red.shade400,
            size: UIUtils.iconSizeLarge,
          ),
          UIUtils.verticalSpace8,
          Text(
            'Failed to load suggestions',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: UIUtils.responsiveFontSize(14),
              fontFamily: 'Nunito',
            ),
          ),
          UIUtils.verticalSpace8,
          TextButton(
            onPressed: _loadSuggestions,
            child: Text(
              'Retry',
              style: TextStyle(
                color: const Color(0xFFe3ceff),
                fontFamily: 'Nunito',
                fontSize: UIUtils.responsiveFontSize(14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.all(UIUtils.spacing16),
      child: Column(
        children: [
          Icon(
            Icons.people_outline,
            color: Colors.white.withOpacity(0.5),
            size: UIUtils.iconSizeLarge,
          ),
          UIUtils.verticalSpace8,
          Text(
            'No friend suggestions available',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: UIUtils.responsiveFontSize(14),
              fontFamily: 'Nunito',
            ),
          ),
          UIUtils.verticalSpace4,
          Text(
            'Connect with more friends to see suggestions',
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: UIUtils.responsiveFontSize(12),
              fontFamily: 'Nunito',
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionsList() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF3F3F4A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children:
            _suggestions
                .map((suggestion) => _buildSuggestionCard(suggestion))
                .toList(),
      ),
    );
  }

  Widget _buildSuggestionCard(FriendSuggestion suggestion) {
    final isProcessing = _processingRequests.contains(suggestion.profile.id);

    return Container(
      margin: EdgeInsets.only(bottom: UIUtils.spacing12),
      child: Row(
        children: [
          // User info - Make this part clickable
          Expanded(
            child: GestureDetector(
              onTap: () => _navigateToUserProfile(suggestion),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // User name
                  Row(
                    children: [
                      Text(
                        suggestion.profile.fullName.isNotEmpty
                            ? suggestion.profile.fullName
                            : 'Unknown User',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: UIUtils.responsiveFontSize(16),
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  UIUtils.verticalSpace(2 * UIUtils.heightMultiplier), // ~2
                  // Username
                  if (suggestion.profile.username?.isNotEmpty == true)
                    Text(
                      '@${suggestion.profile.username!}',
                      style: TextStyle(
                        fontSize: UIUtils.responsiveFontSize(14),
                        color: Colors.white.withOpacity(0.7),
                        fontFamily: "Nunito",
                      ),
                    ),

                  UIUtils.verticalSpace4,

                  // Location or connection info
                  Row(
                    children: [
                      Icon(
                        _getIconForSuggestionType(suggestion.type),
                        size: UIUtils.spacing16,
                        color: Colors.white.withOpacity(0.6),
                      ),
                      UIUtils.horizontalSpace4,
                      Expanded(
                        child: Text(
                          _getDescriptionForSuggestion(suggestion),
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: UIUtils.responsiveFontSize(12),
                            fontFamily: 'Nunito',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Add button
          GestureDetector(
            onTap: isProcessing ? null : () => _sendFriendRequest(suggestion),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: UIUtils.spacing20,
                vertical: UIUtils.spacing8,
              ),
              decoration: BoxDecoration(
                color:
                    isProcessing
                        ? Colors.grey.shade600
                        : const Color(0xFFB8A3D9),
                borderRadius: BorderRadius.circular(UIUtils.spacing20),
              ),
              child:
                  isProcessing
                      ? SizedBox(
                        width: UIUtils.spacing16,
                        height: UIUtils.spacing16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2 * UIUtils.widthMultiplier,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                      : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.add,
                            size: UIUtils.spacing16,
                            color: Colors.black,
                          ),
                          UIUtils.horizontalSpace4,
                          Text(
                            'Add',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: UIUtils.responsiveFontSize(14),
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
    );
  }

  IconData _getIconForSuggestionType(FriendSuggestionType type) {
    switch (type) {
      case FriendSuggestionType.friendOfFriend:
        return Icons.people;
      case FriendSuggestionType.fromContacts:
        return Icons.contacts;
    }
  }

  String _getDescriptionForSuggestion(FriendSuggestion suggestion) {
    switch (suggestion.type) {
      case FriendSuggestionType.friendOfFriend:
        if (suggestion.mutualFriendsCount == 1) {
          final friendName =
              suggestion.mutualFriendNames.isNotEmpty
                  ? suggestion.mutualFriendNames.first
                  : 'a mutual friend';
          return 'Friend of $friendName';
        } else if (suggestion.mutualFriendsCount > 1) {
          return '${suggestion.mutualFriendsCount} mutual friends';
        }
        return 'Friend of friend';

      case FriendSuggestionType.fromContacts:
        return 'From your contacts';
    }
  }
}
