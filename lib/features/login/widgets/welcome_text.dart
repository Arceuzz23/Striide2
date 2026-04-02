import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';

class WelcomeText extends StatelessWidget {
  const WelcomeText({super.key});

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    // Responsive text styles using UIUtils
    final headerStyle = TextStyle(
      fontSize: UIUtils.responsiveFontSize(32), // ~8% of 400px base width
      fontWeight: FontWeight.w700,
      color: Colors.white,
      fontFamily: 'Montserrat',
    );

    final bodyTextStyle = TextStyle(
      fontSize: UIUtils.responsiveFontSize(18), // ~5% of 360px base width
      fontWeight: FontWeight.w400,
      color: Colors.white,
      fontFamily: 'Nunito',
    );

    final thanksTextStyle = TextStyle(
      fontSize: UIUtils.responsiveFontSize(36), // ~9% of 400px base width
      fontWeight: FontWeight.w400,
      color: Colors.white,
      fontFamily: 'OoohBaby',
      fontStyle: FontStyle.italic,
    );

    return Column(
      children: [
        // Main title
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: headerStyle,
            children: [
              const TextSpan(text: 'Welcome to '),
              TextSpan(
                text: 'Striide',
                style: headerStyle.copyWith(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        UIUtils.verticalSpace32,
        // Thank you subtitle
        Text('Thank you', style: thanksTextStyle, textAlign: TextAlign.center),
        UIUtils.verticalSpace24,
        // Main description
        SizedBox(
          width: UIUtils.screenWidth * 0.85,
          child: Text(
            'for joining us in building a\nconnected and aware community\nwhere we look out for each other.',
            style: bodyTextStyle,
            textAlign: TextAlign.center,
          ),
        ),
        UIUtils.verticalSpace32,
        // Beta description
        SizedBox(
          width: UIUtils.screenWidth * 0.85,
          child: Text(
            'During this Beta phase, we\nencourage you to share your\nfeedback, report any issues, and\nsuggest improvements.',
            style: bodyTextStyle,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
