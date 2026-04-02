import 'package:flutter/material.dart';

class CopyLinkButtonWidget extends StatelessWidget {
  final VoidCallback onTap;

  const CopyLinkButtonWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF00A886),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Text(
            'Copy Invite link',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
