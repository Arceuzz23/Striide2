import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';

class TermsCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final String text;

  const TermsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.text =
        "I hereby confirm that I have read and agree to the Terms of Service and Privacy Policy.",
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      padding: EdgeInsets.all(UIUtils.spacing12),
      decoration: BoxDecoration(
        color: const Color(0xFF282632).withOpacity(0.7),
        borderRadius: BorderRadius.circular(UIUtils.spacing12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: UIUtils.iconSizeMedium * 1.5,
            height: UIUtils.iconSizeMedium * 1.5,
            child: Transform.scale(
              scale: 1.8 * UIUtils.widthMultiplier,
              child: Checkbox(
                value: value,
                onChanged: onChanged,
                fillColor: WidgetStateProperty.resolveWith<Color>(
                  (states) =>
                      states.contains(WidgetState.selected)
                          ? const Color(0xFF00A886)
                          : Colors.white,
                ),
                checkColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(UIUtils.spacing4),
                ),
              ),
            ),
          ),
          UIUtils.horizontalSpace12,
          Expanded(child: _buildClickableText(context)),
        ],
      ),
    );
  }

  Widget _buildClickableText(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: UIUtils.responsiveFontSize(14),
          color: Colors.white,
          height: 1.4,
          fontFamily: AppTheme.bodyFontFamily,
        ),
        children: [
          const TextSpan(
            text: "I hereby confirm that I have read and agree to the ",
          ),
          TextSpan(
            text: "Terms of Service",
            style: TextStyle(
              color: const Color(0xFF00A886),
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
              decorationColor: const Color(0xFF00A886),
            ),
            recognizer:
                TapGestureRecognizer()..onTap = () => _showTermsDialog(context),
          ),
          const TextSpan(text: " and "),
          TextSpan(
            text: "Privacy Policy",
            style: TextStyle(
              color: const Color(0xFF00A886),
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
              decorationColor: const Color(0xFF00A886),
            ),
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () => _showPrivacyDialog(context),
          ),
          const TextSpan(text: "."),
        ],
      ),
    );
  }

  void _showTermsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return FutureBuilder<PolicyData>(
          future: PolicyService().getTermsOfService(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _LoadingDialog(title: "Terms of Service");
            }

            if (snapshot.hasError) {
              return _ErrorDialog(
                title: "Terms of Service",
                error: "Failed to load Terms of Service",
              );
            }

            final policyData = snapshot.data!;
            return _PolicyDialog(
              title: 'Terms of Service',
              content: policyData.content,
              lastUpdated: policyData.lastUpdated,
            );
          },
        );
      },
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return FutureBuilder<PolicyData>(
          future: PolicyService().getPrivacyPolicy(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _LoadingDialog(title: "Privacy Policy");
            }

            if (snapshot.hasError) {
              return _ErrorDialog(
                title: "Privacy Policy",
                error: "Failed to load Privacy Policy",
              );
            }

            final policyData = snapshot.data!;
            return _PolicyDialog(
              title: 'Privacy Policy',
              content: policyData.content,
              lastUpdated: policyData.lastUpdated,
            );
          },
        );
      },
    );
  }
}

class _PolicyDialog extends StatelessWidget {
  final String title;
  final String content;
  final DateTime? lastUpdated;

  const _PolicyDialog({
    required this.title,
    required this.content,
    this.lastUpdated,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(UIUtils.spacing16),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: UIUtils.dialogMaxHeight,
          maxWidth: UIUtils.dialogWidth,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1B26),
          borderRadius: BorderRadius.circular(UIUtils.spacing16),
          border: Border.all(
            color: const Color(0xFF00A886).withOpacity(0.5),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(UIUtils.spacing20),
              decoration: BoxDecoration(
                color: const Color(0xFF00A886).withOpacity(0.2),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(UIUtils.spacing16),
                  topRight: Radius.circular(UIUtils.spacing16),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: UIUtils.responsiveFontSize(20),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: AppTheme.primaryFontFamily,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: Colors.white),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.1),
                      padding: EdgeInsets.all(UIUtils.spacing8),
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(UIUtils.spacing20),
                child: Text(
                  content,
                  style: TextStyle(
                    fontSize: UIUtils.responsiveFontSize(14),
                    color: Colors.white.withOpacity(0.9),
                    height: 1.6,
                    fontFamily: AppTheme.bodyFontFamily,
                  ),
                ),
              ),
            ),
            // Footer
            Container(
              padding: EdgeInsets.all(UIUtils.spacing16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00A886),
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(vertical: UIUtils.spacing12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(UIUtils.spacing8),
                    ),
                  ),
                  child: Text(
                    "I Understand",
                    style: TextStyle(
                      fontSize: UIUtils.responsiveFontSize(16),
                      fontWeight: FontWeight.w600,
                      fontFamily: AppTheme.bodyFontFamily,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingDialog extends StatelessWidget {
  final String title;

  const _LoadingDialog({required this.title});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(UIUtils.spacing16),
      child: Container(
        padding: EdgeInsets.all(UIUtils.spacing32),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1B26),
          borderRadius: BorderRadius.circular(UIUtils.spacing16),
          border: Border.all(
            color: const Color(0xFF00A886).withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00A886)),
            ),
            UIUtils.verticalSpace16,
            Text(
              "Loading $title...",
              style: TextStyle(
                fontSize: UIUtils.responsiveFontSize(16),
                color: Colors.white,
                fontFamily: AppTheme.bodyFontFamily,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorDialog extends StatelessWidget {
  final String title;
  final String error;

  const _ErrorDialog({required this.title, required this.error});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(UIUtils.spacing16),
      child: Container(
        padding: EdgeInsets.all(UIUtils.spacing24),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1B26),
          borderRadius: BorderRadius.circular(UIUtils.spacing16),
          border: Border.all(color: Colors.red.withOpacity(0.3), width: 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              color: Colors.red,
              size: UIUtils.iconSizeLarge,
            ),
            UIUtils.verticalSpace16,
            Text(
              "Error Loading $title",
              style: TextStyle(
                fontSize: UIUtils.responsiveFontSize(18),
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: AppTheme.primaryFontFamily,
              ),
              textAlign: TextAlign.center,
            ),
            UIUtils.verticalSpace8,
            Text(
              error,
              style: TextStyle(
                fontSize: UIUtils.responsiveFontSize(14),
                color: Colors.white.withOpacity(0.7),
                fontFamily: AppTheme.bodyFontFamily,
              ),
              textAlign: TextAlign.center,
            ),
            UIUtils.verticalSpace20,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: UIUtils.spacing12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(UIUtils.spacing8),
                  ),
                ),
                child: Text(
                  "Close",
                  style: TextStyle(
                    fontSize: UIUtils.responsiveFontSize(16),
                    fontWeight: FontWeight.w600,
                    fontFamily: AppTheme.bodyFontFamily,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
