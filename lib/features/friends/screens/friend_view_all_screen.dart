import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/features/profile/services/friend_suggestions_service.dart';
import 'package:striide_flutter/features/profile/screens/others_profile_screen.dart';

class FriendViewAllScreen extends StatefulWidget {
  final String friendName;
  final String friendId;

  const FriendViewAllScreen({
    super.key,
    required this.friendName,
    required this.friendId,
  });

  @override
  State<FriendViewAllScreen> createState() => _FriendViewAllScreenState();
}

class _FriendViewAllScreenState extends State<FriendViewAllScreen> {
  List<Map<String, dynamic>> _mutualFriends = [];
  List<Map<String, dynamic>> _friendCircle = [];
  List<FriendSuggestion> _friendSuggestions = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Load data with timeout and error handling
      Map<String, dynamic> detailedRelation = {
        'mutual_friends': <Map<String, dynamic>>[],
        'mutual_friends_count': 0,
        'are_direct_friends': false,
      };

      try {
        // Add timeout to prevent hanging
        detailedRelation = await RelationsService.getDetailedRelationship(
          currentUser.id,
          widget.friendId,
        ).timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            AppLogger.warning(
              'RelationsService.getDetailedRelationship timed out',
            );
            return {
              'mutual_friends': <Map<String, dynamic>>[],
              'mutual_friends_count': 0,
              'are_direct_friends': false,
            };
          },
        );
      } catch (relationError) {
        AppLogger.error('Error loading detailed relationship: $relationError');
        // Continue with empty relation data
      }

      // Load other data in parallel with timeout
      final futures = await Future.wait([
        _getFriendCircle(widget.friendId).timeout(
          const Duration(seconds: 8),
          onTimeout: () {
            AppLogger.warning('Friend circle loading timed out');
            return <Map<String, dynamic>>[];
          },
        ),
        FriendSuggestionsService.getFriendSuggestions(limit: 10).timeout(
          const Duration(seconds: 8),
          onTimeout: () {
            AppLogger.warning('Friend suggestions loading timed out');
            return <FriendSuggestion>[];
          },
        ),
      ]);

      final friendCircleData = futures[0] as List<Map<String, dynamic>>;
      final suggestionsData = futures[1] as List<FriendSuggestion>;

      if (mounted) {
        setState(() {
          _mutualFriends = List<Map<String, dynamic>>.from(
            detailedRelation['mutual_friends'] ?? [],
          );
          _friendCircle = friendCircleData;
          _friendSuggestions = suggestionsData;
          _isLoading = false;
        });
      }

      AppLogger.success('Successfully loaded all friend data');
    } catch (error) {
      AppLogger.error('Error loading friend data: $error');
      if (mounted) {
        setState(() {
          _error = error.toString();
          _isLoading = false;
        });
      }
    }
  }

  Future<List<Map<String, dynamic>>> _getFriendCircle(String friendId) async {
    try {
      AppLogger.info('Getting friend circle for user: $friendId');

      // Use the FriendsService to get friends of the selected friend
      // Note: In a real app, you might need special permissions to view other users' friends
      // For now, we'll use a combination of mutual friends + friend suggestions as mock data
      final friends = await _getAllFriendsForUser(friendId);

      AppLogger.success(
        'Successfully loaded ${friends.length} friends in circle',
      );
      return friends;
    } catch (error) {
      AppLogger.error('Error getting friend circle: $error');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> _getAllFriendsForUser(
    String userId,
  ) async {
    try {
      // In a real app, this would require permission to view other users' friend lists
      // For now, we'll get suggestions from the proper service and use them as mock friend circle data
      AppLogger.info('Fetching friends for user: $userId');

      final suggestions = await FriendSuggestionsService.getFriendSuggestions(
        limit: 5,
      ).timeout(
        const Duration(seconds: 8),
        onTimeout: () {
          AppLogger.warning(
            'Friend suggestions timed out in _getAllFriendsForUser',
          );
          return <FriendSuggestion>[];
        },
      );

      // Convert FriendSuggestion objects to the expected format for friend circle
      final friendCircle =
          suggestions.take(3).map((suggestion) {
            final profile = suggestion.profile.toJson();

            // Modify some data to represent friend's friends
            if (profile['first_name'] == 'Friend') {
              profile['first_name'] = '${widget.friendName}\'s friend';
            }

            return {
              'friend_id': suggestion.profile.id,
              'created_at': DateTime.now().toIso8601String(),
              'profiles': profile,
            };
          }).toList();

      AppLogger.success(
        'Mock friend circle loaded: ${friendCircle.length} friends',
      );
      return friendCircle;
    } catch (error) {
      AppLogger.error('Error getting friends for user: $error');
      return [];
    }
  }

  Future<void> _addFriend(String friendId) async {
    try {
      AppLogger.info('Sending friend request to: $friendId');

      final success = await FriendSuggestionsService.sendFriendRequest(
        friendId,
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Friend request sent!'),
            backgroundColor: Color(0xFF4CAF50),
          ),
        );

        // Remove the suggestion from the list since friend request was sent
        setState(() {
          _friendSuggestions.removeWhere(
            (suggestion) => suggestion.profile.id == friendId,
          );
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to send friend request'),
            backgroundColor: Color(0xFFFF5252),
          ),
        );
      }

      AppLogger.success('Friend request sent successfully');
    } catch (error) {
      AppLogger.error('Error sending friend request: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to send friend request'),
          backgroundColor: Color(0xFFFF5252),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      backgroundColor: const Color(0xFF282632),
      body: SafeArea(
        child:
            _isLoading
                ? _buildLoadingState()
                : _error != null
                ? _buildErrorState()
                : _buildContent(),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: FadeInWidget(
        duration: AppAnimations.normalDuration,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFe3ceff)),
            ),
            UIUtils.verticalSpace16,
            const Text(
              'Loading friends...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontFamily: 'Nunito',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Container(
        padding: UIUtils.horizontalPadding24,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
            UIUtils.verticalSpace16,
            const Text(
              'Failed to load friends',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Montserrat',
              ),
            ),
            UIUtils.verticalSpace8,
            Text(
              _error ?? 'Unknown error occurred',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 14,
                fontFamily: 'Nunito',
              ),
              textAlign: TextAlign.center,
            ),
            UIUtils.verticalSpace24,
            ElevatedButton(
              onPressed: _loadAllData,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFe3ceff),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        _buildHeader(),

        // Yellow banner
        _buildCommonFriendsBanner(),

        // Content
        Expanded(
          child: RefreshIndicator(
            onRefresh: _loadAllData,
            color: const Color(0xFFe3ceff),
            backgroundColor: const Color(0xFF3F3F4A),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: StaggeredList(
                itemDelay: const Duration(milliseconds: 150),
                itemDuration: AppAnimations.normalDuration,
                children: [
                  // Mutual friends section
                  if (_mutualFriends.isNotEmpty) _buildMutualFriendsSection(),

                  UIUtils.verticalSpace24,

                  // Friend circle section
                  _buildFriendCircleSection(),

                  UIUtils.verticalSpace24,

                  // Friend suggestions section
                  _buildFriendSuggestionsSection(),

                  UIUtils.verticalSpace100, // Extra padding at bottom
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 5, 8, 5),
      child: Stack(
        children: [
          Row(
            children: [
              CustomBackButton(
                onPressed: () => Navigator.pop(context),
                size: 36,
                borderRadius: 18,
                iconSize: 18,
              ),
            ],
          ),

          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 4, 0, 0),
              child: const Text(
                'View all Friends',

                style: TextStyle(
                  color: Color(0xFFe3ceff),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommonFriendsBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: const BoxDecoration(color: Color(0xFFE5B73B)),
      child: Text(
        'You have few common friends',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color(0xFF282632),
          fontSize: 14,
          fontFamily: 'Nunito',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildMutualFriendsSection() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child:
      // Use FutureBuilder to handle the list of Future<Widget> returned by _buildMutualFriendCard
      FutureBuilder<List<Widget>>(
        future: Future.wait(
          _mutualFriends.map((friend) => _buildMutualFriendCard(friend)),
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error loading mutual friends'));
          }
          final widgets = snapshot.data ?? [];
          return Column(children: widgets);
        },
      ),
    );
  }

  Widget _buildFriendCircleSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Discover ${widget.friendName}\'s circle (${_friendCircle.length})',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Friend circle content
          if (_friendCircle.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF3F3F4A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.group_outlined,
                      size: 48,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${widget.friendName}\'s circle is private',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 16,
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Respect their privacy settings',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 14,
                        fontFamily: 'Nunito',
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            FutureBuilder<List<Widget>>(
              future: Future.wait(
                _friendCircle.map((friend) => _buildFriendCard(friend)),
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error loading mutual friends'));
                }
                final widgets = snapshot.data ?? [];
                return Column(children: widgets);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildFriendSuggestionsSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Friend suggestions (${_friendSuggestions.length})',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (_friendSuggestions.length > 3)
                GestureDetector(
                  onTap: () {
                    // TODO: Navigate to all suggestions
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('View all suggestions coming soon!'),
                        backgroundColor: Color(0xFFe3ceff),
                      ),
                    );
                  },
                  child: const Text(
                    'View all',
                    style: TextStyle(
                      color: Color(0xFFe3ceff),
                      fontSize: 14,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFFe3ceff),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),

          // Friend suggestions content
          if (_friendSuggestions.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF3F3F4A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.person_search,
                      size: 48,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No suggestions available',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 16,
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Check back later for new suggestions',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 14,
                        fontFamily: 'Nunito',
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            FutureBuilder<List<Widget>>(
              future: Future.wait(
                _friendSuggestions.map(
                  (friend) async => _buildFriendSuggestionCard(friend),
                ),
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error loading mutual friends'));
                }
                final widgets = snapshot.data ?? [];
                return Column(children: widgets);
              },
            ),
        ],
      ),
    );
  }

  Future<Widget> _buildMutualFriendCard(Map<String, dynamic> friend) async {
    final profile = friend['profiles'] as Map<String, dynamic>?;
    if (profile == null) return const SizedBox.shrink();

    final firstName = profile['first_name'] ?? '';
    final lastName = profile['last_name'] ?? '';
    final username = profile['username'] ?? '';
    final bioData = profile['bio'];
    final occupation = profile['occupation'] ?? '';
    final cities = profile['cities'] as List<dynamic>? ?? [];
    final emojis = profile['emojis'] as List<dynamic>? ?? [];
    final userId = profile['user_id'] ?? '';

    String displayName = firstName;
    if (lastName.isNotEmpty && firstName != 'Mutualfriend') {
      displayName = '$firstName $lastName';
    }

    final response =
        await Supabase.instance.client
            .from('profiles')
            .select('bio')
            .eq('user_id', profile['user_id'])
            .single();

    final fetchedBio = response['bio'];

    // ✅ Normalize bio to a clean string
    String bioText = '';

    if (fetchedBio != null) {
      if (fetchedBio is List && fetchedBio.isNotEmpty) {
        // pick the first non-empty element
        final first = fetchedBio.firstWhere(
          (e) => e != null && e.toString().trim().isNotEmpty,
          orElse: () => '',
        );
        bioText = first.toString().trim();
      } else if (fetchedBio is String && fetchedBio.trim().isNotEmpty) {
        bioText = fetchedBio.trim();
      } else {
        bioText = '';
      }
    }

    if (bioText.isEmpty) {
      bioText = 'No bio available';
    }

    // Build location string
    String locationText = '';
    if (cities.isNotEmpty && emojis.isNotEmpty) {
      final displayCities = cities.take(2).toList();
      final displayEmojis = emojis.take(2).toList();

      List<String> cityEmojiPairs = [];
      for (int i = 0; i < displayCities.length; i++) {
        final city = displayCities[i].toString();
        final emoji =
            i < displayEmojis.length ? displayEmojis[i].toString() : '';
        if (city.isNotEmpty) {
          cityEmojiPairs.add('$emoji $city'.trim());
        }
      }
      locationText = cityEmojiPairs.join(', ');
    }

    return GestureDetector(
      onTap: () => _navigateToUserProfile(userId),
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        decoration: BoxDecoration(color: const Color(0xFF3F3F4A)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // User info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (username.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          '@$username',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 14,
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),

            // Bio (always show, even fallback)
            const SizedBox(height: 2),
            Text(
              bioText,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 14,
                fontFamily: 'Nunito',
                fontWeight: FontWeight.w400,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            // Occupation and Location
            if (occupation.isNotEmpty || locationText.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  if (occupation.isNotEmpty) ...[
                    Icon(
                      Icons.work_outline,
                      size: 14,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        occupation,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.6),
                          fontSize: 12,
                          fontFamily: 'Nunito',
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                  if (occupation.isNotEmpty && locationText.isNotEmpty) ...[
                    const SizedBox(width: 12),
                    Text(
                      '•',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  if (locationText.isNotEmpty) ...[
                    Icon(
                      Icons.place,
                      size: 14,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        locationText,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.6),
                          fontSize: 12,
                          fontFamily: 'Nunito',
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<Widget> _buildFriendCard(Map<String, dynamic> friend) async {
    final profile = friend['profiles'] as Map<String, dynamic>?;
    if (profile == null) return const SizedBox.shrink();

    final firstName = profile['first_name'] ?? '';
    final lastName = profile['last_name'] ?? '';
    final username = profile['username'] ?? '';

    final friendId = profile['user_id'] ?? '';

    String displayName = firstName;
    if (lastName.isNotEmpty) {
      displayName = '$firstName $lastName';
    }

    final response =
        await Supabase.instance.client
            .from('profiles')
            .select('bio')
            .eq('user_id', profile['user_id'])
            .single();

    final fetchedBio = response['bio'];

    // Build bio string - handle both string and array cases
    String bioText = '';

    if (fetchedBio != null) {
      if (fetchedBio is List && fetchedBio.isNotEmpty) {
        bioText = fetchedBio.first.toString().trim();
      } else if (fetchedBio is String && fetchedBio.trim().isNotEmpty) {
        bioText = fetchedBio.trim();
      } else {
        bioText = '';
      }
    }

    return GestureDetector(
      onTap: () => _navigateToUserProfile(friendId),
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        decoration: BoxDecoration(color: const Color(0xFF3F3F4A)),
        child: Row(
          children: [
            // User info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    displayName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  // Username
                  if (username.isNotEmpty)
                    Text(
                      '@$username',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.7),
                        fontFamily: "Nunito",
                      ),
                    ),
                  if (bioText.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      bioText,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 13,
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ] else ...[
                    const SizedBox(height: 4),
                    Text(
                      'No bio ',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 14,
                        fontFamily: 'Nunito',
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Add button with improved styling
            AnimatedButton(
              onPressed: () => _addFriend(friendId),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFB8A3D9),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFB8A3D9).withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add, size: 16, color: Colors.black),
                    SizedBox(width: 4),
                    Text(
                      'Add',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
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
      ),
    );
  }

  Future<void> _navigateToUserProfile(String userId) async {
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
      final profileResponse =
          await supabase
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

  Future<void> _navigateToSuggestedUserProfile(
    FriendSuggestion suggestion,
  ) async {
    await _navigateToUserProfile(suggestion.profile.id);
  }

  Future<Widget> _buildFriendSuggestionCard(FriendSuggestion suggestion) async {
    final profile = suggestion.profile;
    final firstName = profile.firstName ?? '';
    final lastName = profile.lastName ?? '';
    final username = profile.username ?? '';

    String displayName = firstName;
    if (lastName.isNotEmpty) {
      displayName = '$firstName $lastName';
    }

    final response =
        await Supabase.instance.client
            .from('profiles')
            .select('bio')
            .eq('user_id', profile.id)
            .single();

    final fetchedBio = response['bio'];

    // Build bio string - handle both string and array cases
    String bioText = '';

    if (fetchedBio != null) {
      if (fetchedBio is List && fetchedBio.isNotEmpty) {
        bioText = fetchedBio.first.toString().trim();
      } else if (fetchedBio is String && fetchedBio.trim().isNotEmpty) {
        bioText = fetchedBio.trim();
      } else {
        bioText = '';
      }
    }

    // Create mutual friends text
    String mutualFriendsText = '';
    if (suggestion.mutualFriendsCount > 0) {
      if (suggestion.mutualFriendsCount == 1) {
        mutualFriendsText = '1 mutual friend';
      } else {
        mutualFriendsText = '${suggestion.mutualFriendsCount} mutual friends';
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: BoxDecoration(color: const Color(0xFF3F3F4A)),
      child: Row(
        children: [
          // User info - Make this part clickable
          Expanded(
            child: GestureDetector(
              onTap: () => _navigateToSuggestedUserProfile(suggestion),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    displayName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  // Username
                  if (username.isNotEmpty)
                    Text(
                      '@$username',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.7),
                        fontFamily: "Nunito",
                      ),
                    ),
                  // Bio
                  if (bioText.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      bioText,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 13,
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ] else ...[
                    const SizedBox(height: 4),
                    Text(
                      'No bio',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 14,
                        fontFamily: 'Nunito',
                      ),
                    ),
                  ],

                  // Mutual friends count (if available)
                  if (mutualFriendsText.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.people,
                          size: 14,
                          color: const Color(0xFFe3ceff),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          mutualFriendsText,
                          style: const TextStyle(
                            color: Color(0xFFe3ceff),
                            fontSize: 12,
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Add button with improved styling
          AnimatedButton(
            onPressed: () => _addFriend(profile.id),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFB8A3D9),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFB8A3D9).withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, size: 16, color: Colors.black),
                  SizedBox(width: 4),
                  Text(
                    'Add',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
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
}
