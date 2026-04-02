import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';

class CustomDropdownField extends StatelessWidget {
  final String label;
  final String? value;
  final String hintText;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  const CustomDropdownField({
    super.key,
    required this.label,
    this.value,
    required this.hintText,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      height: 72 * UIUtils.heightMultiplier,
      width: 329 * UIUtils.widthMultiplier,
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
          // Label header
          Container(
            height: 32 * UIUtils.heightMultiplier,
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

          // Dropdown area
          Container(
            height: 40 * UIUtils.heightMultiplier,
            padding: EdgeInsets.symmetric(horizontal: UIUtils.spacing16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(UIUtils.spacing12),
                bottomRight: Radius.circular(UIUtils.spacing12),
              ),
              color: Colors.white,
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value?.isNotEmpty == true ? value : null,
                hint: Text(
                  hintText,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontFamily: AppTheme.bodyFontFamily,
                    fontSize: UIUtils.responsiveFontSize(14),
                  ),
                ),
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: const Color(0xFF00A886),
                  size: UIUtils.iconSizeMedium,
                ),
                dropdownColor: Colors.white,
                onChanged: onChanged,
                items:
                    options.map<DropdownMenuItem<String>>((String option) {
                      return DropdownMenuItem<String>(
                        value: option,
                        child: Text(
                          option,
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: AppTheme.bodyFontFamily,
                            fontSize: UIUtils.responsiveFontSize(14),
                          ),
                        ),
                      );
                    }).toList(),
                padding: EdgeInsets.zero,
                menuMaxHeight: 200 * UIUtils.heightMultiplier,
                alignment: Alignment.centerLeft,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
