import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/core/utils/permission_utils.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/features/invite/widgets/widgets.dart';
import 'package:striide_flutter/features/friends/services/friends_service.dart';
import 'package:striide_flutter/features/profile/screens/others_profile_screen.dart';

class InviteOnboardingScreen extends StatefulWidget {
  const InviteOnboardingScreen({super.key});

  @override
  State<InviteOnboardingScreen> createState() => _InviteOnboardingScreenState();
}

class _InviteOnboardingScreenState extends State<InviteOnboardingScreen> {
  final TextEditingController _searchController = TextEditingController();
  final String _appInviteLink = "https://striide.app/invite/12345";
  final String _appInviteMessage =
      "Join me on Striide! It's a great way to connect and explore. Download the app: https://striide.app/invite/12345";

  List<ContactInfo> _searchResults = [];
  bool _isSearching = false;
  bool _hasSearched = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
        _hasSearched = false;
      });
    } else {
      _searchUsers(query);
    }
  }

  Future<void> _searchUsers(String query) async {
    if (query.trim().isEmpty) return;

    setState(() {
      _isSearching = true;
      _hasSearched = true;
    });

    List<ContactInfo> searchResults = [];
    final lowerQuery = query.toLowerCase();

    AppLogger.info('Searching for query: "$query"');

    List<ContactInfo> profileSearchResults = [];
    List<ContactInfo> contactSearchResults = [];

    // 1. Search in profiles table (signed up users)
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      AppLogger.info('Starting profile search for query: "$query"');

      // Get all profiles and filter locally
      final allProfiles = await supabase
          .from('profiles')
          .select('*')
          .limit(100);

      AppLogger.info('Retrieved ${allProfiles.length} total profiles');

      // Filter locally by name/username
      final filteredProfiles =
          allProfiles.where((profile) {
            final name = (profile['name'] as String?)?.toLowerCase() ?? '';
            final username =
                (profile['username'] as String?)?.toLowerCase() ?? '';
            final displayName =
                (profile['display_name'] as String?)?.toLowerCase() ?? '';
            final firstName =
                (profile['first_name'] as String?)?.toLowerCase() ?? '';
            final lastName =
                (profile['last_name'] as String?)?.toLowerCase() ?? '';

            final searchQuery = query.toLowerCase();

            return name.contains(searchQuery) ||
                username.contains(searchQuery) ||
                displayName.contains(searchQuery) ||
                firstName.contains(searchQuery) ||
                lastName.contains(searchQuery) ||
                '$firstName $lastName'.contains(searchQuery);
          }).toList();

      AppLogger.info(
        'Local filtering found ${filteredProfiles.length} results',
      );

      // Get existing friend requests to check status
      Set<String> pendingRequests = {};
      Set<String> currentFriends = {};

      if (currentUser != null) {
        try {
          // Get pending friend requests (sent by current user)
          final sentRequests = await supabase
              .from('friend_invites')
              .select('invited_id')
              .eq('inviter_id', currentUser.id)
              .eq('status', 'pending');

          pendingRequests =
              sentRequests.map((req) => req['invited_id'] as String).toSet();

          // Get current friends
          final friends = await supabase
              .from('friends')
              .select('friend_id')
              .eq('user_id', currentUser.id);

          currentFriends =
              friends.map((friend) => friend['friend_id'] as String).toSet();

          AppLogger.info(
            'Found ${pendingRequests.length} pending requests and ${currentFriends.length} current friends',
          );
        } catch (e) {
          AppLogger.error('Failed to get friend status: $e');
        }
      }

      for (final profile in filteredProfiles) {
        try {
          final firstName = profile['first_name'] as String? ?? '';
          final lastName = profile['last_name'] as String? ?? '';
          final name = '$firstName $lastName'.trim();
          final username = profile['username'] as String? ?? '';
          final profileId =
              profile['user_id'] as String? ?? profile['id'] as String? ?? '';
          final phone =
              profile['phone'] as String? ??
              profile['phone_number'] as String? ??
              '';

          if (name.isNotEmpty &&
              profileId.isNotEmpty &&
              currentUser != null &&
              profileId != currentUser.id) {
            // Determine the invitation status
            bool isInvited = pendingRequests.contains(profileId);
            bool isFriend = currentFriends.contains(profileId);

            profileSearchResults.add(
              ContactInfo(
                name: name,
                phoneNumber: phone,
                username: username,
                isSignedUp: true,
                source: 'userbase',
                userId: profileId,
                isInvited:
                    isInvited ||
                    isFriend, // Mark as invited if already friends or pending
                isFriend: isFriend,
              ),
            );
          }

          AppLogger.info('Successfully added profile: $name');
        } catch (e) {
          AppLogger.error('Error processing profile: $e');
        }
      }

      AppLogger.info(
        'Processed ${profileSearchResults.length} profile results',
      );
    } catch (e) {
      AppLogger.error('Profile search failed: $e');
    }

    // 2. Search in local device contacts
    try {
      final hasPermission = await PermissionUtils.requestContactsPermission(
        context,
      );
      AppLogger.info('Contacts permission granted: $hasPermission');

      if (hasPermission) {
        final contacts = await FlutterContacts.getAll(
          properties: {ContactProperty.phone},
        );
        AppLogger.info('Total device contacts loaded: ${contacts.length}');

        // Get signed up phones to check contact status
        Set<String> signedUpPhones = {};
        try {
          final supabase = Supabase.instance.client;
          final allProfilePhones = await supabase
              .from('profiles')
              .select('phone')
              .not('phone', 'is', null);

          signedUpPhones =
              allProfilePhones
                  .map((profile) => profile['phone'] as String?)
                  .where((phone) => phone != null && phone.isNotEmpty)
                  .map((phone) {
                    String cleanPhone = phone!.replaceAll(RegExp(r'\D'), '');
                    if (cleanPhone.startsWith('91') &&
                        cleanPhone.length == 12) {
                      cleanPhone = cleanPhone.substring(2);
                    }
                    return cleanPhone;
                  })
                  .toSet();
        } catch (e) {
          AppLogger.error('Failed to get signed up phones: $e');
        }

        int matchingContacts = 0;
        for (Contact contact in contacts) {
          final displayName = contact.displayName ?? '';
          if (displayName.isNotEmpty &&
              displayName.toLowerCase().contains(lowerQuery) &&
              contact.phones.isNotEmpty) {
            matchingContacts++;
            AppLogger.info('Found matching contact: $displayName');

            // Clean phone number
            String phoneNumber = contact.phones.first.number.replaceAll(
              RegExp(r'\D'),
              '',
            );
            if (phoneNumber.startsWith('91') && phoneNumber.length == 12) {
              phoneNumber = phoneNumber.substring(2);
            }

            bool isSignedUp = signedUpPhones.contains(phoneNumber);

            contactSearchResults.add(
              ContactInfo(
                name: displayName,
                phoneNumber: phoneNumber,
                username: '',
                isSignedUp: isSignedUp,
                source: 'contacts',
                userId: null,
                isInvited: false,
              ),
            );
          }
        }
        AppLogger.info('Total matching contacts found: $matchingContacts');
      }
    } catch (e) {
      AppLogger.error('Contact search failed: $e');
    }

    // 3. Combine results and remove duplicates
    searchResults = [...profileSearchResults];

    // Add contacts that aren't already in profile results
    for (var contact in contactSearchResults) {
      bool alreadyExists = searchResults.any((result) {
        // Check by phone number
        String contactPhone = contact.phoneNumber.replaceAll(RegExp(r'\D'), '');
        String resultPhone = result.phoneNumber.replaceAll(RegExp(r'\D'), '');

        if (contactPhone.startsWith('91') && contactPhone.length == 12) {
          contactPhone = contactPhone.substring(2);
        }
        if (resultPhone.startsWith('91') && resultPhone.length == 12) {
          resultPhone = resultPhone.substring(2);
        }

        return contactPhone == resultPhone ||
            result.name.toLowerCase() == contact.name.toLowerCase();
      });

      if (!alreadyExists) {
        searchResults.add(contact);
      }
    }

    AppLogger.info('Total combined search results: ${searchResults.length}');

    // 4. Sort results by relevance
    searchResults.sort((a, b) {
      final aNameExact = a.name.toLowerCase() == lowerQuery;
      final bNameExact = b.name.toLowerCase() == lowerQuery;

      // Exact matches first
      if (aNameExact && !bNameExact) return -1;
      if (!aNameExact && bNameExact) return 1;

      // Then signed up users
      if (a.isSignedUp && !b.isSignedUp) return -1;
      if (!a.isSignedUp && b.isSignedUp) return 1;

      // Finally alphabetical
      return a.name.compareTo(b.name);
    });

    // Always update results, even if empty
    setState(() {
      _searchResults = searchResults;
      _isSearching = false;
    });
  }

  void _copyInviteLink() {
    Clipboard.setData(ClipboardData(text: _appInviteLink));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Invite link copied to clipboard!'),
        backgroundColor: Color(0xFF00A886),
      ),
    );
  }

  Future<void> _shareViaWhatsApp() async {
    final url = Uri.parse(
      'https://wa.me/?text=${Uri.encodeComponent(_appInviteMessage)}',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _shareViaTwitter() async {
    final url = Uri.parse(
      'https://twitter.com/intent/tweet?text=${Uri.encodeComponent(_appInviteMessage)}',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _shareViaEmail() async {
    final url = Uri.parse(
      'mailto:?subject=Join me on Striide!&body=${Uri.encodeComponent(_appInviteMessage)}',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> _shareViaFacebook() async {
    final url = Uri.parse(
      'https://www.facebook.com/sharer/sharer.php?u=${Uri.encodeComponent(_appInviteLink)}',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _inviteContact(ContactInfo contact) async {
    // Prevent inviting if already friends or already invited
    if (contact.isFriend || contact.isInvited) {
      AppLogger.info(
        'Contact ${contact.name} is already friend or invited, skipping',
      );
      return;
    }

    setState(() {
      contact.isProcessing = true;
    });

    try {
      bool success = false;

      if (contact.isSignedUp &&
          contact.userId != null &&
          contact.userId!.isNotEmpty) {
        // Send friend request to signed up user
        AppLogger.info(
          'Sending friend request to ${contact.name} (${contact.userId})',
        );
        success = await FriendsService.sendFriendRequest(contact.userId!);
      } else {
        // For non-signed up users, share the app invite link
        AppLogger.info('Sharing app invite with ${contact.name}');
        await Share.share(_appInviteMessage);
        success = true;
      }

      if (success) {
        setState(() {
          contact.isInvited = true;
          contact.isProcessing = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                contact.isSignedUp
                    ? 'Friend request sent to ${contact.name}!'
                    : 'App invite shared with ${contact.name}!',
              ),
              backgroundColor: const Color(0xFF00A886),
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
            ),
          );
        }

        AppLogger.success('Successfully invited ${contact.name}');
      } else {
        setState(() {
          contact.isProcessing = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to send request to ${contact.name}'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
            ),
          );
        }

        AppLogger.warning('Failed to invite ${contact.name}');
      }
    } catch (e) {
      setState(() {
        contact.isProcessing = false;
      });

      AppLogger.error('Error sending invite to ${contact.name}: $e');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error sending invite'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _navigateToUserProfile(ContactInfo contact) async {
    // Only allow navigation for signed up users
    if (!contact.isSignedUp ||
        contact.userId == null ||
        contact.userId!.isEmpty) {
      AppLogger.info(
        'Cannot navigate to profile: user not signed up or no userId',
      );
      return;
    }

    // Check if this is the current user's own profile
    final currentUser = Supabase.instance.client.auth.currentUser;
    if (currentUser != null && currentUser.id == contact.userId) {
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
      AppLogger.info('Fetching profile data for user: ${contact.userId}');

      // Fetch the user's profile data from database
      final supabase = Supabase.instance.client;
      final profileResponse =
          await supabase
              .from('profiles')
              .select('*')
              .eq('user_id', contact.userId!)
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

  void _onStartStriding() {
    AppRouter.goToHome(context);
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      backgroundColor: const Color(0xFF282632),
      resizeToAvoidBottomInset: false, // Prevent automatic resize
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
            final isKeyboardOpen = keyboardHeight > 0;

            // Calculate the search field position with proper UIUtils
            final headerHeight =
                UIUtils.spacing24 * 2 + // Padding top/bottom
                UIUtils.responsiveFontSize(28) + // Title font size
                UIUtils.spacing16 + // Space between title and subtitle
                UIUtils.responsiveFontSize(16) * 3; // Subtitle (3 lines)

            final shareButtonHeight = UIUtils.spacing64; // Share buttons height
            final copyButtonHeight = UIUtils.spacing48; // Copy button height

            final searchFieldOriginalTop =
                headerHeight +
                UIUtils.spacing72 + // After header
                shareButtonHeight +
                (40 * UIUtils.heightMultiplier) +
                copyButtonHeight +
                (40 * UIUtils.heightMultiplier);

            final searchFieldAnimatedTop =
                isKeyboardOpen
                    ? constraints.maxHeight - keyboardHeight - UIUtils.spacing64
                    : searchFieldOriginalTop;

            return Stack(
              children: [
                // Static background content
                Column(
                  children: [
                    // Custom Header - always visible
                    _buildCustomHeader(),

                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: UIUtils.spacing24,
                        ),
                        child: Column(
                          children: [
                            UIUtils.verticalSpace16,

                            // Share section - always visible
                            ShareSectionWidget(
                              onWhatsAppTap: _shareViaWhatsApp,
                              onTwitterTap: _shareViaTwitter,
                              onEmailTap: _shareViaEmail,
                              onFacebookTap: _shareViaFacebook,
                            ),

                            UIUtils.verticalSpace(
                              40 * UIUtils.heightMultiplier,
                            ),

                            // Copy invite link button - always visible
                            CopyLinkButtonWidget(onTap: _copyInviteLink),

                            UIUtils.verticalSpace88,

                            // Contacts list - only show when not searching or keyboard closed
                            if (!isKeyboardOpen)
                              Expanded(
                                child:
                                    !_hasSearched
                                        ? Center(
                                          child: Text(
                                            'Start typing to search users...',
                                            style: TextStyle(
                                              color: const Color(0xFF9CA3AF),
                                              fontSize:
                                                  UIUtils.responsiveFontSize(
                                                    16,
                                                  ),
                                              fontFamily: 'Nunito',
                                            ),
                                          ),
                                        )
                                        : _isSearching
                                        ? const Center(
                                          child: CircularProgressIndicator(
                                            color: Color(0xFF00A886),
                                          ),
                                        )
                                        : _searchResults.isEmpty
                                        ? Center(
                                          child: Text(
                                            'No users found',
                                            style: TextStyle(
                                              color: const Color(0xFF9CA3AF),
                                              fontSize:
                                                  UIUtils.responsiveFontSize(
                                                    16,
                                                  ),
                                              fontFamily: 'Nunito',
                                            ),
                                          ),
                                        )
                                        : ListView.separated(
                                          physics:
                                              const BouncingScrollPhysics(),
                                          itemCount: _searchResults.length,
                                          separatorBuilder:
                                              (context, index) =>
                                                  UIUtils.verticalSpace24,
                                          itemBuilder: (context, index) {
                                            final contact =
                                                _searchResults[index];
                                            return _buildContactItem(contact);
                                          },
                                        ),
                              ),
                          ],
                        ),
                      ),
                    ),

                    // Start Striding Button - always visible at bottom
                    _buildStartStridingButton(),
                  ],
                ),

                // Animated Search Bar
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  left: UIUtils.spacing24,
                  right: UIUtils.spacing24,
                  top: searchFieldAnimatedTop,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF282632),
                      borderRadius: BorderRadius.circular(UIUtils.spacing12),
                      boxShadow:
                          isKeyboardOpen
                              ? [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: UIUtils.spacing12,
                                  offset: Offset(0, UIUtils.spacing4),
                                ),
                              ]
                              : null,
                    ),
                    child: SearchBarWidget(controller: _searchController),
                  ),
                ),

                // Floating search results when keyboard is open
                if (isKeyboardOpen && _hasSearched)
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    left: UIUtils.spacing24,
                    right: UIUtils.spacing24,
                    top:
                        searchFieldAnimatedTop +
                        UIUtils.spacing64 +
                        UIUtils.spacing16, // Below search field with spacing
                    bottom: keyboardHeight + UIUtils.spacing20,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF3A3A3A),
                        borderRadius: BorderRadius.circular(UIUtils.spacing12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: UIUtils.spacing12,
                            offset: Offset(0, UIUtils.spacing4),
                          ),
                        ],
                      ),
                      child:
                          _isSearching
                              ? const Center(
                                child: CircularProgressIndicator(
                                  color: Color(0xFF00A886),
                                ),
                              )
                              : _searchResults.isEmpty
                              ? Center(
                                child: Padding(
                                  padding: EdgeInsets.all(UIUtils.spacing20),
                                  child: Text(
                                    'No users found',
                                    style: TextStyle(
                                      color: const Color(0xFF9CA3AF),
                                      fontSize: UIUtils.responsiveFontSize(16),
                                      fontFamily: 'Nunito',
                                    ),
                                  ),
                                ),
                              )
                              : ListView.separated(
                                physics: const BouncingScrollPhysics(),
                                padding: EdgeInsets.all(UIUtils.spacing16),
                                itemCount: _searchResults.length,
                                separatorBuilder:
                                    (context, index) => UIUtils.verticalSpace24,
                                itemBuilder: (context, index) {
                                  final contact = _searchResults[index];
                                  return _buildContactItem(contact);
                                },
                              ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildCustomHeader() {
    return Container(
      padding: EdgeInsets.all(UIUtils.spacing24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Title
          FadeInWidget(
            duration: const Duration(milliseconds: 700),
            delay: const Duration(milliseconds: 200),
            slideOffset: const Offset(0.0, -0.4),
            child: Text(
              "Let's connect",
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: UIUtils.responsiveFontSize(28),
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          UIUtils.verticalSpace16,

          // Subtitle
          FadeInWidget(
            duration: const Duration(milliseconds: 700),
            delay: const Duration(milliseconds: 400),
            slideOffset: const Offset(0.0, -0.4),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: UIUtils.responsiveFontSize(16),
                  color: Colors.white70,
                  height: 1.4,
                ),
                children: const [
                  TextSpan(
                    text: "For Striide to work the way it's meant to,\n",
                  ),
                  TextSpan(text: "your friends need to be here too.\n"),
                  TextSpan(text: "Let's get them all on board!"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStartStridingButton() {
    return Container(
      padding: EdgeInsets.all(UIUtils.spacing24),
      child: FadeInWidget(
        duration: const Duration(milliseconds: 700),
        delay: const Duration(milliseconds: 600),
        slideOffset: const Offset(0.0, 0.4),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _onStartStriding,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00A886),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                vertical: UIUtils.spacing16,
                horizontal: UIUtils.spacing32,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(UIUtils.spacing12),
              ),
              elevation: 2,
              shadowColor: const Color(0xFF00A886).withOpacity(0.3),
            ),
            child: Text(
              "Start Striding!",
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: UIUtils.responsiveFontSize(18),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactItem(ContactInfo contact) {
    // Enhanced button logic with friend status
    Color buttonColor;
    IconData buttonIcon;
    bool isClickable = true;
    String statusText = '';

    if (contact.isProcessing) {
      buttonColor = const Color(0xFF6B7280);
      buttonIcon = Icons.hourglass_empty;
      isClickable = false;
    } else if (contact.isFriend) {
      buttonColor = const Color(0xFF4CAF50); // Green for already friends
      buttonIcon = Icons.check_circle;
      isClickable = false;
      statusText = 'Already friends';
    } else if (contact.isInvited) {
      buttonColor = const Color(0xFF4CAF50); // Green for completed
      buttonIcon = Icons.check;
      isClickable = false;
      statusText =
          contact.isSignedUp ? 'Friend request sent' : 'App invite sent';
    } else if (contact.isSignedUp) {
      buttonColor = const Color(0xFF8B5CF6); // Purple for friend request
      buttonIcon = Icons.person_add;
      isClickable = true;
    } else {
      buttonColor = const Color(0xFF00A886); // Green for app invite
      buttonIcon = Icons.share;
      isClickable = true;
    }

    return Row(
      children: [
        // Make the contact info clickable for navigation to profile
        Expanded(
          child: GestureDetector(
            onTap:
                contact.isSignedUp
                    ? () => _navigateToUserProfile(contact)
                    : null,
            child: Container(
              color: Colors.transparent, // Ensures the entire area is tappable
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: UIUtils.responsiveFontSize(18),
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Row(
                    children: [
                      // Source indicator
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: UIUtils.spacing8 * 0.75,
                          vertical: UIUtils.spacing4 * 0.5,
                        ),
                        decoration: BoxDecoration(
                          color:
                              contact.source == 'userbase'
                                  ? const Color(0xFF8B5CF6).withOpacity(0.2)
                                  : const Color(0xFF00A886).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(UIUtils.spacing8),
                        ),
                        child: Text(
                          contact.source == 'userbase'
                              ? 'Platform User'
                              : 'Your Contact',
                          style: TextStyle(
                            color:
                                contact.source == 'userbase'
                                    ? const Color(0xFF8B5CF6)
                                    : const Color(0xFF00A886),
                            fontSize: UIUtils.responsiveFontSize(10),
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      if (statusText.isNotEmpty) ...[
                        SizedBox(width: UIUtils.spacing8),
                        Text(
                          statusText,
                          style: TextStyle(
                            color: const Color(0xFF9CA3AF),
                            fontSize: UIUtils.responsiveFontSize(12),
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                      // Add a visual indicator for clickable profiles
                      if (contact.isSignedUp) ...[
                        SizedBox(width: UIUtils.spacing8),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: const Color(0xFF9CA3AF),
                          size: UIUtils.responsiveFontSize(12),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: isClickable ? () => _inviteContact(contact) : null,
          child: Container(
            width: UIUtils.spacing32,
            height: UIUtils.spacing32,
            decoration: BoxDecoration(
              color: buttonColor,
              shape: BoxShape.circle,
            ),
            child:
                contact.isProcessing
                    ? SizedBox(
                      width: UIUtils.spacing16,
                      height: UIUtils.spacing16,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                    : Icon(
                      buttonIcon,
                      color: Colors.white,
                      size: UIUtils.spacing16,
                    ),
          ),
        ),
      ],
    );
  }
}

class ContactInfo {
  final String name;
  final String phoneNumber;
  final String username;
  final bool isSignedUp;
  final String source; // 'userbase' or 'contacts'
  final String? userId;
  bool isInvited;
  bool isProcessing;
  bool isFriend; // Added for friend status

  ContactInfo({
    required this.name,
    required this.phoneNumber,
    this.username = '',
    required this.isSignedUp,
    required this.source,
    this.userId,
    required this.isInvited,
    this.isProcessing = false,
    this.isFriend = false, // Initialize isFriend
  });
}
