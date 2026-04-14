import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/features/onboarding/models/onboarding_data.dart';
import 'complete_profile_2.dart';

class CompleteProfile1 extends StatefulWidget {
  const CompleteProfile1({super.key});

  @override
  State<CompleteProfile1> createState() => _CompleteProfile1State();
}

class _CompleteProfile1State extends State<CompleteProfile1> {
  final TextEditingController occupationController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController birthdayController = TextEditingController();

  late OnboardingData onboardingData;
  bool termsAccepted = false;

  @override
  void initState() {
    super.initState();
    onboardingData = OnboardingData();
    occupationController.addListener(_updateOccupation);
    genderController.addListener(_updateGender);
  }

  @override
  void dispose() {
    occupationController.dispose();
    genderController.dispose();
    birthdayController.dispose();
    super.dispose();
  }

  void _updateOccupation() {
    onboardingData = onboardingData.copyWith(
      occupation: occupationController.text,
    );
  }

  void _updateGender() {
    setState(() {
      onboardingData = onboardingData.copyWith(
        gender: genderController.text,
      );
    });
  }

  bool get isValid => onboardingData.isStep1Valid && termsAccepted;

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      backgroundColor: const Color(0xFF282632),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: UIUtils.spacing24,
              vertical: UIUtils.spacing16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                UIUtils.verticalSpace(40 * UIUtils.heightMultiplier), // ~40
                // Header section
                FadeInWidget(
                  duration: const Duration(milliseconds: 700),
                  delay: const Duration(milliseconds: 200),
                  slideOffset: const Offset(0.0, -0.4),
                  child: Column(
                    children: [
                      // Title
                      Text(
                        "You're almost there!",
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: UIUtils.responsiveFontSize(28),
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      UIUtils.verticalSpace(16 * UIUtils.heightMultiplier),

                      // Subtitle with highlighted text
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: UIUtils.responsiveFontSize(16),
                            color: Colors.white70,
                            height: 1.4,
                          ),
                          children: [
                            const TextSpan(
                              text: "The information below stays ",
                            ),
                            TextSpan(
                              text: "PRIVATE",
                              style: TextStyle(
                                color: const Color(0xFF4CD964),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const TextSpan(
                              text: "\nand won't be visible on your profile.",
                            ),
                          ],
                        ),
                      ),

                      UIUtils.verticalSpace(24 * UIUtils.heightMultiplier),

                      // Description
                      Text(
                        "Share a little about you !",
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: UIUtils.responsiveFontSize(18),
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                UIUtils.verticalSpace(40 * UIUtils.heightMultiplier),

                // Form fields
                _buildFormFields(),

                UIUtils.verticalSpace(40 * UIUtils.heightMultiplier), // ~40
                // Terms and conditions
                FadeInWidget(
                  duration: const Duration(milliseconds: 700),
                  delay: const Duration(milliseconds: 1400),
                  slideOffset: const Offset(0.0, 0.4),
                  child: TermsCheckbox(
                    value: termsAccepted,
                    onChanged: (value) {
                      setState(() {
                        termsAccepted = value ?? false;
                      });
                    },
                  ),
                ),

                UIUtils.verticalSpace(50 * UIUtils.heightMultiplier), // ~50
                // Continue button
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FadeInWidget(
                      duration: const Duration(milliseconds: 700),
                      delay: const Duration(milliseconds: 1600),
                      slideOffset: const Offset(0.0, 0.4),
                      child: ContinueButton(
                        isEnabled: isValid,
                        onPressed: _navigateToNextScreen,
                      ),
                    ),
                  ],
                ),

                UIUtils.verticalSpace16,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        // Occupation field
        FadeInWidget(
          duration: const Duration(milliseconds: 700),
          delay: const Duration(milliseconds: 600),
          slideOffset: const Offset(0.0, 0.4),
          child: CustomFormField(
            label: "Occupation",
            controller: occupationController,
            hintText: "Besides changing the world",
          ),
        ),

        UIUtils.verticalSpace24,

        // Gender text field
        FadeInWidget(
          duration: const Duration(milliseconds: 700),
          delay: const Duration(milliseconds: 800),
          slideOffset: const Offset(0.0, 0.4),
          child: CustomFormField(
            label: "Gender",
            controller: genderController,
            hintText: "e.g. Male, Female, Non-binary…",
          ),
        ),

        UIUtils.verticalSpace24,

        // Birthday field
        FadeInWidget(
          duration: const Duration(milliseconds: 700),
          delay: const Duration(milliseconds: 1000),
          slideOffset: const Offset(0.0, 0.4),
          child: CustomFormField(
            label: "Birthday",
            controller: birthdayController,
            hintText: "DD/MM/YYYY",
            readOnly: true,
            suffixIcon: Icon(
              Icons.calendar_today,
              color: Colors.white.withOpacity(0.7),
              size: UIUtils.iconSizeMedium,
            ),
            onTap: () async {
              final DateTime? picked = await showDatePicker(
                context: context,
                initialDate: onboardingData.birthday ?? DateTime.now(),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: ColorScheme.light(
                        primary: const Color(0xFFD4AF37),
                        onPrimary: Colors.white,
                        onSurface: Colors.black,
                      ),
                      textButtonTheme: TextButtonThemeData(
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFFD4AF37),
                        ),
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (picked != null && picked != onboardingData.birthday) {
                setState(() {
                  onboardingData = onboardingData.copyWith(birthday: picked);
                  birthdayController.text = _formatDate(picked);
                });
              }
            },
          ),
        ),
      ],
    );
  }

  void _navigateToNextScreen() {
    if (isValid) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => CompleteProfile2(initialData: onboardingData),
        ),
      );
    }
  }
}
