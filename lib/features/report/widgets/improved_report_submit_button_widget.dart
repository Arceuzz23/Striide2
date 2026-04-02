import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';
import 'package:striide_flutter/core/theme/app_theme.dart';

class ImprovedReportSubmitButtonWidget extends StatelessWidget {
  final VoidCallback? onSubmit;
  final bool isEnabled;
  final bool isLoading;
  final String text;

  const ImprovedReportSubmitButtonWidget({
    super.key,
    required this.onSubmit,
    required this.isEnabled,
    this.isLoading = false,
    this.text = 'Submit report',
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);
    
    return Padding(
      padding: UIUtils.horizontalPadding24,
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: isEnabled && !isLoading ? onSubmit : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF590bbe),
            foregroundColor: Colors.white,
            disabledBackgroundColor: const Color(0xFF590bbe).withOpacity(0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(UIUtils.spacing8),
            ),
            padding: EdgeInsets.symmetric(vertical: UIUtils.spacing16),
            elevation: isEnabled ? 2 : 0,
          ),
          child:
              isLoading
                  ? SizedBox(
                    height: UIUtils.iconSizeMedium,
                    width: UIUtils.iconSizeMedium,
                    child: CircularProgressIndicator(
                      strokeWidth: 2 * UIUtils.widthMultiplier,
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                  : Text(
                    text,
                    style: TextStyle(
                      fontSize: UIUtils.responsiveFontSize(16),
                      fontFamily: AppTheme.bodyFontFamily,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
        ),
      ),
    );
  }
}
