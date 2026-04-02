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
  final TextEditingController birthdayController = TextEditingController();

  static const _genderOptions = [
    'Male',
    'Female',
    'Non-binary',
    'Prefer not to say',
  ];

  late OnboardingData onboardingData;
  bool termsAccepted = false;

  @override
  void initState() {
    super.initState();
    onboardingData = OnboardingData();
    occupationController.addListener(_updateOccupation);
  }

  @override
  void dispose() {
    occupationController.dispose();
    birthdayController.dispose();
    super.dispose();
  }

  void _updateOccupation() {
    onboardingData = onboardingData.copyWith(
      occupation: occupationController.text,
    );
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

        // Gender dropdown
        FadeInWidget(
          duration: const Duration(milliseconds: 700),
          delay: const Duration(milliseconds: 800),
          slideOffset: const Offset(0.0, 0.4),
          child: _buildGenderDropdown(),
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
            hintText: "DD/MM",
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

  Widget _buildGenderDropdown() {
    return Container(
      width: 329 * UIUtils.widthMultiplier,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(UIUtils.spacing12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: UIUtils.spacing8,
            offset: Offset(0, 2 * UIUtils.heightMultiplier),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 32 * UIUtils.heightMultiplier,
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: UIUtils.spacing16,
              vertical: 6 * UIUtils.heightMultiplier,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(UIUtils.spacing12),
                topRight: Radius.circular(UIUtils.spacing12),
              ),
              color: const Color(0xFF00A886),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Gender',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: UIUtils.responsiveFontSize(14),
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Nunito',
                ),
              ),
            ),
          ),
          Container(
            height: 40 * UIUtils.heightMultiplier,
            padding: EdgeInsets.symmetric(horizontal: UIUtils.spacing16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(UIUtils.spacing12),
                bottomRight: Radius.circular(UIUtils.spacing12),
              ),
              color: Colors.white,
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: onboardingData.gender.isEmpty ? null : onboardingData.gender,
                hint: Text(
                  'Select gender',
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontFamily: 'Nunito',
                    fontSize: UIUtils.responsiveFontSize(14),
                  ),
                ),
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: const Color(0xFF00A886),
                  size: UIUtils.iconSizeMedium,
                ),
                dropdownColor: Colors.white,
                onChanged: (value) {
                  setState(() {
                    onboardingData = onboardingData.copyWith(gender: value ?? '');
                  });
                },
                items: _genderOptions.map<DropdownMenuItem<String>>((String option) {
                  return DropdownMenuItem<String>(
                    value: option,
                    child: Text(
                      option,
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Nunito',
                        fontSize: UIUtils.responsiveFontSize(14),
                      ),
                    ),
                  );
                }).toList(),
                padding: EdgeInsets.zero,
                menuMaxHeight: 200 * UIUtils.heightMultiplier,
                alignment: Alignment.centerLeft,
              ),
            ),
          ),
        ],
      ),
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
