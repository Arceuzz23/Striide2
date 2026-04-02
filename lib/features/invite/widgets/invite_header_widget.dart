import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';

class InviteHeaderWidget extends StatelessWidget {
  final VoidCallback onBackPressed;

  const InviteHeaderWidget({super.key, required this.onBackPressed});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Row(
          children: [
            UIUtils.horizontalSpace12,
            CustomBackButton(
              onPressed: onBackPressed,
              size: 35,
              borderRadius: 100,
              iconSize: 20,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Add Friends',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
