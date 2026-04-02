import 'package:flutter/material.dart';
import 'package:app_links/app_links.dart';
import 'package:striide_flutter/core/core.dart';
import '../widgets/friend_invite_popup.dart';

class InviteHandler {
  static final _appLinks = AppLinks();
  static BuildContext? _context;

  static void setContext(BuildContext context) {
    _context = context;
  }

  static void initializeInviteHandling() {
    AppLogger.info('Initializing invite handling system');

    _appLinks.uriLinkStream.listen((uri) {
      AppLogger.info('Received deep link: ${uri.toString()}');

      // Handle both deep links and web links for friend invites
      if (_isFriendInviteLink(uri)) {
        _handleFriendInvite(uri);
      }
    });

    // Also handle initial link when app is launched from a cold start
    _appLinks.getInitialLink().then((uri) {
      if (uri != null && _isFriendInviteLink(uri)) {
        AppLogger.info('Handling initial invite link: ${uri.toString()}');
        _handleFriendInvite(uri);
      }
    });
  }

  /// Check if the URI is a friend invite link
  static bool _isFriendInviteLink(Uri uri) {
    // Check for deep link format: striide://friend-invite
    if (uri.scheme == 'striide' && uri.host == 'friend-invite') {
      return true;
    }

    // Check for web link format: https://striide.app/friend-invite
    if (uri.scheme == 'https' &&
        (uri.host == 'striide.app' || uri.host.contains('striide')) &&
        uri.path.contains('friend-invite')) {
      return true;
    }

    return false;
  }

  static void _handleFriendInvite(Uri uri) {
    final inviterUserId = uri.queryParameters['inviter_id'];
    final inviteToken = uri.queryParameters['token'];

    AppLogger.info(
      'Processing friend invite - Inviter: $inviterUserId, Has token: ${inviteToken != null}',
    );

    if (inviterUserId != null && inviteToken != null) {
      _showInvitePopup(inviterUserId, inviteToken);
    } else {
      AppLogger.warning('Invalid invite link parameters');
    }
  }

  static void _showInvitePopup(String inviterUserId, String inviteToken) {
    if (_context != null) {
      showDialog(
        context: _context!,
        barrierDismissible: false,
        builder:
            (context) => FriendInvitePopup(
              inviterUserId: inviterUserId,
              inviteToken: inviteToken,
            ),
      );
    } else {
      AppLogger.error('Context not available for showing invite popup');
    }
  }
}
