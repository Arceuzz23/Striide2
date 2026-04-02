import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';

class EditProfileHeader extends StatelessWidget {
  final VoidCallback? onBackPressed;
  final VoidCallback? onSavePressed;
  final bool isSaving;

  const EditProfileHeader({
    super.key,
    this.onBackPressed,
    this.onSavePressed,
    this.isSaving = false,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UIUtils.spacing12,
        vertical: UIUtils.spacing16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back button
          CustomBackButton(onPressed: onBackPressed),

          // Title
          Text(
            'Edit Profile',
            style: TextStyle(
              color: Colors.white,
              fontSize: UIUtils.responsiveFontSize(20),
              fontWeight: FontWeight.w600,
              fontFamily: 'Montserrat',
            ),
          ),

          // Save button
          Container(
            height: UIUtils.spacing32 + UIUtils.spacing4, // ~35
            width: UIUtils.spacing32 + UIUtils.spacing4, // ~35
            decoration: BoxDecoration(
              color:
                  isSaving
                      ? const Color(0xFF33323a).withOpacity(0.7)
                      : const Color(0xFF33323a),
              borderRadius: BorderRadius.circular(UIUtils.spacing64),
            ),
            child:
                isSaving
                    ? Center(
                      child: SizedBox(
                        width: UIUtils.spacing16,
                        height: UIUtils.spacing16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ),
                    )
                    : IconButton(
                      onPressed: onSavePressed,
                      icon: Icon(
                        Icons.save_rounded,
                        color: Colors.white,
                        size: UIUtils.iconSizeMedium,
                      ),
                    ),
          ),
        ],
      ),
    );
  }
}
