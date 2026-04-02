import 'package:flutter/material.dart';
import 'package:striide_flutter/features/profile/models/profile_model.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';

class LocationInfoWidget extends StatelessWidget {
  final ProfileModel profile;

  const LocationInfoWidget({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);
    final locations = profile.locationInfo;

    if (locations.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: UIUtils.spacing24),
      padding: EdgeInsets.all(UIUtils.spacing20),
      decoration: BoxDecoration(
        color: const Color(0xFF3F3F4A),
        borderRadius: BorderRadius.circular(UIUtils.spacing12),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        runAlignment: WrapAlignment.center,
        spacing: UIUtils.spacing16,
        runSpacing: UIUtils.spacing12,
        children:
            locations.map((location) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    location['city'] ?? '',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: UIUtils.responsiveFontSize(14),
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  UIUtils.horizontalSpace(6 * UIUtils.widthMultiplier),
                  Text(
                    location['emoji'] ?? '',
                    style: TextStyle(fontSize: UIUtils.responsiveFontSize(16)),
                  ),
                ],
              );
            }).toList(),
      ),
    );
  }
}
