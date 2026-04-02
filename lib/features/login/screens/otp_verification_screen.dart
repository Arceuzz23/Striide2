import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OTPVerificationScreen extends StatefulWidget {
  final String email;

  const OTPVerificationScreen({super.key, required this.email});

  @override
  State<OTPVerificationScreen> createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  final supabase = Supabase.instance.client;
  bool _isLoading = false;
  bool _isResending = false;
  int _resendCountdown = 0;
  Timer? _resendTimer;

  @override
  void initState() {
    super.initState();
    _startResendTimer(); // Start timer when screen loads
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    _resendTimer?.cancel();
    super.dispose();
  }

  void _handlePastedText(String pastedText, int currentIndex) {
    // Extract only digits from pasted text
    final digitsOnly = pastedText.replaceAll(RegExp(r'[^0-9]'), '');

    if (digitsOnly.isEmpty) return;

    // Clear all fields first to ensure clean state
    for (var controller in _controllers) {
      controller.clear();
    }

    // Distribute digits across fields starting from index 0
    for (int i = 0; i < digitsOnly.length && i < _controllers.length; i++) {
      _controllers[i].text = digitsOnly[i];
    }

    // If we have 6 digits, trigger verification immediately
    if (digitsOnly.length >= 6) {
      _focusNodes[5].requestFocus();
      // Small delay to ensure UI updates, then auto-verify
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          _verifyOTP();
        }
      });
    } else {
      // Move focus to the next empty field or last field
      final nextIndex =
          digitsOnly.length < _controllers.length
              ? digitsOnly.length
              : _controllers.length - 1;
      _focusNodes[nextIndex].requestFocus();
    }

    setState(() {}); // Rebuild to reflect changes
  }

  void _startResendTimer() {
    setState(() {
      _resendCountdown = 30; // 30 second countdown
    });

    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _resendCountdown--;
        });

        if (_resendCountdown <= 0) {
          timer.cancel();
        }
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      body: GradientContainer(
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: UIUtils.responsiveHorizontalPadding,
                vertical: UIUtils.spacing20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  UIUtils.verticalSpace(UIUtils.screenHeight * 0.1),
                  _buildHeader(),
                  UIUtils.verticalSpace(UIUtils.screenHeight * 0.08),
                  _buildOTPCard(),
                ],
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
      child: Column(
        children: [
          Text(
            "Verify Your Email",
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Inter",
              fontSize: UIUtils.responsiveFontSize(32),
              fontWeight: FontWeight.w700,
              shadows: [
                Shadow(
                  offset: Offset(0, 2 * UIUtils.heightMultiplier),
                  blurRadius: UIUtils.spacing4,
                  color: Colors.black.withOpacity(0.3),
                ),
              ],
            ),
          ),
          UIUtils.verticalSpace8,
          Text(
            "Enter the 6-digit code sent to",
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontFamily: "Inter",
              fontSize: UIUtils.responsiveFontSize(16),
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            widget.email,
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Inter",
              fontSize: UIUtils.responsiveFontSize(16),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOTPCard() {
    return FadeInWidget(
      duration: const Duration(milliseconds: 800),
      delay: const Duration(milliseconds: 300),
      slideOffset: const Offset(0.0, 0.5),
      curve: Curves.easeOutBack,
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(maxWidth: UIUtils.screenWidth * 0.9),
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
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: UIUtils.screenHeight * 0.04,
                bottom: UIUtils.screenHeight * 0.02,
              ),
              child: _buildOTPFields(),
            ),
            UIUtils.verticalSpace(UIUtils.screenHeight * 0.03),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: UIUtils.responsiveSpacing,
              ),
              child: _buildVerifyButton(),
            ),
            UIUtils.verticalSpace(UIUtils.screenHeight * 0.03),
            _buildResendCode(),
            UIUtils.verticalSpace(UIUtils.screenHeight * 0.02),
            _buildBackButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildOTPFields() {
    // Responsive field size that maintains proper proportions
    final fieldSize = UIUtils.spacing48; // Base field size

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: UIUtils.responsiveHorizontalPadding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(6, (index) {
          return Container(
            width: fieldSize,
            height: fieldSize,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(UIUtils.spacing12),
              color: const Color(0xFFFAFBFC),
            ),
            child: KeyboardListener(
              focusNode: FocusNode(),
              onKeyEvent: (KeyEvent event) {
                if (event is KeyDownEvent &&
                    event.logicalKey == LogicalKeyboardKey.backspace) {
                  // Handle backspace key press
                  if (_controllers[index].text.isEmpty && index > 0) {
                    // If current field is empty and backspace is pressed,
                    // move to previous field and clear it
                    _controllers[index - 1].clear();
                    _focusNodes[index - 1].requestFocus();
                  }
                }
              },
              child: TextField(
                controller: _controllers[index],
                focusNode: _focusNodes[index],
                keyboardType: TextInputType.number,
                maxLength: 1,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: UIUtils.responsiveFontSize(18),
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1F2937),
                  fontFamily: "Inter",
                ),
                decoration: const InputDecoration(
                  counterText: "",
                  contentPadding: EdgeInsets.zero,
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) {
                  // Handle paste operation - if value has multiple characters
                  if (value.length > 1) {
                    _handlePastedText(value, index);
                    return;
                  }

                  // Ensure only single digit is kept
                  if (value.length > 1) {
                    _controllers[index].text = value.substring(
                      value.length - 1,
                    );
                    _controllers[index].selection = TextSelection.fromPosition(
                      TextPosition(offset: 1),
                    );
                    return;
                  }

                  if (value.isNotEmpty && index < 5) {
                    // Move to next field when digit is entered
                    _focusNodes[index + 1].requestFocus();
                  } else if (value.isEmpty && index > 0) {
                    // When field becomes empty (after deletion), move to previous field
                    _focusNodes[index - 1].requestFocus();
                  }
                  setState(() {}); // Rebuild to update focus state
                },
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildVerifyButton() {
    final otpCode = _controllers.map((c) => c.text).join();
    final bool isButtonEnabled = !_isLoading && otpCode.length == 6;

    return ElevatedButton(
      onPressed: isButtonEnabled ? _verifyOTP : null,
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
                "Verify Code",
                style: TextStyle(
                  fontSize: UIUtils.responsiveFontSize(16),
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w600,
                ),
              ),
    );
  }

  Widget _buildResendCode() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't receive the code? ",
          style: TextStyle(
            color: const Color(0xFF6B7280),
            fontSize: UIUtils.responsiveFontSize(14),
            fontFamily: "Inter",
          ),
        ),
        GestureDetector(
          onTap: (_isResending || _resendCountdown > 0) ? null : _resendCode,
          child: Text(
            _isResending
                ? "Sending..."
                : _resendCountdown > 0
                ? "Resend in ${_resendCountdown}s"
                : "Resend",
            style: TextStyle(
              color:
                  (_isResending || _resendCountdown > 0)
                      ? const Color(0xFF9CA3AF)
                      : const Color(0xFF8B5CF6),
              fontWeight: FontWeight.bold,
              fontSize: UIUtils.responsiveFontSize(14),
              fontFamily: "Inter",
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackButton() {
    return TextButton(
      onPressed: () => context.go('/auth'),
      child: Text(
        "Back to Email",
        style: TextStyle(
          color: const Color(0xFF6B7280),
          fontWeight: FontWeight.w500,
          fontSize: UIUtils.responsiveFontSize(14),
          fontFamily: "Inter",
        ),
      ),
    );
  }

  Future<void> _verifyOTP() async {
    final otpCode = _controllers.map((c) => c.text).join();

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await supabase.auth.verifyOTP(
        email: widget.email,
        token: otpCode,
        type: OtpType.email,
      );

      if (response.user != null && response.session != null) {
        AppLogger.info('OTP verification successful for user: ${response.user!.id}');

        if (mounted) {
          // Check if the user has completed their profile
          try {
            final profileData =
                await supabase
                    .from('profiles')
                    .select('first_name, last_name')
                    .eq('user_id', response.user!.id)
                    .maybeSingle();

            final hasCompletedProfile =
                profileData != null &&
                profileData['first_name'] != null &&
                profileData['first_name'].toString().isNotEmpty;

            if (mounted) {
              if (hasCompletedProfile) {
                AppRouter.goToHome(context);
              } else {
                AppRouter.goToOnboardingProfile1(context);
              }
            }
          } catch (profileError) {
            AppLogger.error(
              'Profile check failed, going to onboarding: $profileError',
            );
            if (mounted) AppRouter.goToOnboardingProfile1(context);
          }
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Verification failed. Please try again."),
              backgroundColor: Color(0xFFEF4444),
            ),
          );
        }
      }
    } catch (e) {
      AppLogger.error('OTP verification failed: $e');
      if (mounted) {
        String errorMessage = 'Invalid code. Please try again.';

        // Check for specific error types to provide better messages
        if (e.toString().contains('network') ||
            e.toString().contains('connection')) {
          errorMessage = 'Network error. Check your connection.';
        } else if (e.toString().contains('expired')) {
          errorMessage = 'Code expired. Request a new one.';
        } else if (e.toString().contains('invalid') ||
            e.toString().contains('wrong')) {
          errorMessage = 'Invalid code. Please check and try again.';
        } else if (e.toString().contains('rate') ||
            e.toString().contains('too many')) {
          errorMessage = 'Too many attempts. Please wait before trying again.';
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

  Future<void> _resendCode() async {
    if (_resendCountdown > 0) return; // Prevent resend if timer is active

    setState(() {
      _isResending = true;
    });

    try {
      await supabase.auth.signInWithOtp(email: widget.email);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("New verification code sent!"),
            backgroundColor: Color(0xFF10B981),
            duration: Duration(seconds: 3),
          ),
        );

        // Clear existing input
        for (var controller in _controllers) {
          controller.clear();
        }
        _focusNodes[0].requestFocus();

        // Start countdown timer
        _startResendTimer();
      }
    } catch (e) {
      AppLogger.error('Resend OTP failed: $e');
      if (mounted) {
        // Show user-friendly error message instead of technical details
        String errorMessage = "Unable to send code. Please try again.";

        // Check for specific error types to provide better messages
        if (e.toString().contains('network') ||
            e.toString().contains('connection')) {
          errorMessage = "Network error. Check your connection.";
        } else if (e.toString().contains('rate') ||
            e.toString().contains('too many')) {
          errorMessage = "Too many attempts. Please wait before trying again.";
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
          _isResending = false;
        });
      }
    }
  }
}
