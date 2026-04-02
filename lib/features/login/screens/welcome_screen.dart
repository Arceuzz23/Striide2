import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/features/login/widgets/welcome_text.dart';
import 'package:striide_flutter/features/login/widgets/custom_button.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  void initState() {
    super.initState();
    AppLogger.info('AuthScreen initialized');
  }

  @override
  void dispose() {
    AppLogger.info('AuthScreen disposed');
    super.dispose();
  }

  void _navigateToLogin() {
    AppLogger.userAction('Sign In button clicked');
    AppLogger.navigation('AuthScreen', 'LoginScreen');
    context.push('/login');
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      body: GradientContainer(
        child: SafeArea(
          child: Padding(
            padding: UIUtils.responsiveHorizontalPaddingInsets,
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: UIUtils.safeAreaHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UIUtils.verticalSpace(
                      UIUtils.isMobile
                          ? UIUtils.screenHeight * 0.05
                          : UIUtils.screenHeight * 0.1,
                    ),
                    FadeInWidget(
                      duration: const Duration(milliseconds: 600),
                      delay: const Duration(milliseconds: 100),
                      slideOffset: const Offset(0.0, 0.3),
                      child: const WelcomeText(),
                    ),
                    UIUtils.verticalSpace(
                      UIUtils.isMobile
                          ? UIUtils.screenHeight * 0.08
                          : UIUtils.screenHeight * 0.1,
                    ),
                    StaggeredList(
                      itemDelay: const Duration(milliseconds: 150),
                      itemDuration: const Duration(milliseconds: 500),
                      children: [
                        AnimatedButton(
                          child: CustomButton(
                            text: 'Continue with Email',
                            onPressed: _navigateToLogin,
                            isPrimary: true,
                            width: UIUtils.screenWidth * 0.8,
                            height: UIUtils.screenHeight * 0.08,
                          ),
                        ),
                      ],
                    ),
                    UIUtils.verticalSpace(
                      UIUtils.isMobile
                          ? UIUtils.screenHeight * 0.03
                          : UIUtils.screenHeight * 0.05,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
