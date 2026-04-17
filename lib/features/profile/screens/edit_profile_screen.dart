import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:striide_flutter/core/utils/logger.dart';
import 'package:striide_flutter/core/utils/ui_utils.dart';
import 'package:striide_flutter/features/profile/models/profile_model.dart';
import 'package:striide_flutter/features/profile/widgets/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EditProfileScreen extends StatefulWidget {
  final ProfileModel profile;

  const EditProfileScreen({super.key, required this.profile});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _occupationController;
  late TextEditingController _phoneController;
  late List<TextEditingController> _cityControllers;

  String? _selectedGender;

  DateTime? _selectedBirthday;
  List<String> _selectedEmojis = [];
  bool _isSaving = false;

  final List<String> _genderOptions = [
    'Male',
    'Female',
    'Non-binary',
    'Prefer not to say',
  ];

  late TextEditingController _usernameController;

  final List<String> _availableEmojis = [
    '🏠',
    '🎓',
    '💼',
    '🛫',
    '📍',
    '🏖️',
    '💍',
    '👶',
    '🧠',
    '🌱',
    '✈️',
    '🫂',
    '❤️',
    '🏢',
    '🏙️',
    '🌆',
    '🏘️',
    '🏛️',
    '💻',
    '📊',
    '📈',
    '📝',
    '💰',
    '🏆',
    '🎯',
    '🚀',
    '⭐',
    '💡',
    '🔥',
    '💎',
    '🌟',
    '✨',
    '🎉',
    '🎊',
    '🌍',
    '🌎',
    '🌏',
    '🗺️',
    '🌐',
    '🛬',
    '🚗',
    '🚕',
    '🔮',
    '🎭',
    '🎸',
    '🎬',
    '⚡',
    '🎨',
    '🧊',
  ];

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _firstNameController = TextEditingController(
      text: widget.profile.firstName ?? '',
    );
    _lastNameController = TextEditingController(
      text: widget.profile.lastName ?? '',
    );

    _occupationController = TextEditingController(
      text: widget.profile.occupation ?? '',
    );
    _phoneController = TextEditingController(text: widget.profile.phone ?? '');
    _usernameController = TextEditingController(
      text: widget.profile.username ?? '',
    );

    _selectedGender = _normalizeGender(widget.profile.gender);

    _selectedBirthday = widget.profile.birthday;

    // Initialize city controllers
    _cityControllers = [];
    final cities = widget.profile.cities ?? [];
    final emojis = widget.profile.emojis ?? [];

    final initialCount = cities.isEmpty ? 3 : cities.length;

    for (int i = 0; i < initialCount; i++) {
      _cityControllers.add(
        TextEditingController(text: i < cities.length ? cities[i] : ''),
      );
    }

    _selectedEmojis = List.generate(
      initialCount,
      (index) =>
          index < emojis.length
              ? emojis[index]
              : _availableEmojis[index % _availableEmojis.length],
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();

    _occupationController.dispose();
    _phoneController.dispose();
    _usernameController.dispose();
    for (var controller in _cityControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  /// Normalises a raw gender string (e.g. from DB free-text) to match the
  /// dropdown option labels, or returns null if there is no close match.
  String? _normalizeGender(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final lower = raw.toLowerCase().trim();
    for (final option in _genderOptions) {
      if (option.toLowerCase() == lower) return option;
    }
    // Partial-match fallback for common aliases
    if (lower == 'nonbinary' || lower == 'non binary') return 'Non-binary';
    if (lower.startsWith('prefer')) return 'Prefer not to say';
    return null; // unrecognised → show hint (no crash)
  }

  void _addCity() {
    setState(() {
      _cityControllers.add(TextEditingController());
      _selectedEmojis.add(
        _availableEmojis[_cityControllers.length % _availableEmojis.length],
      );
    });
  }

  void _deleteCity(int index) {
    setState(() {
      _cityControllers[index].dispose();
      _cityControllers.removeAt(index);
      _selectedEmojis.removeAt(index);
    });
  }

  void _onReorderCities(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final controller = _cityControllers.removeAt(oldIndex);
      _cityControllers.insert(newIndex, controller);
      final emoji = _selectedEmojis.removeAt(oldIndex);
      _selectedEmojis.insert(newIndex, emoji);
    });
  }

  Future<void> _saveProfile() async {
    if (_firstNameController.text.trim().isEmpty ||
        _lastNameController.text.trim().isEmpty) {
      _showError('First name and last name are required');
      return;
    }

    final username = _usernameController.text.trim();
    if (username.isNotEmpty && username.length < 3) {
      _showError('Username must be at least 3 characters');
      return;
    }
    if (username.isNotEmpty &&
        !RegExp(r'^[a-zA-Z0-9][a-zA-Z0-9._]*$').hasMatch(username)) {
      _showError('Username can only contain letters, numbers, periods, and underscores');
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final supabase = Supabase.instance.client;
      final user = supabase.auth.currentUser;

      if (user == null) {
        throw Exception('User not logged in');
      }

      final cities =
          _cityControllers.map((controller) => controller.text.trim()).toList();
      final emojis = _selectedEmojis;

      // Prepare the update data
      final updateData = <String, dynamic>{
        'first_name': _firstNameController.text.trim(),
        'last_name': _lastNameController.text.trim(),
        'occupation':
            _occupationController.text.trim().isEmpty
                ? null
                : _occupationController.text.trim(),
        'phone':
            _phoneController.text.trim().isEmpty
                ? null
                : _phoneController.text.trim(),
        'gender': _selectedGender,
        'username':
            _usernameController.text.trim().isEmpty
                ? null
                : _usernameController.text.trim(),
        'birthday': _selectedBirthday != null
            ? '${_selectedBirthday!.year.toString().padLeft(4, '0')}-${_selectedBirthday!.month.toString().padLeft(2, '0')}-${_selectedBirthday!.day.toString().padLeft(2, '0')}'
            : null,
        'cities': cities,
        'emojis': emojis,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      };

      await supabase.from('profiles').update(updateData).eq('user_id', user.id);

      if (mounted) {
        setState(() {
          _isSaving = false;
        });

        // Show success message briefly
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile updated successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 1),
          ),
        );

        // Navigate back to profile screen with refresh flag
        Navigator.of(context).pop(true);
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
      AppLogger.error('Profile update error: $error');

      String errorMessage = 'Could not save changes. Please try again.';

      // Check for specific error types to provide better messages
      if (error.toString().contains('network') ||
          error.toString().contains('connection')) {
        errorMessage = 'Network error. Check your connection.';
      } else if (error.toString().contains('username') ||
          error.toString().contains('duplicate')) {
        errorMessage = 'Username already taken. Try another one.';
      } else if (error.toString().contains('permission') ||
          error.toString().contains('unauthorized')) {
        errorMessage = 'Access denied. Please log in again.';
      }

      _showError(errorMessage);
    }
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate:
          _selectedBirthday ??
          DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFFe3ceff),
              onPrimary: Colors.white,
              surface: Color(0xFF3F3F4A),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && mounted) {
      setState(() {
        _selectedBirthday = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      backgroundColor: const Color(0xFF292732),
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header
            EditProfileHeader(
              onBackPressed: () => Navigator.pop(context),
              onSavePressed: _isSaving ? null : _saveProfile,
              isSaving: _isSaving,
            ),

            // Body Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(UIUtils.spacing24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSection('Basic Information', [
                      _buildTextField(
                        'First Name',
                        _firstNameController,
                        required: true,
                      ),
                      UIUtils.verticalSpace16,
                      _buildTextField(
                        'Last Name',
                        _lastNameController,
                        required: true,
                      ),
                      UIUtils.verticalSpace16,
                      _buildTextField(
                        'Username',
                        _usernameController,
                        required: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^[a-zA-Z0-9._]*$'),
                          ),
                          LengthLimitingTextInputFormatter(30),
                        ],
                        hint: 'Only letters, numbers, . and _ allowed',
                      ),
                    ]),

                    UIUtils.verticalSpace32,

                    _buildSection('Personal Details', [
                      _buildTextField('Occupation', _occupationController),
                      UIUtils.verticalSpace16,
                      _buildDropdownField(
                        'Gender',
                        _selectedGender,
                        _genderOptions,
                        (value) {
                          setState(() {
                            _selectedGender = value;
                          });
                        },
                      ),
                      UIUtils.verticalSpace16,
                      _buildDateField(),
                    ]),

                    UIUtils.verticalSpace32,

                    _buildSection('Locations', [_buildLocationFields()]),

                    UIUtils.verticalSpace100,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: const Color(0xFFe3ceff),
            fontSize: UIUtils.responsiveFontSize(18),
            fontWeight: FontWeight.w600,
            fontFamily: 'Montserrat',
          ),
        ),
        UIUtils.verticalSpace16,
        ...children,
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool required = false,
    int maxLines = 1,
    List<TextInputFormatter>? inputFormatters,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label${required ? ' *' : ''}',
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: UIUtils.responsiveFontSize(14),
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w500,
          ),
        ),
        UIUtils.verticalSpace8,
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          inputFormatters: inputFormatters,
          style: TextStyle(
            color: Colors.white,
            fontSize: UIUtils.responsiveFontSize(16),
            fontFamily: 'Nunito',
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFF3F3F4A),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UIUtils.spacing12),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: UIUtils.spacing16,
              vertical: UIUtils.spacing12,
            ),
          ),
        ),
        if (hint != null) ...[
          const SizedBox(height: 5),
          Text(
            hint,
            style: TextStyle(
              color: Colors.white.withOpacity(0.4),
              fontSize: UIUtils.responsiveFontSize(12),
              fontFamily: 'Nunito',
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDropdownField(
    String label,
    String? value,
    List<String> options,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: UIUtils.responsiveFontSize(14),
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w500,
          ),
        ),
        UIUtils.verticalSpace8,
        Container(
          padding: EdgeInsets.symmetric(horizontal: UIUtils.spacing16),
          decoration: BoxDecoration(
            color: const Color(0xFF3F3F4A),
            borderRadius: BorderRadius.circular(UIUtils.spacing12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF3F3F4A),
              style: TextStyle(
                color: Colors.white,
                fontSize: UIUtils.responsiveFontSize(16),
                fontFamily: 'Nunito',
              ),
              items:
                  options.map((String option) {
                    return DropdownMenuItem<String>(
                      value: option,
                      child: Text(option),
                    );
                  }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Birthday',
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: UIUtils.responsiveFontSize(14),
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w500,
          ),
        ),
        UIUtils.verticalSpace8,
        GestureDetector(
          onTap: _selectDate,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: UIUtils.spacing16,
              vertical: UIUtils.spacing12,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF3F3F4A),
              borderRadius: BorderRadius.circular(UIUtils.spacing12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedBirthday != null
                      ? '${_selectedBirthday!.day.toString().padLeft(2, '0')}/${_selectedBirthday!.month.toString().padLeft(2, '0')}/${_selectedBirthday!.year}'
                      : 'Select birthday',
                  style: TextStyle(
                    color:
                        _selectedBirthday != null
                            ? Colors.white
                            : Colors.white.withOpacity(0.6),
                    fontSize: UIUtils.responsiveFontSize(16),
                    fontFamily: 'Nunito',
                  ),
                ),
                Icon(
                  Icons.calendar_today,
                  color: Colors.white.withOpacity(0.6),
                  size: UIUtils.iconSizeMedium,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLocationFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pick the cities that have been a part of your journey for work, home or more!',
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: UIUtils.responsiveFontSize(13),
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w400,
          ),
        ),
        UIUtils.verticalSpace12,
        SizedBox(
          height: (_cityControllers.length * 62 * UIUtils.heightMultiplier)
              .clamp(62 * UIUtils.heightMultiplier, 310 * UIUtils.heightMultiplier),
          child: ReorderableListView.builder(
            shrinkWrap: true,
            onReorder: _onReorderCities,
            proxyDecorator: (child, index, animation) => Material(
              color: Colors.transparent,
              child: child,
            ),
            itemCount: _cityControllers.length,
            itemBuilder: (context, index) {
              return _buildCityRow(index, key: ValueKey(index));
            },
          ),
        ),
        UIUtils.verticalSpace8,
        GestureDetector(
          onTap: _addCity,
          child: Container(
            height: 44 * UIUtils.heightMultiplier,
            decoration: BoxDecoration(
              color: const Color(0xFF3F3F4A),
              borderRadius: BorderRadius.circular(UIUtils.spacing12),
              border: Border.all(
                color: const Color(0xFFe3ceff).withOpacity(0.5),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add,
                  color: const Color(0xFFe3ceff),
                  size: UIUtils.iconSizeMedium,
                ),
                UIUtils.horizontalSpace(6 * UIUtils.widthMultiplier),
                Text(
                  'Add City',
                  style: TextStyle(
                    color: const Color(0xFFe3ceff),
                    fontSize: UIUtils.responsiveFontSize(14),
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCityRow(int index, {required Key key}) {
    return Padding(
      key: key,
      padding: EdgeInsets.only(bottom: UIUtils.spacing8),
      child: Row(
        children: [
          // Drag handle
          Padding(
            padding: EdgeInsets.only(right: 6 * UIUtils.widthMultiplier),
            child: Icon(
              Icons.drag_handle,
              color: Colors.white.withOpacity(0.3),
              size: UIUtils.iconSizeMedium,
            ),
          ),

          // City text field
          Expanded(
            child: SizedBox(
              height: 50 * UIUtils.heightMultiplier,
              child: TextFormField(
                controller: _cityControllers[index],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: UIUtils.responsiveFontSize(16),
                  fontFamily: 'Nunito',
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF3F3F4A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(UIUtils.spacing8),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(UIUtils.spacing8),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: UIUtils.spacing16,
                    vertical: UIUtils.spacing12,
                  ),
                  hintText: 'City',
                  hintStyle: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontFamily: 'Nunito',
                  ),
                ),
              ),
            ),
          ),

          UIUtils.horizontalSpace(8 * UIUtils.widthMultiplier),

          // Emoji selector
          GestureDetector(
            onTap: () => _showEmojiPicker(index),
            child: Container(
              width: 44 * UIUtils.widthMultiplier,
              height: 50 * UIUtils.heightMultiplier,
              decoration: BoxDecoration(
                color: const Color(0xFF3F3F4A),
                borderRadius: BorderRadius.circular(UIUtils.spacing8),
              ),
              child: Center(
                child: Text(
                  _selectedEmojis[index],
                  style: TextStyle(fontSize: UIUtils.responsiveFontSize(20)),
                ),
              ),
            ),
          ),

          UIUtils.horizontalSpace(6 * UIUtils.widthMultiplier),

          // Delete button
          GestureDetector(
            onTap: _cityControllers.length > 1 ? () => _deleteCity(index) : null,
            child: Container(
              width: 32 * UIUtils.widthMultiplier,
              height: 50 * UIUtils.heightMultiplier,
              decoration: BoxDecoration(
                color: const Color(0xFF3F3F4A),
                borderRadius: BorderRadius.circular(UIUtils.spacing8),
              ),
              child: Center(
                child: Icon(
                  Icons.close,
                  color: _cityControllers.length > 1
                      ? Colors.red.withOpacity(0.7)
                      : Colors.white.withOpacity(0.15),
                  size: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEmojiPicker(int index) {
    showDialog(
      context: context,
      builder: (context) => GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Dialog(
          backgroundColor: Colors.transparent,
          child: GestureDetector(
            onTap: () {},
            child: Container(
              padding: EdgeInsets.all(UIUtils.spacing16),
              decoration: BoxDecoration(
                color: const Color(0xFF3A3A3A),
                borderRadius: BorderRadius.circular(UIUtils.spacing16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Select Emoji',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: UIUtils.responsiveFontSize(18),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Montserrat',
                    ),
                  ),
                  UIUtils.verticalSpace16,
                  SizedBox(
                    height: 200 * UIUtils.heightMultiplier,
                    width: double.maxFinite,
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 8,
                            childAspectRatio: 1,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                          ),
                      itemCount: _availableEmojis.length,
                      itemBuilder: (context, emojiIndex) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedEmojis[index] =
                                  _availableEmojis[emojiIndex];
                            });
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: _selectedEmojis[index] ==
                                      _availableEmojis[emojiIndex]
                                  ? const Color(0xFFe3ceff).withOpacity(0.3)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(
                                UIUtils.spacing4,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                _availableEmojis[emojiIndex],
                                style: TextStyle(
                                  fontSize: UIUtils.responsiveFontSize(20),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
