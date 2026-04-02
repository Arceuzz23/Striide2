import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/providers/auth_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Shared helper – true for any network-level failure from Supabase.
bool _isNetworkError(Object e) =>
    e is AuthRetryableFetchException ||
    e.toString().contains('SocketException') ||
    e.toString().contains('Failed host lookup');

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      body: GradientContainer(
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: UIUtils.safeAreaHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: UIUtils.responsiveHorizontalPaddingInsets,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildHeader(),
                      const Spacer(flex: 1),
                      _buildAuthCard(),
                      const Spacer(flex: 2),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return FadeInWidget(
      duration: const Duration(milliseconds: 600),
      delay: const Duration(milliseconds: 100),
      slideOffset: const Offset(0.0, -0.3),
      child: Padding(
        padding: EdgeInsets.only(top: UIUtils.screenHeight * 0.08),
        child: Column(
          children: [
            Text(
              "Striide",
              style: TextStyle(
                color: Colors.white,
                fontFamily: "Inter",
                fontSize: UIUtils.responsiveFontSize(48),
                fontWeight: FontWeight.w800,
                letterSpacing: 3 * UIUtils.widthMultiplier,
                shadows: [
                  Shadow(
                    offset: Offset(0, 2 * UIUtils.heightMultiplier),
                    blurRadius: UIUtils.spacing4,
                    color: Colors.black.withOpacity(0.3),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthCard() {
    return FadeInWidget(
      duration: const Duration(milliseconds: 800),
      delay: const Duration(milliseconds: 300),
      slideOffset: const Offset(0.0, 0.5),
      curve: Curves.easeOutBack,
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(maxWidth: UIUtils.screenWidth * 0.9),
        padding: EdgeInsets.all(UIUtils.responsiveSpacing),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIUtils.spacing24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: UIUtils.spacing16 + UIUtils.spacing4, // ~20
              offset: Offset(0, UIUtils.spacing8 + UIUtils.spacing4), // ~10
              spreadRadius:
                  UIUtils.spacing4 + 1 * UIUtils.heightMultiplier, // ~5
            ),
            BoxShadow(
              color: Colors.purple.withOpacity(0.15),
              blurRadius: UIUtils.spacing32 + UIUtils.spacing8, // ~40
              offset: Offset(0, UIUtils.spacing16 + UIUtils.spacing4), // ~20
              spreadRadius:
                  -UIUtils.spacing4 - 1 * UIUtils.heightMultiplier, // ~-5
            ),
          ],
        ),
        child: StaggeredList(
          itemDelay: const Duration(milliseconds: 200),
          itemDuration: const Duration(milliseconds: 600),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildWelcomeText(),
            UIUtils.verticalSpace(UIUtils.screenHeight * 0.04),
            _buildEmailField(),
            UIUtils.verticalSpace(UIUtils.screenHeight * 0.04),
            _buildSendCodeButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeText() {
    return Column(
      children: [
        Text(
          "Welcome to Striide",
          style: TextStyle(
            fontSize: UIUtils.responsiveFontSize(28),
            fontFamily: "Inter",
            fontWeight: FontWeight.w700,
            color: const Color(0xFF2D1B69),
          ),
        ),
        UIUtils.verticalSpace(UIUtils.screenHeight * 0.004),
        Text(
          "Enter your email and we'll send you a 6-digit code",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: UIUtils.responsiveFontSize(14),
            fontFamily: "Inter",
            fontWeight: FontWeight.w400,
            color: const Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField() {
    return TextField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      enabled: !_isLoading,

      style: TextStyle(
        color: const Color(0xFF111827),
        fontFamily: "Inter",
        fontSize: UIUtils.responsiveFontSize(16),
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: "Email",
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UIUtils.spacing16),
          borderSide: BorderSide(
            color: const Color(0xFFE5E7EB),
            width: 1.5 * UIUtils.widthMultiplier,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UIUtils.spacing16),
          borderSide: BorderSide(
            color: const Color(0xFFE5E7EB),
            width: 1.5 * UIUtils.widthMultiplier,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UIUtils.spacing16),
          borderSide: BorderSide(
            color: const Color(0xFF8B5CF6),
            width: 2 * UIUtils.widthMultiplier,
          ),
        ),
        hintText: "Enter your email",
        hintStyle: TextStyle(
          color: const Color(0xFF9CA3AF),
          fontFamily: "Inter",
          fontSize: UIUtils.responsiveFontSize(16),
          fontWeight: FontWeight.w400,
        ),
        contentPadding: EdgeInsets.symmetric(
          vertical: UIUtils.screenHeight * 0.02,
          horizontal: UIUtils.spacing16,
        ),
      ),
    );
  }

  Widget _buildSendCodeButton() {
    final bool isButtonEnabled =
        !_isLoading && _emailController.text.isNotEmpty;

    return ElevatedButton(
      onPressed: isButtonEnabled ? _sendOTP : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF8B5CF6),
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(vertical: UIUtils.screenHeight * 0.018),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UIUtils.spacing16),
        ),
        minimumSize: Size(double.infinity, UIUtils.buttonHeight),
        elevation: 0,
        disabledBackgroundColor: const Color(0xFF8B5CF6).withOpacity(0.5),
      ),
      child:
          _isLoading
              ? SizedBox(
                width: UIUtils.iconSizeMedium,
                height: UIUtils.iconSizeMedium,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2 * UIUtils.widthMultiplier,
                ),
              )
              : Text(
                "Send Code",
                style: TextStyle(
                  fontSize: UIUtils.responsiveFontSize(16),
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w600,
                ),
              ),
    );
  }

  Future<void> _sendOTP() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _isLoading = true;
    });

    final email = _emailController.text.trim();

    try {
      await AuthService.sendEmailOTP(email);

      if (mounted) {
        context.go('/otp-verification', extra: email);
      }
    } catch (e) {
      AppLogger.error('Send OTP failed: $e');
      if (mounted) {
        String errorMessage;

        if (_isNetworkError(e)) {
          errorMessage = 'No internet connection. Please check your network and try again.';
        } else if (e is AuthException) {
          final msg = e.message.toLowerCase();
          if (msg.contains('invalid') && msg.contains('email')) {
            errorMessage = 'Please enter a valid email address.';
          } else if (msg.contains('rate') || msg.contains('too many')) {
            errorMessage = 'Too many attempts. Please wait before trying again.';
          } else {
            errorMessage = 'Unable to send code. Please try again.';
          }
        } else {
          errorMessage = 'Unable to send code. Please try again.';
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: const Color(0xFFEF4444),
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
