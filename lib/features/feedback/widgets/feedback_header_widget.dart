import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';

class FeedbackHeaderWidget extends StatelessWidget {
  final VoidCallback? onBackPressed;

  const FeedbackHeaderWidget({super.key, this.onBackPressed});

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIUtils.horizontalSpace12,
            CustomBackButton(onPressed: onBackPressed),
            UIUtils.horizontalSpace48,
            Text(
              'Feedback page',
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w600,
                fontSize: UIUtils.responsiveFontSize(20),
              ),
            ),
          ],
        ),
        UIUtils.verticalSpace8,
        Padding(
          padding: UIUtils.horizontalPadding16,
          child: Text(
            'Your feedback is the heart of our progress',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Nunito',
              fontSize: UIUtils.responsiveFontSize(14),
            ),
          ),
        ),
      ],
    );
  }
}
