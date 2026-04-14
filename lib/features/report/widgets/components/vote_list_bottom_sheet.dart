import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/core.dart';
import '../../../profile/screens/others_profile_screen.dart';

class VoteListBottomSheet extends StatefulWidget {
  final String reportId;
  final int agreeCount;
  final int disagreeCount;

  const VoteListBottomSheet({
    super.key,
    required this.reportId,
    required this.agreeCount,
    required this.disagreeCount,
  });

  @override
  State<VoteListBottomSheet> createState() => _VoteListBottomSheetState();
}

class _VoteListBottomSheetState extends State<VoteListBottomSheet>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  List<Map<String, dynamic>> _allVoters = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: UIUtils.mediumDuration,
      vsync: this,
    );

    _slideAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
    _loadAllVoters();
  }

  Future<void> _loadAllVoters() async {
    try {
      final supabase = Supabase.instance.client;

      // Query the report_votes table to get all users who voted
      final response = await supabase
          .from('report_votes')
          .select('user_id, vote_type, created_at')
          .eq('report_id', widget.reportId)
          .order('created_at', ascending: true);

      // Get current user for relationship checking
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Get profile information for each voter
      final votersWithProfiles = <Map<String, dynamic>>[];

      for (final vote in response) {
        final userId = vote['user_id'] as String;

        try {
          // Fetch real profile data from profiles table
          final profileResponse =
              await supabase
                  .from('profiles')
                  .select('*')
                  .eq('user_id', userId)
                  .maybeSingle();

          String displayName = 'Unknown User';
          if (profileResponse != null) {
            final firstName = profileResponse['first_name'] ?? '';
            final lastName = profileResponse['last_name'] ?? '';
            displayName = '$firstName $lastName'.trim();
            if (displayName.isEmpty) {
              displayName = 'Unknown User';
            }
          }

          // Get actual relationship using RelationsService
          final relationship = await RelationsService.getDisplayRelation(
            currentUser.id,
            userId,
          );

          votersWithProfiles.add({
            'user_id': userId,
            'vote_type': vote['vote_type'],
            'created_at': vote['created_at'],
            'display_name': displayName,
            'relationship': relationship,
            'profile': profileResponse,
          });
        } catch (profileError) {
          AppLogger.warning(
            'Failed to load profile for voter $userId: $profileError',
          );
          // If profile not found, still add with minimal data
          votersWithProfiles.add({
            'user_id': userId,
            'vote_type': vote['vote_type'],
            'created_at': vote['created_at'],
            'display_name': 'Unknown User',
            'relationship': 'Unknown',
          });
        }
      }

      if (mounted) {
        setState(() {
          _allVoters = votersWithProfiles;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Failed to load voters: $e';
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            MediaQuery.of(context).size.height * _slideAnimation.value,
          ),
          child: Opacity(opacity: _fadeAnimation.value, child: child),
        );
      },
      child: Container(
        height: MediaQuery.of(context).size.height * 0.82,
        decoration: BoxDecoration(
          color: const Color(0xFF292732),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(UIUtils.spacing20),
            topRight: Radius.circular(UIUtils.spacing20),
          ),
        ),
        child: Stack(
          children: [
            Column(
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
                UIUtils.verticalSpace(40),

                // Header with vote counts
                _buildHeader(),

                UIUtils.verticalSpace(40),

                // Unified voter list
                Expanded(child: _buildVoterList()),
                UIUtils.verticalSpace20,
              ],
            ),
            // Back button
            Positioned(
              top: UIUtils.spacing24 + 1,
              left: UIUtils.spacing16 - 1,
              child: CustomBackButton(
                onPressed: () => Navigator.pop(context),
                borderRadius: 100 * UIUtils.widthMultiplier,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: UIUtils.horizontalPadding24,
      child: Column(
        children: [
          UIUtils.verticalSpace(10),

          // Vote counts display - showing both agree and disagree together
          Container(
            height: 68 * UIUtils.heightMultiplier,
            width: 291 * UIUtils.widthMultiplier,
            decoration: BoxDecoration(
              color: const Color(0xFF24202c),
              borderRadius: BorderRadius.circular(UIUtils.cardBorderRadius),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildVoteCountCard(count: widget.agreeCount, label: 'Agree'),
                UIUtils.horizontalSpace(100),
                _buildVoteCountCard(
                  count: widget.disagreeCount,
                  label: 'Disagree',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVoteCountCard({required int count, required String label}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          count.toString().padLeft(2, '0'),
          style: TextStyle(
            color: Colors.white,
            fontSize: UIUtils.responsiveFontSize(16),
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w600,
            height: 1.0,
          ),
        ),
        UIUtils.verticalSpace8,
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: UIUtils.responsiveFontSize(12),
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildVoterList() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFFF6B35)),
      );
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: const Color(0xFF6B6B6B),
              size: 48 * UIUtils.widthMultiplier,
            ),
            UIUtils.verticalSpace12,
            Text(
              _error!,
              style: TextStyle(
                color: const Color(0xFF6B6B6B),
                fontSize: UIUtils.responsiveFontSize(14),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    if (_allVoters.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.how_to_vote_outlined,
              color: const Color(0xFF6B6B6B),
              size: 48 * UIUtils.widthMultiplier,
            ),
            UIUtils.verticalSpace12,
            Text(
              'No votes yet',
              style: TextStyle(
                color: const Color(0xFF6B6B6B),
                fontSize: UIUtils.responsiveFontSize(16),
              ),
            ),
          ],
        ),
      );
    }

    // Group voters by vote type and sort by relationship priority
    final agreeVoters = _sortVotersByRelationship(
        _allVoters.where((v) => v['vote_type'] == 'agree').toList());
    final disagreeVoters = _sortVotersByRelationship(
        _allVoters.where((v) => v['vote_type'] == 'disagree').toList());

    return ListView(
      padding: UIUtils.horizontalPadding24,
      children: [
        // Agree section
        if (agreeVoters.isNotEmpty) ...[
          ...agreeVoters.map((voter) => _buildVoterItem(voter)),
          UIUtils.verticalSpace24,
        ],

        // Disagree section
        if (disagreeVoters.isNotEmpty) ...[
          ...disagreeVoters.map((voter) => _buildVoterItem(voter)),
        ],
      ],
    );
  }

  /// Sort voters by relationship priority: friends first, then friends of friends, then no relation
  List<Map<String, dynamic>> _sortVotersByRelationship(List<Map<String, dynamic>> voters) {
    return voters..sort((a, b) {
      final relationshipA = a['relationship'] as String? ?? 'No relation';
      final relationshipB = b['relationship'] as String? ?? 'No relation';
      
      // Define priority order: friends -> friends of friends -> no relation
      int getPriority(String relationship) {
        final lowerRelationship = relationship.toLowerCase();
        if (lowerRelationship.contains('friend') && !lowerRelationship.contains('circle') && !lowerRelationship.contains('\'s')) {
          return 1; // Direct friends get highest priority
        } else if (lowerRelationship.contains('circle') || lowerRelationship.contains('\'s')) {
          return 2; // Friends of friends get medium priority  
        } else {
          return 3; // No relation gets lowest priority
        }
      }
      
      final priorityA = getPriority(relationshipA);
      final priorityB = getPriority(relationshipB);
      
      return priorityA.compareTo(priorityB);
    });
  }

  Widget _buildVoterItem(Map<String, dynamic> voter) {
    final voteType = voter['vote_type'];
    final buttonColor =
        voteType == 'agree' ? Colors.transparent : const Color(0xFF4e485b);
    final iconData = voteType == 'agree' ? Icons.thumb_up : Icons.thumb_down;
    final profile = voter['profile'] as Map<String, dynamic>?;
    final currentUserId = Supabase.instance.client.auth.currentUser?.id;
    final voterId = voter['user_id'] as String?;
    final isCurrentUser = voterId != null && voterId == currentUserId;

    void navigateToProfile() {
      if (isCurrentUser || profile == null) return;
      Navigator.push(
        context,
        AppAnimations.fadeSlideTransition(
          OthersProfileScreen(friendData: profile),
          begin: const Offset(0.3, 0.0),
        ),
      );
    }

    return Container(
      margin: EdgeInsets.only(bottom: UIUtils.spacing20),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: (!isCurrentUser && profile != null) ? navigateToProfile : null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    voter['display_name'] ?? 'Full Name',
                    style: TextStyle(
                      color: (!isCurrentUser && profile != null)
                          ? const Color(0xFFc9a8ff)
                          : Colors.white,
                      fontSize: UIUtils.responsiveFontSize(12),
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w700,
                      decoration: (!isCurrentUser && profile != null)
                          ? TextDecoration.underline
                          : null,
                      decorationColor: const Color(0xFFc9a8ff),
                    ),
                  ),
                  UIUtils.verticalSpace4,
                  Text(
                    voter['relationship'] ?? 'My friend',
                    style: TextStyle(
                      color: const Color(0xFF9E9E9E),
                      fontSize: UIUtils.responsiveFontSize(10),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            alignment: Alignment.center,
            height: 30 * UIUtils.heightMultiplier,
            width: 86 * UIUtils.widthMultiplier,
            decoration: BoxDecoration(
              color: buttonColor,
              borderRadius: BorderRadius.circular(UIUtils.spacing4),
              border: Border.all(color: const Color(0xFFb8b8b8)),
            ),
            child: Icon(
              iconData,
              color: const Color(0xFFb8b8b8),
              size: 14 * UIUtils.widthMultiplier,
            ),
          ),
        ],
      ),
    );
  }
}
