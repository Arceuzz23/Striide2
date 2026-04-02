import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';

class ReportHeaderWidget extends StatelessWidget {
  final VoidCallback? onBackPressed;

  const ReportHeaderWidget({super.key, this.onBackPressed});

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        UIUtils.horizontalSpace12,
        CustomBackButton(
          onPressed: onBackPressed,
          backgroundColor: Colors.white.withOpacity(0.1),
          borderRadius: 100 * UIUtils.widthMultiplier,
          iconSize: 18 * UIUtils.widthMultiplier,
          padding: EdgeInsets.zero,
        ),
        UIUtils.horizontalSpace56,
        Text(
          'Map reporting',
          style: TextStyle(
            color: Colors.white,
            fontSize: UIUtils.responsiveFontSize(20),
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
