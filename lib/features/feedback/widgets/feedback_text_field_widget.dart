import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';
import 'package:striide_flutter/core/theme/app_theme.dart';

class FeedbackTextFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int maxLines;
  final VoidCallback? onAddMedia;

  const FeedbackTextFieldWidget({
    super.key,
    required this.controller,
    this.hintText = "We're listening - tell us the good, the bad and the ugly.",
    this.maxLines = 6,
    this.onAddMedia,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2e2d36),
        borderRadius: BorderRadius.circular(UIUtils.cardBorderRadius),
        border: Border.all(color: const Color(0xFF3d3d3d).withOpacity(0.3)),
      ),
      child: Column(
        children: [
          TextField(
            controller: controller,
            maxLines: maxLines,
            style: TextStyle(
              color: Colors.black,
              fontSize: UIUtils.responsiveFontSize(14),
              fontFamily: 'Nunito',
            ),
            decoration: InputDecoration(
              fillColor: const Color(0xFFb8b8b8),
              hintText: hintText,
              hintStyle: TextStyle(
                color: Colors.black,
                fontSize: UIUtils.responsiveFontSize(14),
                fontFamily: 'Nunito',
                height: 1.4,
              ),
              contentPadding: EdgeInsets.all(UIUtils.spacing16),
              border: InputBorder.none,
            ),
          ),

          if (onAddMedia != null) ...[
            Container(
              height: 1 * UIUtils.heightMultiplier,
              color: const Color(0xFF3d3d3d).withOpacity(0.2),
            ),
            // Media attachment section
            Container(
              padding: EdgeInsets.fromLTRB(
                UIUtils.spacing16,
                UIUtils.spacing12,
                UIUtils.spacing16,
                UIUtils.spacing16,
              ),
              child: Row(
                children: [
                  Text(
                    'Attachments',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: UIUtils.responsiveFontSize(12),
                      fontFamily: AppTheme.bodyFontFamily,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),

                  UIUtils.horizontalSpace8,
                  _buildMediaButton(icon: Icons.add, onTap: onAddMedia!),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMediaButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: UIUtils.spacing32,
        height: UIUtils.spacing32,
        decoration: BoxDecoration(
          color: const Color(0xFFfff6ff),
          borderRadius: BorderRadius.circular(
            UIUtils.spacing4 + 2 * UIUtils.widthMultiplier,
          ), // ~6
          border: Border.all(
            color: const Color(0xFFe3ceff).withOpacity(0.3),
            width: 1 * UIUtils.widthMultiplier,
          ),
        ),
        child: Icon(
          icon,
          color: const Color(0xFFe3ceff),
          size: UIUtils.responsiveFontSize(20),
        ),
      ),
    );
  }
}
