import 'package:flutter/material.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';

class StarRatingWidget extends StatefulWidget {
  final int starCount;
  final int currentRating;
  final ValueChanged<int> onRatingChanged;
  final double? starSize;
  final Color activeColor;
  final Color inactiveColor;

  const StarRatingWidget({
    super.key,
    this.starCount = 5,
    required this.currentRating,
    required this.onRatingChanged,
    this.starSize,
    this.activeColor = const Color(0xFFe3ceff),
    this.inactiveColor = const Color(0xFF424242),
  });

  @override
  State<StarRatingWidget> createState() => _StarRatingWidgetState();
}

class _StarRatingWidgetState extends State<StarRatingWidget> {
  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Container(
      alignment: Alignment.center,
      width: UIUtils.screenWidth * 0.8,
      height: UIUtils.screenHeight * 0.1,
      decoration: BoxDecoration(
        color: const Color(0xFF33323a),
        borderRadius: BorderRadius.circular(
          UIUtils.spacing8 + UIUtils.spacing4,
        ), // ~10
      ),
      padding: EdgeInsets.all(UIUtils.spacing8 + UIUtils.spacing4), // ~10
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          widget.starCount,
          (index) => GestureDetector(
            onTap: () => widget.onRatingChanged(index + 1),
            child: Icon(
              Icons.star_outline_rounded,
              size: widget.starSize ?? UIUtils.starIconSizeLarge,
              color:
                  index < widget.currentRating
                      ? widget.activeColor
                      : widget.inactiveColor,
            ),
          ),
        ),
      ),
    );
  }
}
