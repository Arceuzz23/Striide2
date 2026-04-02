import 'package:flutter/material.dart';
import 'package:striide_flutter/core/constants/painter.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';
import 'package:striide_flutter/features/invite/widgets/custom_share_button_widget.dart';

class ShareSectionWidget extends StatelessWidget {
  final VoidCallback onWhatsAppTap;
  final VoidCallback onTwitterTap;
  final VoidCallback onEmailTap;
  final VoidCallback onFacebookTap;

  const ShareSectionWidget({
    super.key,
    required this.onWhatsAppTap,
    required this.onTwitterTap,
    required this.onEmailTap,
    required this.onFacebookTap,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);
    
    final iconSize = UIUtils.iconSizeLarge;
    final CustomPaint fbIcon = CustomPaint(
      size: Size(iconSize, iconSize),
      painter: FbIconPainter(),
    );

    final CustomPaint emailIcon = CustomPaint(
      size: Size(iconSize, iconSize * 0.83),
      painter: EmailIconPainter(),
    );

    final CustomPaint wpIcon = CustomPaint(
      size: Size(iconSize, iconSize * 1.04),
      painter: WpIconPainter(),
    );

    final CustomPaint xIcon = CustomPaint(
      size: Size(iconSize, iconSize * 0.96),
      painter: XIconPainter(),
    );

    return Column(
      children: [
        Text(
          'Invite via',
          style: TextStyle(
            color: Colors.white,
            fontSize: UIUtils.responsiveFontSize(16),
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w600,
          ),
        ),
        UIUtils.verticalSpace32,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomShareButtonWidget(icon: wpIcon, onTap: onWhatsAppTap),
            CustomShareButtonWidget(icon: xIcon, onTap: onTwitterTap),
            CustomShareButtonWidget(icon: emailIcon, onTap: onEmailTap),
            CustomShareButtonWidget(icon: fbIcon, onTap: onFacebookTap),
          ],
        ),
      ],
    );
  }
}
