import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';

class LocationInputWidget extends StatelessWidget {
  final TextEditingController controller;

  const LocationInputWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIUtils.spacing8),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: UIUtils.spacing16,
          vertical: UIUtils.spacing12,
        ),
        child: Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              color: Colors.black.withOpacity(0.7),
              size: UIUtils.iconSizeMedium,
            ),
            UIUtils.horizontalSpace12,
            Expanded(
              child: Text(
                controller.text,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: UIUtils.responsiveFontSize(14),
                  fontFamily: 'Nunito',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
