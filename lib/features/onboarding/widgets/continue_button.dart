import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';

class ContinueButton extends StatelessWidget {
  final bool isEnabled;
  final VoidCallback? onPressed;
  final String text;

  const ContinueButton({
    super.key,
    required this.isEnabled,
    this.onPressed,
    this.text = "CONTINUE",
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return GestureDetector(
      onTap: isEnabled ? onPressed : null,
      child:
      // Triple arrow icon
      _buildArrow(isEnabled),
    );
  }
}

Widget _buildArrow(bool isEnabled) {
  return Stack(
    children: [
      Icon(
        Icons.arrow_forward_ios_rounded,
        size: UIUtils.responsiveFontSize(50),
        color: isEnabled ? const Color(0xFFa9a4ad) : const Color(0xFF272732),
      ),
      Row(
        children: [
          UIUtils.horizontalSpace(30 * UIUtils.widthMultiplier),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: UIUtils.responsiveFontSize(50),
            color: isEnabled ? const Color(0xFFd4cdd6) : const Color(0xFF272732),
          ),
        ],
      ),
      Row(
        children: [
          UIUtils.horizontalSpace(60 * UIUtils.widthMultiplier),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: UIUtils.responsiveFontSize(50),
            color: isEnabled ? Colors.white : const Color(0xFF272732),
          ),
        ],
      ),
    ],
  );
}
