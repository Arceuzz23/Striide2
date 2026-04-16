import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:striide_flutter/features/onboarding/models/onboarding_data.dart';
import 'package:striide_flutter/features/onboarding/services/onboarding_service.dart';
import 'package:striide_flutter/features/onboarding/widgets/bio_popup.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CompleteProfile2 extends StatefulWidget {
  final OnboardingData? initialData;

  const CompleteProfile2({super.key, this.initialData});

  @override
  State<CompleteProfile2> createState() => _CompleteProfile2State();
}

class _CompleteProfile2State extends State<CompleteProfile2> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  late OnboardingData onboardingData;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    onboardingData = widget.initialData ?? OnboardingData();

    // Initialize controllers with existing data
    firstNameController.text = onboardingData.firstName;
    lastNameController.text = onboardingData.lastName;
    usernameController.text = onboardingData.username;
    bioController.text = onboardingData.bio;

    // Add listeners
    firstNameController.addListener(_updateData);
    lastNameController.addListener(_updateData);
    usernameController.addListener(_updateData);
    bioController.addListener(_updateData);
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    usernameController.dispose();
    bioController.dispose();
    super.dispose();
  }

  void _updateData() {
    setState(() {
      onboardingData = onboardingData.copyWith(
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        username: usernameController.text,
        bio: bioController.text,
      );
    });
  }

  void _showBioPopup() {
    showDialog(
      context: context,
      builder:
          (context) => BioPopup(
            initialCities: onboardingData.cities,
            initialEmojis: onboardingData.emojis,
            initialBio: onboardingData.bio,
            onSave: (newCities, newEmojis, newBio) {
              setState(() {
                onboardingData = onboardingData.copyWith(
                  cities: newCities,
                  emojis: newEmojis,
                  bio: newBio,
                );
              });
            },
          ),
    );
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
                        "One last step!",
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
                              text: "The information below will be ",
                            ),
                            TextSpan(
                              text: "PUBLIC",
                              style: TextStyle(
                                color: const Color(0xFFD4AF37),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const TextSpan(
                              text: "\nand will help you connect with people",
                            ),
                          ],
                        ),
                      ),

                      UIUtils.verticalSpace(24 * UIUtils.heightMultiplier),

                      // Description
                      Text(
                        "Let's build your profile !",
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
                // Continue button
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FadeInWidget(
                      duration: const Duration(milliseconds: 700),
                      delay: const Duration(milliseconds: 1400),
                      slideOffset: const Offset(0.0, 0.4),
                      child: ContinueButton(
                        isEnabled: onboardingData.isStep2Valid && !isLoading,
                        onPressed: isLoading ? null : _saveProfileAndNavigate,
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

  bool get _hasValidBioData {
    return onboardingData.cities.any((city) => city.isNotEmpty);
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        // Bio field with popup
        FadeInWidget(
          duration: const Duration(milliseconds: 700),
          delay: const Duration(milliseconds: 600),
          slideOffset: const Offset(0.0, 0.4),
          child: GestureDetector(
            onTap: _showBioPopup,
            child: Container(
              width: 329 * UIUtils.widthMultiplier,
              padding: EdgeInsets.all(UIUtils.spacing16),
              decoration: BoxDecoration(
                color: const Color(0xFF3A3A3A),
                borderRadius: BorderRadius.circular(UIUtils.spacing12),
                border: Border.all(
                  color:
                      _hasValidBioData
                          ? const Color(0xFF00A886)
                          : const Color(0xFFD4AF37),
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        "Bio",
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: UIUtils.responsiveFontSize(16),
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        _hasValidBioData ? Icons.edit : Icons.add,
                        color:
                            _hasValidBioData
                                ? const Color(0xFF00A886)
                                : Colors.white,
                        size: UIUtils.iconSizeMedium,
                      ),
                    ],
                  ),
                  if (_hasValidBioData) ...[
                    UIUtils.verticalSpace(8 * UIUtils.heightMultiplier),
                    Text(
                      _getBioPreview(),
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: UIUtils.responsiveFontSize(14),
                        color: Colors.white70,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),

        UIUtils.verticalSpace24,

        // First Name field
        FadeInWidget(
          duration: const Duration(milliseconds: 700),
          delay: const Duration(milliseconds: 800),
          slideOffset: const Offset(0.0, 0.4),
          child: CustomFormField(
            label: "First name",
            controller: firstNameController,
            hintText: "",
          ),
        ),

        UIUtils.verticalSpace24,

        // Last Name field
        FadeInWidget(
          duration: const Duration(milliseconds: 700),
          delay: const Duration(milliseconds: 1000),
          slideOffset: const Offset(0.0, 0.4),
          child: CustomFormField(
            label: "Last name",
            controller: lastNameController,
            hintText: "",
          ),
        ),

        UIUtils.verticalSpace24,

        // Username field
        FadeInWidget(
          duration: const Duration(milliseconds: 700),
          delay: const Duration(milliseconds: 1200),
          slideOffset: const Offset(0.0, 0.4),
          child: CustomFormField(
            label: "Username",
            controller: usernameController,
            hintText: "Choose a unique username",
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^[a-zA-Z0-9._]*$')),
              LengthLimitingTextInputFormatter(30),
            ],
            subHint: 'Only letters, numbers, . and _ allowed',
          ),
        ),
      ],
    );
  }

  String _getBioPreview() {
    List<String> bioParts = [];

    // Add cities with emojis
    for (int i = 0; i < onboardingData.cities.length; i++) {
      if (onboardingData.cities[i].isNotEmpty) {
        String emoji =
            i < onboardingData.emojis.length ? onboardingData.emojis[i] : '📍';
        bioParts.add('$emoji ${onboardingData.cities[i]}');
      }
    }

    if (bioParts.isEmpty) {
      return "Add cities and emojis to your bio";
    }

    String preview = bioParts.join(' • ');

    // Add bio text if present
    if (onboardingData.bio.isNotEmpty) {
      preview += ' • ${onboardingData.bio}';
    }

    return preview;
  }

  Future<void> _saveProfileAndNavigate() async {
    setState(() {
      isLoading = true;
    });

    try {
      // Validate data
      final errors = OnboardingService.validateProfileData(onboardingData);
      if (errors.isNotEmpty) {
        _showErrorDialog(errors);
        return;
      }

      // Check username availability
      final isUsernameAvailable = await OnboardingService.isUsernameAvailable(
        onboardingData.username,
      );

      if (!isUsernameAvailable) {
        _showErrorDialog({
          'username':
              'This username is already taken. Please choose another one.',
        });
        return;
      }

      // Save profile
      final success = await OnboardingService.saveProfile(onboardingData);

      if (success) {
        AppLogger.success('Profile saved successfully');
        if (mounted) AppRouter.goToOnboardingInvite(context);
      } else {
        _showErrorDialog({
          'general': 'Failed to save profile. Please try again.',
        });
      }
    } on StaleSessionException catch (e) {
      AppLogger.error('Stale session detected: $e');
      if (mounted) {
        _showStaleSessionDialog();
      }
    } catch (error) {
      AppLogger.error('Error saving profile: $error');
      _showErrorDialog({
        'general': 'An unexpected error occurred. Please try again.',
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void _showStaleSessionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            backgroundColor: const Color(0xFF3A3A3A),
            title: Text(
              'Session Expired',
              style: TextStyle(
                color: Colors.white,
                fontSize: UIUtils.responsiveFontSize(18),
                fontWeight: FontWeight.w600,
              ),
            ),
            content: Text(
              'Your session has expired. Please sign in again to continue.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: UIUtils.responsiveFontSize(14),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  AppRouter.goToAuth(context);
                },
                child: Text(
                  'Sign In',
                  style: TextStyle(
                    color: const Color(0xFF00A886),
                    fontSize: UIUtils.responsiveFontSize(16),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
    );
  }

  void _showErrorDialog(Map<String, String> errors) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: const Color(0xFF3A3A3A),
            title: Text(
              'Error',
              style: TextStyle(
                color: Colors.white,
                fontSize: UIUtils.responsiveFontSize(18),
                fontWeight: FontWeight.w600,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children:
                  errors.entries.map((entry) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: UIUtils.spacing8),
                      child: Text(
                        entry.value,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: UIUtils.responsiveFontSize(14),
                        ),
                      ),
                    );
                  }).toList(),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'OK',
                  style: TextStyle(
                    color: const Color(0xFF00A886),
                    fontSize: UIUtils.responsiveFontSize(16),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
    );
  }
}
