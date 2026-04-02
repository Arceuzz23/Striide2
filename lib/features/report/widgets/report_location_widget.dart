import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';
import 'package:striide_flutter/core/theme/app_theme.dart';

class ReportLocationWidget extends StatelessWidget {
  final String address;
  final bool isLoadingAddress;
  final VoidCallback onChangeLocation;

  const ReportLocationWidget({
    super.key,
    required this.address,
    required this.isLoadingAddress,
    required this.onChangeLocation,
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFb8b8b8),
        borderRadius: BorderRadius.circular(UIUtils.spacing8),
      ),
      child: Padding(
        padding: EdgeInsets.all(UIUtils.spacing16),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: Colors.black.withOpacity(0.7),
                  size: UIUtils.iconSizeMedium,
                ),
                UIUtils.horizontalSpace12,
                Expanded(
                  child:
                      isLoadingAddress
                          ? Row(
                            children: [
                              SizedBox(
                                width: UIUtils.spacing16,
                                height: UIUtils.spacing16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2 * UIUtils.widthMultiplier,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Color(0xFF590bbe),
                                      ),
                                ),
                              ),
                              UIUtils.horizontalSpace8,
                              Text(
                                'Loading address...',
                                style: TextStyle(
                                  color: Colors.black.withOpacity(0.5),
                                  fontSize: UIUtils.responsiveFontSize(14),
                                  fontFamily: AppTheme.bodyFontFamily,
                                ),
                              ),
                            ],
                          )
                          : Text(
                            address,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: UIUtils.responsiveFontSize(14),
                              fontFamily: AppTheme.bodyFontFamily,
                            ),
                          ),
                ),
              ],
            ),
            UIUtils.verticalSpace12,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onChangeLocation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF590bbe),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      6 * UIUtils.widthMultiplier,
                    ),
                  ),
                  padding: EdgeInsets.symmetric(vertical: UIUtils.spacing12),
                ),
                child: Text(
                  'Change location',
                  style: TextStyle(
                    fontSize: UIUtils.responsiveFontSize(14),
                    fontFamily: AppTheme.bodyFontFamily,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
