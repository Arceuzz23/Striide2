import 'package:flutter/material.dart';
import '../../../../core/theme/report_theme.dart';
import '../../../../core/utils/ui_utils.dart';

/// Reusable button widget for viewing comments
class ReportCommentsButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;

  const ReportCommentsButton({
    super.key,
    this.text = 'View all comments',
    this.onPressed,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        alignment: Alignment.center,
        height: height ?? ReportTheme.commentsButtonHeight,
        width: width ?? ReportTheme.commentsButtonWidth,
        decoration: BoxDecoration(
          color: ReportTheme.commentsButtonBackground,
          borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
        ),
        child: Text(text, style: ReportTheme.commentsButtonStyle),
      ),
    );
  }
}
