import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/animations.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return AnimatedButton(
      duration: AppAnimations.fastDuration,
      scaleValue: 0.96,
      onPressed: onPressed,
      child: SizedBox(
        width: width ?? double.infinity,
        height: height ?? UIUtils.buttonHeight,
        child:
            isPrimary
                ? ElevatedButton(
                  onPressed: null, // onPressed handled by AnimatedButton
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: Colors.white,
                        width: 2 * UIUtils.widthMultiplier,
                      ),
                      borderRadius: BorderRadius.circular(UIUtils.spacing16),
                    ),
                  ),
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: UIUtils.responsiveFontSize(16),
                      color: Colors.white,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
                : OutlinedButton(
                  onPressed: null, // onPressed handled by AnimatedButton
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(
                      color: Colors.white,
                      width: 1.5 * UIUtils.widthMultiplier,
                    ),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(UIUtils.spacing12),
                    ),
                  ),
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: UIUtils.responsiveFontSize(16),
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
      ),
    );
  }
}
