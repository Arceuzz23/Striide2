import 'package:flutter/material.dart';
import '../../../../core/theme/report_theme.dart';
import '../../../../core/utils/ui_utils.dart';

/// Reusable widget for displaying report description
class ReportDescriptionSection extends StatelessWidget {
  final String description;
  final String title;

  const ReportDescriptionSection({
    super.key,
    required this.description,
    this.title = 'Description',
  });

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);
    
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(title, style: ReportTheme.descriptionTitleStyle),
        ),
        UIUtils.verticalSpace8,
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            description.isNotEmpty ? description : 'No description provided',
            style:
                description.isNotEmpty
                    ? ReportTheme.descriptionBodyStyle
                    : ReportTheme.noMediaStyle,
          ),
        ),
      ],
    );
  }
}
