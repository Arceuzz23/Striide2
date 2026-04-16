import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:striide_flutter/core/core.dart';

class CustomFormField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hintText;
  final bool readOnly;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final VoidCallback? onTap;
  final int maxLines;
  final double? height;
  final TextInputType? keyboardType;
  final bool obscureText;
  final List<TextInputFormatter>? inputFormatters;
  final String? subHint;

  const CustomFormField({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
    this.readOnly = false,
    this.suffixIcon,
    this.prefixIcon,
    this.onTap,
    this.maxLines = 1,
    this.height,
    this.keyboardType,
    this.obscureText = false,
    this.inputFormatters,
    this.subHint,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    final fieldHeight = height ?? (90 * UIUtils.heightMultiplier);
    final fieldWidth = 329 * UIUtils.widthMultiplier;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
      height: fieldHeight,
      width: fieldWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(UIUtils.spacing12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: UIUtils.spacing8,
            offset: Offset(0, 2 * UIUtils.heightMultiplier),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Field label headers
          Container(
            height: 40 * UIUtils.heightMultiplier,
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: UIUtils.spacing16,
              vertical: 6 * UIUtils.heightMultiplier,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(UIUtils.spacing12),
                topRight: Radius.circular(UIUtils.spacing12),
              ),
              color: const Color(0xFF00A886),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                label,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: UIUtils.responsiveFontSize(14),
                  fontWeight: FontWeight.w600,
                  fontFamily: AppTheme.bodyFontFamily,
                ),
              ),
            ),
          ),

          // Field input area
          Container(
            height: 50 * UIUtils.heightMultiplier,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(UIUtils.spacing12),
                bottomRight: Radius.circular(UIUtils.spacing12),
              ),
            ),
            child: TextFormField(
              controller: controller,
              readOnly: readOnly,
              onTap: onTap,
              maxLines: maxLines,
              keyboardType: keyboardType,
              obscureText: obscureText,
              inputFormatters: inputFormatters,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: UIUtils.spacing16,
                  vertical: maxLines > 1 ? 12 * UIUtils.heightMultiplier : 0,
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.white,
                    width: 1 * UIUtils.widthMultiplier,
                  ),
                  borderRadius: BorderRadius.circular(UIUtils.spacing12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.white,
                    width: 1 * UIUtils.widthMultiplier,
                  ),
                  borderRadius: BorderRadius.circular(UIUtils.spacing12),
                ),
                hintText: hintText,
                hintStyle: TextStyle(
                  color: Colors.grey.shade400,
                  fontFamily: AppTheme.bodyFontFamily,
                  fontSize: UIUtils.responsiveFontSize(14),
                ),
                prefixIcon: prefixIcon,
                suffixIcon: suffixIcon,
              ),
              style: TextStyle(
                color: Colors.black,
                fontFamily: AppTheme.bodyFontFamily,
                fontSize: UIUtils.responsiveFontSize(15),
              ),
              cursorColor: const Color(0xFF00A886),
            ),
          ),
        ],
      ),
        ),
        if (subHint != null) ...[
          const SizedBox(height: 5),
          SizedBox(
            width: fieldWidth,
            child: Text(
              subHint!,
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: UIUtils.responsiveFontSize(12),
                fontFamily: AppTheme.bodyFontFamily,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
