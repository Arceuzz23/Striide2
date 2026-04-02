import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MenuButton extends StatelessWidget {
  final VoidCallback? onSearchPressed;
  final VoidCallback? onLogoutPressed;

  const MenuButton({super.key, this.onSearchPressed, this.onLogoutPressed});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return PopupMenuButton<String>(
      offset: Offset(0, UIUtils.spacing32 + UIUtils.spacing8), // ~40
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UIUtils.spacing16),
      ),
      color: const Color(0xFF292732),
      child: Container(
        width: UIUtils.homeProfileButtonSize,
        height: UIUtils.homeProfileButtonSize,
        decoration: BoxDecoration(
          color: colorScheme.primary,
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white,
            width: UIUtils.homeProfileButtonBorderWidth,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: UIUtils.spacing8,
              offset: Offset(0, 2 * UIUtils.heightMultiplier),
            ),
          ],
        ),
        child: Icon(
          Icons.menu,
          color: Colors.white,
          size: UIUtils.iconSizeLarge,
        ),
      ),
      onSelected: (value) {
        switch (value) {
          case 'search':
            onSearchPressed?.call();
            break;
          case 'invite':
            context.push('/invite');
            break;
          case 'logout':
            _showLogoutConfirmation(context);
            break;
        }
      },
      itemBuilder:
          (BuildContext context) => [
            PopupMenuItem<String>(
              value: 'search',
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.white),
                  UIUtils.horizontalSpace8,
                  Text(
                    'Search Map',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Nunito',
                      fontSize: UIUtils.responsiveFontSize(14),
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuItem<String>(
              value: 'invite',
              child: Row(
                children: [
                  const Icon(Icons.person_add, color: Colors.white),
                  UIUtils.horizontalSpace8,
                  Text(
                    'Add Friends',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Nunito',
                      fontSize: UIUtils.responsiveFontSize(14),
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuItem<String>(
              value: 'logout',
              child: Row(
                children: [
                  const Icon(Icons.logout, color: Colors.white),
                  UIUtils.horizontalSpace8,
                  Text(
                    'Logout',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Nunito',
                      fontSize: UIUtils.responsiveFontSize(14),
                    ),
                  ),
                ],
              ),
            ),
          ],
    );
  }

  Future<void> _showLogoutConfirmation(BuildContext context) async {
    final bool? shouldLogout = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3F3F4A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Logout',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
          content: const Text(
            'Are you sure you want to logout?',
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
                'Confirm',
                style: TextStyle(
                  color: Color(0xFFe3ceff),
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldLogout == true) {
      await _handleLogout(context);
    }
  }

  Future<void> _handleLogout(BuildContext context) async {
    try {
      AppLogger.auth('User logout initiated');
      final supabase = Supabase.instance.client;
      await supabase.auth.signOut();
      AppLogger.auth('User logout successful');

      if (context.mounted) {
        // Use go_router for navigation instead of imperative Navigator
        context.go('/auth');
      }
    } catch (error) {
      AppLogger.error('Logout error: $error');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Logout failed: $error',
              style: const TextStyle(fontFamily: 'Nunito'),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
