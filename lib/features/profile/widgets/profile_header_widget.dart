import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/features/profile/models/profile_model.dart';
import 'package:striide_flutter/features/profile/screens/edit_profile_screen.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final VoidCallback? onBackPressed;
  final VoidCallback? onProfileUpdated;
  final ProfileModel profile;

  const ProfileHeaderWidget({
    super.key,
    required this.profile,
    this.onBackPressed,
    this.onProfileUpdated,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UIUtils.spacing12,
        vertical: UIUtils.spacing16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Back button and edit button row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Back button
              CustomBackButton(
                onPressed: onBackPressed,
                borderRadius: 100 * UIUtils.widthMultiplier,
              ),

              Container(
                height: UIUtils.spacing32 + UIUtils.spacing4, // ~35
                width: UIUtils.spacing32 + UIUtils.spacing4, // ~35
                decoration: BoxDecoration(
                  color: const Color(0xFF33323a),
                  borderRadius: BorderRadius.circular(
                    100 * UIUtils.widthMultiplier,
                  ),
                ),
                child: GestureDetector(
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      AppAnimations.fadeSlideTransition(
                        EditProfileScreen(profile: profile),
                        begin: const Offset(0.0, -0.3),
                      ),
                    );
                    // If profile was updated, trigger refresh callback
                    if (result == true && onProfileUpdated != null) {
                      onProfileUpdated!();
                    }
                  },
                  child: Icon(
                    Icons.edit,
                    color: Colors.white,
                    size: UIUtils.iconSizeMedium,
                  ),
                ),
              ),

              // Edit button
            ],
          ),

          UIUtils.verticalSpace12,

          // User name
          Text(
            profile.fullName,
            style: TextStyle(
              fontSize: UIUtils.responsiveFontSize(28),
              fontWeight: FontWeight.w700,
              color: Colors.white,
              fontFamily: "Nunito",
            ),
          ),

          UIUtils.verticalSpace8,

          // Username
          if (profile.username != null)
            Text(
              '@${profile.username!}',
              style: TextStyle(
                fontSize: UIUtils.responsiveFontSize(16),
                color: Colors.white.withOpacity(0.7),
                fontFamily: "Nunito",
              ),
            ),

          UIUtils.verticalSpace8,

          // Member since
          if (profile.memberSince.isNotEmpty)
            Text(
              "Striider since ${profile.memberSince}",
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: UIUtils.responsiveFontSize(16),
                fontFamily: 'Nunito',
              ),
            ),
        ],
      ),
    );
  }
}
