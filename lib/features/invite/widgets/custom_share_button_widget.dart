import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';

class CustomShareButtonWidget extends StatelessWidget {
  final CustomPaint icon;
  final VoidCallback onTap;

  const CustomShareButtonWidget({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);
    
    final buttonSize = UIUtils.homeProfileButtonSize;
    final iconSize = UIUtils.iconSizeMedium;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: buttonSize,
        height: buttonSize,
        decoration: const BoxDecoration(
          color: Color(0xFF3C3B44),
          shape: BoxShape.circle,
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.center,
              child: SizedBox(width: iconSize, height: iconSize, child: icon),
            ),
          ],
        ),
      ),
    );
  }
}
