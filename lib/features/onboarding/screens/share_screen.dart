import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:share_plus/share_plus.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:url_launcher/url_launcher.dart';

class ShareScreen extends StatefulWidget {
  const ShareScreen({super.key});

  @override
  State<ShareScreen> createState() => _ShareScreenState();
}

class _ShareScreenState extends State<ShareScreen> {
  bool _isLinkCopied = false;
  final String _inviteLink = "https://striide.app/invite/12345";
  final String _inviteMessage =
      "Join me on Striide! 🏃‍♂️\n\nIt's a great way to connect and explore together.\n\nDownload the Striide app from your app store: https://striide.app/invite/12345\n\nSee you there! 🎉";

  void _copyInviteLink() {
    Clipboard.setData(ClipboardData(text: _inviteLink));
    setState(() {
      _isLinkCopied = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Invite link copied to clipboard!'),
        backgroundColor: Color(0xFF00A886),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLinkCopied = false;
        });
      }
    });
  }

  void _shareViaWhatsApp() async {
    final String encodedMessage = Uri.encodeComponent(_inviteMessage);
    final Uri whatsappUrl = Uri.parse("whatsapp://send?text=$encodedMessage");
    final Uri whatsappWebUrl = Uri.parse("https://wa.me/?text=$encodedMessage");

    try {
      if (await canLaunchUrl(whatsappUrl)) {
        await launchUrl(whatsappUrl);
      } else {
        // Fallback to WhatsApp Web
        await launchUrl(whatsappWebUrl, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      // Final fallback to web version
      try {
        await launchUrl(whatsappWebUrl, mode: LaunchMode.externalApplication);
      } catch (e) {
        _showErrorDialog(
          "Could not open WhatsApp. Please try sharing manually.",
        );
      }
    }
  }

  void _shareViaTwitter() async {
    final String encodedMessage = Uri.encodeComponent(_inviteMessage);
    final Uri twitterAppUrl = Uri.parse(
      "twitter://post?message=$encodedMessage",
    );
    final Uri twitterWebUrl = Uri.parse(
      "https://twitter.com/intent/tweet?text=$encodedMessage",
    );

    try {
      if (await canLaunchUrl(twitterAppUrl)) {
        await launchUrl(twitterAppUrl);
      } else {
        // Fallback to Twitter web
        await launchUrl(twitterWebUrl, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      // Final fallback to web version
      try {
        await launchUrl(twitterWebUrl, mode: LaunchMode.externalApplication);
      } catch (e) {
        _showErrorDialog(
          "Could not open Twitter. Please try sharing manually.",
        );
      }
    }
  }

  void _shareViaEmail() async {
    final Uri emailUri = Uri.parse(
      "mailto:?subject=Join me on Striide&body=$_inviteMessage",
    );

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      } else {
        // Fallback to generic share
        await Share.share(_inviteMessage, subject: "Join me on Striide!");
      }
    } catch (e) {
      // Final fallback to generic share
      try {
        await Share.share(_inviteMessage, subject: "Join me on Striide!");
      } catch (e) {
        _showErrorDialog(
          "Could not open email client. Please try sharing manually.",
        );
      }
    }
  }

  void _shareViaFacebook() async {
    final String encodedMessage = Uri.encodeComponent(_inviteMessage);
    final Uri facebookAppUrl = Uri.parse(
      "fb://facewebmodal/f?href=https://www.facebook.com/sharer/sharer.php?u=$encodedMessage",
    );
    final Uri facebookWebUrl = Uri.parse(
      "https://www.facebook.com/sharer/sharer.php?u=${Uri.encodeComponent(_inviteLink)}&quote=$encodedMessage",
    );

    try {
      if (await canLaunchUrl(facebookAppUrl)) {
        await launchUrl(facebookAppUrl);
      } else {
        // Fallback to Facebook web
        await launchUrl(facebookWebUrl, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      // Final fallback to generic share
      try {
        await Share.share(_inviteMessage, subject: "Join me on Striide!");
      } catch (e) {
        _showErrorDialog(
          "Could not open Facebook. Please try sharing manually.",
        );
      }
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder:
          (context) => FadeInWidget(
            duration: AppAnimations.fastDuration,
            child: AlertDialog(
              title: const Text("Sharing Error"),
              content: Text(message),
              backgroundColor: const Color(0xFF33333b),
              titleTextStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              contentTextStyle: const TextStyle(color: Colors.white),
              actions: [
                AnimatedButton(
                  child: TextButton(
                    onPressed: null,
                    child: const Text(
                      "OK",
                      style: TextStyle(color: Color(0xFFD4AF37)),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
    );
  }

  void _navigateToHomeScreen() {
    AppRouter.goToHome(context);
  }

  @override
  Widget build(BuildContext context) {
    double heightMultiplier = MediaQuery.of(context).size.height / 852;
    double widthMultiplier = MediaQuery.of(context).size.width / 393;

    return Scaffold(
      backgroundColor: const Color(0xFF282632),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 24.0 * widthMultiplier,
              vertical: 16.0 * heightMultiplier,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 30 * heightMultiplier),
                // Header
                _buildHeader(widthMultiplier),
                SizedBox(height: 16 * heightMultiplier),
                _buildInfoContainer(heightMultiplier, widthMultiplier),
                SizedBox(height: 80 * heightMultiplier),
                // Share section
                _buildShareSection(heightMultiplier, widthMultiplier),
                SizedBox(height: 120 * heightMultiplier),
                // Start striding button
                _buildStartStrideButton(heightMultiplier, widthMultiplier),
                SizedBox(height: 16 * heightMultiplier),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(double widthMultiplier) {
    return FadeInWidget(
      duration: AppAnimations.normalDuration,
      delay: const Duration(milliseconds: 100),
      slideOffset: const Offset(0.0, -0.3),
      child: ShaderMask(
        shaderCallback:
            (bounds) => const LinearGradient(
              colors: [Color(0xFFD4AF37), Color(0xFFE9D172)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ).createShader(bounds),
        child: Text(
          "Let's Connect",
          style: TextStyle(
            fontSize: 28 * widthMultiplier,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: "Montserrat",
          ),
        ),
      ),
    );
  }

  Widget _buildInfoContainer(double heightMultiplier, double widthMultiplier) {
    return FadeInWidget(
      duration: AppAnimations.normalDuration,
      delay: const Duration(milliseconds: 300),
      slideOffset: const Offset(0.0, 0.3),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16 * widthMultiplier,
          vertical: 12 * heightMultiplier,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF33333b),
          borderRadius: BorderRadius.circular(12 * widthMultiplier),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          "For Striide to work the way it's meant to, your friends need to be here too. Let's get them all on board!",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18 * widthMultiplier,
            color: Colors.white,
            fontFamily: "Nunito",
            height: 1.3,
          ),
        ),
      ),
    );
  }

  Widget _buildShareSection(double heightMultiplier, double widthMultiplier) {
    return FadeInWidget(
      duration: AppAnimations.normalDuration,
      delay: const Duration(milliseconds: 500),
      slideOffset: const Offset(0.0, 0.3),
      child: Column(
        children: [
          Text(
            "It's powerful when shared",
            style: TextStyle(
              fontSize: 22 * widthMultiplier,
              color: Colors.white,
              fontFamily: "Nunito",
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 24 * heightMultiplier),
          // Sharing options
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10 * widthMultiplier),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FadeInWidget(
                  duration: AppAnimations.fastDuration,
                  delay: const Duration(milliseconds: 600),
                  slideOffset: const Offset(0.0, 0.2),
                  child: _buildShareButton(
                    icon: "assets/icons/wa.svg",
                    isSvg: true,
                    size: 25,
                    onTap: _shareViaWhatsApp,
                    heightMultiplier: heightMultiplier,
                    widthMultiplier: widthMultiplier,
                  ),
                ),
                FadeInWidget(
                  duration: AppAnimations.fastDuration,
                  delay: const Duration(milliseconds: 700),
                  slideOffset: const Offset(0.0, 0.2),
                  child: _buildShareButton(
                    icon: "assets/icons/x.png",
                    isSvg: false,
                    size: 30,
                    onTap: _shareViaTwitter,
                    heightMultiplier: heightMultiplier,
                    widthMultiplier: widthMultiplier,
                  ),
                ),
                FadeInWidget(
                  duration: AppAnimations.fastDuration,
                  delay: const Duration(milliseconds: 800),
                  slideOffset: const Offset(0.0, 0.2),
                  child: _buildShareButton(
                    icon: "assets/icons/mail.svg",
                    isSvg: true,
                    size: 35,
                    onTap: _shareViaEmail,
                    heightMultiplier: heightMultiplier,
                    widthMultiplier: widthMultiplier,
                  ),
                ),
                FadeInWidget(
                  duration: AppAnimations.fastDuration,
                  delay: const Duration(milliseconds: 900),
                  slideOffset: const Offset(0.0, 0.2),
                  child: _buildShareButton(
                    icon: "assets/icons/facebook.svg",
                    isSvg: true,
                    size: 40,
                    onTap: _shareViaFacebook,
                    heightMultiplier: heightMultiplier,
                    widthMultiplier: widthMultiplier,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 30 * heightMultiplier),
          // Copy invite link button
          _buildCopyLinkButton(heightMultiplier, widthMultiplier),
        ],
      ),
    );
  }

  Widget _buildCopyLinkButton(double heightMultiplier, double widthMultiplier) {
    return FadeInWidget(
      duration: AppAnimations.normalDuration,
      delay: const Duration(milliseconds: 1000),
      slideOffset: const Offset(0.0, 0.3),
      child: AnimatedButton(
        duration: AppAnimations.fastDuration,
        scaleValue: 0.95,
        onPressed: _copyInviteLink,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 54 * heightMultiplier,
          width: 190 * widthMultiplier,
          decoration: BoxDecoration(
            color:
                _isLinkCopied
                    ? const Color(0xFF007C64)
                    : const Color(0xFF00A886),
            borderRadius: BorderRadius.circular(10 * widthMultiplier),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00A886).withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _isLinkCopied ? Icons.check : Icons.link,
                  color: Colors.white,
                  size: 20 * widthMultiplier,
                ),
                SizedBox(width: 8 * widthMultiplier),
                Text(
                  _isLinkCopied ? "Copied!" : "Copy Invite Link",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16 * widthMultiplier,
                    fontFamily: "Nunito",
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStartStrideButton(
    double heightMultiplier,
    double widthMultiplier,
  ) {
    return FadeInWidget(
      duration: AppAnimations.normalDuration,
      delay: const Duration(milliseconds: 1200),
      slideOffset: const Offset(0.0, 0.3),
      child: AnimatedButton(
        duration: AppAnimations.fastDuration,
        scaleValue: 0.96,
        onPressed: _navigateToHomeScreen,
        child: Container(
          height: 56 * heightMultiplier,
          width: 323 * widthMultiplier,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6B18D8), Color(0xFF8442E0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12 * widthMultiplier),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6B18D8).withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Start Striiding",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20 * widthMultiplier,
                    fontFamily: "Nunito",
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 8 * widthMultiplier),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 22 * widthMultiplier,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildShareButton({
    required String icon,
    required bool isSvg,
    required double size,
    required VoidCallback onTap,
    required double heightMultiplier,
    required double widthMultiplier,
  }) {
    return AnimatedButton(
      duration: AppAnimations.fastDuration,
      scaleValue: 0.9,
      onPressed: onTap,
      child: Container(
        height: 65 * heightMultiplier,
        width: 65 * widthMultiplier,
        decoration: BoxDecoration(
          color: const Color(0xFF33333b),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child:
              isSvg
                  ? SvgPicture.asset(
                    icon,
                    height: size * heightMultiplier,
                    width: size * widthMultiplier,
                    fit: BoxFit.contain,
                  )
                  : Image.asset(
                    icon,
                    height: size * heightMultiplier,
                    width: size * widthMultiplier,
                    fit: BoxFit.contain,
                  ),
        ),
      ),
    );
  }
}
