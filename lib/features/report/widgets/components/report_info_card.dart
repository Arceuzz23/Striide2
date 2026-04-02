import 'package:flutter/material.dart';
import '../../../../core/theme/report_theme.dart';
import '../../../../core/utils/ui_utils.dart';

/// Reusable card widget for displaying report information
class ReportInfoCard extends StatelessWidget {
  final String title;
  final String primaryText;
  final String? secondaryText;
  final double? height;
  final double? minWidth;
  final VoidCallback? onTap;
  final bool showEyeButton;
  final VoidCallback? onEyeButtonTap;

  const ReportInfoCard({
    super.key,
    required this.title,
    required this.primaryText,
    this.secondaryText,
    this.height,
    this.minWidth,
    this.onTap,
    this.showEyeButton = false,
    this.onEyeButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    Widget cardContent = Container(
      height: height ?? ReportTheme.cardHeight,
      constraints: BoxConstraints(
        minWidth: minWidth ?? ReportTheme.cardMinWidth,
      ),
      decoration: BoxDecoration(
        color: ReportTheme.cardBackground,
        borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
      ),
      child: Padding(
        padding: ReportTheme.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: ReportTheme.cardTitleStyle),
                if (showEyeButton && onEyeButtonTap != null)
                  GestureDetector(
                    onTap: onEyeButtonTap,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(
                        Icons.visibility,
                        size: 16 * UIUtils.widthMultiplier,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ),
              ],
            ),
            UIUtils.verticalSpace8,
            Flexible(
              child: Text(
                primaryText,
                style: ReportTheme.cardSubtitleStyle.copyWith(
                  // Add visual indication when tappable
                  color: Colors.white,
                  decoration:
                      onTap != null
                          ? TextDecoration.underline
                          : TextDecoration.none,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (secondaryText != null) ...[
              UIUtils.verticalSpace4,
              Flexible(
                child: Text(
                  secondaryText!,
                  style: ReportTheme.cardSubtitleStyle,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
      ),
    );

    return Expanded(
      child:
          onTap != null
              ? GestureDetector(onTap: onTap, child: cardContent)
              : cardContent,
    );
  }
}
