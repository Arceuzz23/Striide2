import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? size;
  final double? iconSize;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;

  const CustomBackButton({
    super.key,
    this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.size,
    this.iconSize,
    this.borderRadius,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    final effectiveSize = size ?? (UIUtils.spacing32 + UIUtils.spacing4);
    final effectiveBackgroundColor = backgroundColor ?? const Color(0xFF33323a);
    final effectiveIconColor = iconColor ?? Colors.white;
    final effectiveIconSize = iconSize ?? UIUtils.iconSizeMedium;
    final effectiveBorderRadius = borderRadius ?? UIUtils.spacing64;

    return Container(
      height: effectiveSize,
      width: effectiveSize,
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
      ),
      child: IconButton(
        onPressed: onPressed ?? () => Navigator.pop(context),
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: effectiveIconColor,
          size: effectiveIconSize,
        ),
        padding: padding ?? EdgeInsets.zero,
      ),
    );
  }
}
