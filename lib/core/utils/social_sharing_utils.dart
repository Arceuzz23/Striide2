import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

class SocialSharingUtils {
  /// Share via WhatsApp with fallback to web version
  static Future<void> shareViaWhatsApp(
    String message,
    BuildContext context,
  ) async {
    final String encodedMessage = Uri.encodeComponent(message);

    // Try multiple WhatsApp URL schemes
    final List<Uri> appUrls = [
      Uri.parse("whatsapp://send?text=$encodedMessage"),
      Uri.parse(
        "whatsapp://send/?text=$encodedMessage",
      ), // Alternative with slash
    ];

    final Uri webUrl = Uri.parse("https://wa.me/?text=$encodedMessage");

    bool appLaunched = false;

    // Try to launch WhatsApp app
    for (final appUrl in appUrls) {
      try {
        if (await canLaunchUrl(appUrl)) {
          await launchUrl(appUrl, mode: LaunchMode.externalApplication);
          appLaunched = true;
          break;
        }
      } catch (e) {
        // Continue to next app URL
        continue;
      }
    }

    // If no app was launched, try web version
    if (!appLaunched) {
      try {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      } catch (e) {
        _showErrorMessage(
          context,
          "Could not open WhatsApp. Please try sharing manually.",
        );
      }
    }
  }

  /// Share via Twitter/X with fallback to web version
  static Future<void> shareViaTwitter(
    String message,
    BuildContext context,
  ) async {
    final String encodedMessage = Uri.encodeComponent(message);

    // Try multiple URL schemes for Twitter/X
    final List<Uri> appUrls = [
      Uri.parse(
        "twitter://post?text=$encodedMessage",
      ), // Fixed: use 'text' instead of 'message'
      Uri.parse("x://post?text=$encodedMessage"), // X app support
    ];

    final Uri webUrl = Uri.parse(
      "https://twitter.com/intent/tweet?text=$encodedMessage",
    );

    bool appLaunched = false;

    // Try to launch native apps first
    for (final appUrl in appUrls) {
      try {
        if (await canLaunchUrl(appUrl)) {
          await launchUrl(appUrl, mode: LaunchMode.externalApplication);
          appLaunched = true;
          break;
        }
      } catch (e) {
        // Continue to next app URL
        continue;
      }
    }

    // If no app was launched, try web version
    if (!appLaunched) {
      try {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      } catch (e) {
        _showErrorMessage(
          context,
          "Could not open Twitter/X. Please try sharing manually.",
        );
      }
    }
  }

  /// Share via Email with fallback to generic share
  static Future<void> shareViaEmail(
    String message,
    String subject,
    BuildContext context,
  ) async {
    final Uri emailUri = Uri.parse(
      "mailto:?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(message)}",
    );

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      } else {
        // Fallback to generic share
        await Share.share(message, subject: subject);
      }
    } catch (e) {
      // Final fallback to generic share
      try {
        await Share.share(message, subject: subject);
      } catch (e) {
        _showErrorMessage(
          context,
          "Could not open email client. Please try sharing manually.",
        );
      }
    }
  }

  /// Share via Facebook with fallback to web version
  static Future<void> shareViaFacebook(
    String message,
    String? link,
    BuildContext context,
  ) async {
    final String encodedMessage = Uri.encodeComponent(message);
    final String shareUrl =
        link ?? 'https://striide.com'; // Default URL if none provided

    // Try multiple Facebook URL schemes
    final List<Uri> appUrls = [
      Uri.parse("fb://share?text=$encodedMessage"), // Simple share
      Uri.parse("facebook://share?text=$encodedMessage"), // Alternative scheme
      Uri.parse(
        "fb://facewebmodal/f?href=${Uri.encodeComponent(shareUrl)}",
      ), // Web modal
    ];

    final Uri webUrl = Uri.parse(
      "https://www.facebook.com/sharer/sharer.php?u=${Uri.encodeComponent(shareUrl)}&quote=$encodedMessage",
    );

    bool appLaunched = false;

    // Try to launch native Facebook app
    for (final appUrl in appUrls) {
      try {
        if (await canLaunchUrl(appUrl)) {
          await launchUrl(appUrl, mode: LaunchMode.externalApplication);
          appLaunched = true;
          break;
        }
      } catch (e) {
        // Continue to next app URL
        continue;
      }
    }

    // If no app was launched, try web version or generic share
    if (!appLaunched) {
      try {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      } catch (e) {
        // Final fallback to generic share
        try {
          await Share.share(message, subject: "Join me on Striide!");
        } catch (e) {
          _showErrorMessage(
            context,
            "Could not open Facebook. Please try sharing manually.",
          );
        }
      }
    }
  }

  /// Generic share fallback
  static Future<void> shareGeneric(
    String message,
    String subject,
    BuildContext context,
  ) async {
    try {
      await Share.share(message, subject: subject);
    } catch (e) {
      _showErrorMessage(context, "Could not share. Please try again.");
    }
  }

  /// Check if a URL can be launched
  static Future<bool> canLaunchUrlSafely(String url) async {
    try {
      final uri = Uri.parse(url);
      return await canLaunchUrl(uri);
    } catch (e) {
      return false;
    }
  }

  /// Launch URL with error handling
  static Future<bool> launchUrlSafely(
    String url, {
    LaunchMode mode = LaunchMode.platformDefault,
  }) async {
    try {
      final uri = Uri.parse(url);
      return await launchUrl(uri, mode: mode);
    } catch (e) {
      return false;
    }
  }

  /// Show error message using SnackBar
  static void _showErrorMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Show success message using SnackBar
  static void showSuccessMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF00A886),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
