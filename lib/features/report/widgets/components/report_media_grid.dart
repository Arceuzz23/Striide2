import 'package:flutter/material.dart';
import '../../../../core/theme/report_theme.dart';
import '../../../../core/utils/report_data_cache.dart';
import '../../../../core/utils/ui_utils.dart';

/// Reusable widget for displaying media attachments in a grid
class ReportMediaGrid extends StatelessWidget {
  final List<String> mediaUrls;

  const ReportMediaGrid({super.key, required this.mediaUrls});

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    if (mediaUrls.isEmpty) {
      return  Align(
        alignment: Alignment.centerLeft,
        child: Text('No media attached', style: ReportTheme.noMediaStyle),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ReportTheme.mediaGridCrossAxisCount,
        crossAxisSpacing: ReportTheme.mediaGridSpacing,
        mainAxisSpacing: ReportTheme.mediaGridSpacing,
        childAspectRatio: ReportTheme.mediaGridAspectRatio,
      ),
      itemCount: mediaUrls.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: ReportTheme.mediaPlaceholder,
            borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
            child: _buildCachedImage(mediaUrls[index]),
          ),
        );
      },
    );
  }

  Widget _buildCachedImage(String url) {
    final cachedImage = ReportDataCache.getCachedImage(url);
    if (cachedImage != null) {
      return Image(
        image: cachedImage,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildErrorPlaceholder(),
      );
    } else {
      // Optimized network image with better caching strategy
      final imageProvider = NetworkImage(url);
      // Cache the image provider immediately
      ReportDataCache.cacheImage(url, imageProvider);
      
      return Image(
        image: imageProvider,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            // Image loaded successfully, trigger cache cleanup if needed
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ReportDataCache.cleanupImageCache();
            });
            return child;
          }
          return _buildLoadingIndicator();
        },
        errorBuilder: (context, error, stackTrace) => _buildErrorPlaceholder(),
      );
    }
  }

  Widget _buildLoadingIndicator() {
    return  Center(
      child: CircularProgressIndicator(
        color: ReportTheme.mediaLoadingIndicator,
        strokeWidth: ReportTheme.loadingIndicatorStrokeWidth,
      ),
    );
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      color: ReportTheme.mediaPlaceholder,
      child:  Icon(
        Icons.broken_image_outlined,
        color: ReportTheme.brokenImageIcon,
        size: ReportTheme.brokenImageIconSize,
      ),
    );
  }
}
