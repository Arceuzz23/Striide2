import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';

class OnboardingHeader extends StatelessWidget {
  final String title;
  final String privacyText;
  final String highlightedText;
  final Color highlightColor;
  final String subtitle;
  final IconData icon;
  final Color iconColor;

  const OnboardingHeader({
    super.key,
    required this.title,
    required this.privacyText,
    required this.highlightedText,
    required this.highlightColor,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return StaggeredList(
      itemDelay: const Duration(milliseconds: 150),
      itemDuration: const Duration(milliseconds: 600),
      children: [
        // Title section
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: UIUtils.responsiveFontSize(24),
                fontWeight: FontWeight.bold,
                color: const Color(0xFFD4AF37),
                letterSpacing: 0.5 * UIUtils.widthMultiplier,
                fontFamily: AppTheme.primaryFontFamily,
              ),
            ),
          ],
        ),

        UIUtils.verticalSpace20,

        // Privacy/Public notice
        Container(
          padding: EdgeInsets.all(UIUtils.spacing12),
          decoration: BoxDecoration(
            color: const Color(0xFF282632).withOpacity(0.7),
            borderRadius: BorderRadius.circular(UIUtils.spacing12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  RichText(
                    text: TextSpan(
                      text: privacyText,
                      style: TextStyle(
                        fontSize: UIUtils.responsiveFontSize(16),
                        color: Colors.white,
                        fontFamily: AppTheme.bodyFontFamily,
                      ),
                      children: [
                        TextSpan(
                          text: highlightedText,
                          style: TextStyle(
                            color: highlightColor,
                            fontWeight: FontWeight.bold,
                            fontSize: UIUtils.responsiveFontSize(16),
                            fontFamily: AppTheme.bodyFontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              UIUtils.verticalSpace(4 * UIUtils.heightMultiplier), // ~4
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: UIUtils.responsiveFontSize(16),
                  color: Colors.white,
                  fontFamily: AppTheme.bodyFontFamily,
                ),
              ),
            ],
          ),
        ),

        UIUtils.verticalSpace20,

        // Action text
        Text(
          title.contains("almost")
              ? "Share a little about you !"
              : "Let's build your profile !",
          style: TextStyle(
            fontSize: UIUtils.responsiveFontSize(18),
            fontWeight: FontWeight.w500,
            color: Colors.white,
            fontFamily: AppTheme.bodyFontFamily,
          ),
        ),
      ],
    );
  }
}
