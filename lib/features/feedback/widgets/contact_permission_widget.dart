import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';

class ContactPermissionWidget extends StatelessWidget {
  final bool? allowContact;
  final ValueChanged<bool> onPermissionChanged;

  const ContactPermissionWidget({
    super.key,
    required this.allowContact,
    required this.onPermissionChanged,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Can we contact you about your feedback?',
          style: TextStyle(
            color: Colors.white,
            fontSize: UIUtils.responsiveFontSize(14),
            fontFamily: 'Nunito',
          ),
        ),
        UIUtils.verticalSpace12,
        Row(
          children: [
            GestureDetector(
              onTap: () => onPermissionChanged(false),
              child: Row(
                children: [
                  Container(
                    width: UIUtils.iconSizeMedium,
                    height: UIUtils.iconSizeMedium,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.6),
                        width: 2 * UIUtils.widthMultiplier,
                      ),
                      color:
                          allowContact == false
                              ? Colors.white
                              : Colors.transparent,
                    ),
                    child:
                        allowContact == false
                            ? Icon(
                              Icons.circle,
                              size: UIUtils.iconSizeSmall,
                              color: const Color(0xFF292732),
                            )
                            : null,
                  ),
                  UIUtils.horizontalSpace8,
                  Text(
                    'No',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: UIUtils.responsiveFontSize(14),
                      fontFamily: 'Nunito',
                    ),
                  ),
                ],
              ),
            ),
            UIUtils.horizontalSpace24,
            GestureDetector(
              onTap: () => onPermissionChanged(true),
              child: Row(
                children: [
                  Container(
                    width: UIUtils.iconSizeMedium,
                    height: UIUtils.iconSizeMedium,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.6),
                        width: 2 * UIUtils.widthMultiplier,
                      ),
                      color:
                          allowContact == true
                              ? Colors.white
                              : Colors.transparent,
                    ),
                    child:
                        allowContact == true
                            ? Icon(
                              Icons.circle,
                              size: UIUtils.iconSizeSmall,
                              color: const Color(0xFF292732),
                            )
                            : null,
                  ),
                  UIUtils.horizontalSpace8,
                  Text(
                    'Yes',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: UIUtils.responsiveFontSize(14),
                      fontFamily: 'Nunito',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
