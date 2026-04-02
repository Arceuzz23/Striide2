import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';
import 'package:striide_flutter/core/theme/app_theme.dart';
import 'package:striide_flutter/core/theme/report_theme.dart';

class ImprovedReportTextFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int maxLines;
  final VoidCallback? onAddMedia;

  const ImprovedReportTextFieldWidget({
    super.key,
    required this.controller,
    this.hintText =
        "Have a tip or experience that could help someone else stay safe?\nShare what you saw, heard, learnt or felt. It could make a difference for someone nearby.",
    this.maxLines = 8,
    this.onAddMedia,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      decoration: BoxDecoration(
        color: ReportTheme.cardBackground,
        borderRadius: BorderRadius.circular(6 * UIUtils.widthMultiplier),
        border: Border.all(color: ReportTheme.cardBorder.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          TextField(
            controller: controller,
            maxLines: maxLines,

            style: TextStyle(
              color: Colors.black,
              fontSize: UIUtils.responsiveFontSize(14),
              fontFamily: AppTheme.bodyFontFamily,
            ),
            decoration: InputDecoration(
              fillColor: const Color(0xFFb8b8b8),
              hintText: hintText,
              hintStyle: TextStyle(
                color: Colors.black,
                fontSize: UIUtils.responsiveFontSize(14),
                fontFamily: AppTheme.bodyFontFamily,
                height: 1.4,
              ),
              contentPadding: EdgeInsets.all(UIUtils.spacing16),
              border: InputBorder.none,
            ),
          ),

          if (onAddMedia != null) ...[
            Container(
              height: 1,
              color: ReportTheme.cardBorder.withOpacity(0.2),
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
                      color: ReportTheme.secondaryText,
                      fontSize: UIUtils.responsiveFontSize(12),
                      fontFamily: AppTheme.bodyFontFamily,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),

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
          color: Color(0xFFfff6ff),
          borderRadius: BorderRadius.circular(6 * UIUtils.widthMultiplier),
          border: Border.all(
            color: ReportTheme.accentText.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Icon(
          icon,
          color: ReportTheme.accentText,
          size: UIUtils.spacing20,
        ),
      ),
    );
  }
}
