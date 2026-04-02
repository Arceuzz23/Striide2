import 'package:flutter/material.dart';
import '../../../../core/constants/painter.dart';
import '../../../../core/theme/report_theme.dart';
import '../../../../core/utils/ui_utils.dart';

/// Animated report marker widget with professional zoom effect
class AnimatedReportMarker extends StatefulWidget {
  final double? size;
  final Duration? animationDuration;
  final Duration? animationDelay;
  final Curve? animationCurve;
  final double scaleFrom;
  final double scaleTo;

  const AnimatedReportMarker({
    super.key,
    this.size,
    this.animationDuration,
    this.animationDelay,
    this.animationCurve,
    this.scaleFrom = 1.5,
    this.scaleTo = 1.0,
  });

  @override
  State<AnimatedReportMarker> createState() => _AnimatedReportMarkerState();
}

class _AnimatedReportMarkerState extends State<AnimatedReportMarker>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: widget.animationDuration ?? ReportTheme.markerAnimationDuration,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: widget.scaleFrom,
      end: widget.scaleTo,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: widget.animationCurve ?? ReportTheme.markerAnimationCurve,
      ),
    );

    // Start animation with delay for better visual effect
    Future.delayed(
      widget.animationDelay ?? ReportTheme.markerAnimationDelay,
      () {
        if (mounted) {
          _animationController.forward();
        }
      },
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: CustomPaint(
            size: Size(
              widget.size ?? ReportTheme.markerSize,
              ((widget.size ?? ReportTheme.markerSize) * 1.2758620689655173)
                  .toDouble(),
            ),
            painter: ReportMarkerPainter(),
          ),
        );
      },
    );
  }
}
