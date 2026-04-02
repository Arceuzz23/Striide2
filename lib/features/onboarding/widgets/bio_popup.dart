import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';

class BioPopup extends StatefulWidget {
  final Function(List<String> cities, List<String> emojis, String bio) onSave;
  final List<String> initialCities;
  final List<String> initialEmojis;
  final String initialBio;

  const BioPopup({
    super.key,
    required this.onSave,
    this.initialCities = const ['', '', ''],
    this.initialEmojis = const ['🏠', '📊', '💼'],
    this.initialBio = '',
  });

  @override
  State<BioPopup> createState() => _BioPopupState();
}

class _BioPopupState extends State<BioPopup> {
  late List<TextEditingController> cityControllers;
  late List<String> selectedEmojis;
  late TextEditingController bioController;

  final List<String> availableEmojis = [
    '🏠',
    '🎓',
    '🏢',
    '🏙️',
    '🌆',
    '🏘️',
    '🏗️',
    '🏛️',
    '🏰',
    '🏯',
    '🏟️',
    '💼',
    '💻',
    '📊',
    '📈',
    '📉',
    '📋',
    '📝',
    '📞',
    '📍',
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
    '❤️',
    '🌍',
    '🌎',
    '🌏',
    '🗺️',
    '🌐',
    '🛫',
    '🛬',
    '✈️',
    '🚗',
    '🚕',
    '🏖',
    '💍',
    '👶',
    '🧠',
    '🌱',
    '🫂',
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
    cityControllers = List.generate(
      3,
      (index) => TextEditingController(
        text:
            widget.initialCities.length > index
                ? widget.initialCities[index]
                : '',
      ),
    );
    selectedEmojis = List.from(widget.initialEmojis);
    bioController = TextEditingController(text: widget.initialBio);

    // Add listeners to auto-save when text changes
    _addAutoSaveListeners();
  }

  void _addAutoSaveListeners() {
    for (var controller in cityControllers) {
      controller.addListener(_autoSave);
    }
    bioController.addListener(_autoSave);
  }

  void _autoSave() {
    final cities =
        cityControllers.map((controller) => controller.text).toList();
    widget.onSave(cities, selectedEmojis, bioController.text);
  }

  void _saveAndClose() {
    _autoSave();
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    for (var controller in cityControllers) {
      controller.dispose();
    }
    bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return GestureDetector(
      onTap: _saveAndClose,
      child: Dialog(
        backgroundColor: Colors.transparent,
        child: GestureDetector(
          onTap: () {}, // Prevents closing when tapping inside the dialog
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.4,
            ),
            padding: EdgeInsets.all(UIUtils.spacing20),
            decoration: BoxDecoration(
              color: const Color(0xFF2d2730),
              borderRadius: BorderRadius.circular(UIUtils.spacing16),
              border: Border.all(color: const Color(0xFFefb33e), width: 1),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                Padding(
                  padding: EdgeInsets.symmetric(vertical: UIUtils.spacing16),
                  child: Text(
                    "Pick the cities that have been a part of your journey for work, home or more!",
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: UIUtils.responsiveFontSize(14),
                      color: Color(0xFFB8B8B8),
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // City input fields
                        ...List.generate(3, (index) => _buildCityField(index)),
                        UIUtils.verticalSpace(24 * UIUtils.heightMultiplier),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCityField(int index) {
    return Padding(
      padding: EdgeInsets.only(bottom: UIUtils.spacing16),
      child: Row(
        children: [
          // City input field
          Expanded(
            child: Container(
              height: 50 * UIUtils.heightMultiplier,
              decoration: BoxDecoration(color: const Color(0xFF1f1926)),
              child: TextField(
                controller: cityControllers[index],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: UIUtils.responsiveFontSize(16),
                ),
                decoration: InputDecoration(
                  fillColor: Colors.transparent,

                  hint: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search,
                        color: Colors.white.withOpacity(0.5),
                        size: UIUtils.iconSizeMedium,
                      ),
                      UIUtils.horizontalSpace(8 * UIUtils.widthMultiplier),
                      Text(
                        "City",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: UIUtils.responsiveFontSize(16),
                        ),
                      ),
                    ],
                  ),
                  filled: true,

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(UIUtils.spacing4),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(UIUtils.spacing4),
                  ),
                  hintStyle: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: UIUtils.responsiveFontSize(16),
                  ),

                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: UIUtils.spacing16,
                    vertical: UIUtils.spacing12,
                  ),
                ),
              ),
            ),
          ),

          UIUtils.horizontalSpace(12 * UIUtils.widthMultiplier),

          // Emoji selector
          GestureDetector(
            onTap: () => _showEmojiSelector(index),
            child: Container(
              width: 50 * UIUtils.widthMultiplier,
              height: 50 * UIUtils.heightMultiplier,
              decoration: BoxDecoration(
                color: const Color(0xFF1f1926),
                borderRadius: BorderRadius.circular(UIUtils.spacing4),
              ),
              child: Center(
                child: Text(
                  selectedEmojis[index],
                  style: TextStyle(fontSize: UIUtils.responsiveFontSize(20)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEmojiSelector(int index) {
    showDialog(
      context: context,
      builder:
          (context) => GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Dialog(
              backgroundColor: Colors.transparent,
              child: GestureDetector(
                onTap: () {}, // Prevents closing when tapping inside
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
                        "Select Emoji",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: UIUtils.responsiveFontSize(18),
                          fontWeight: FontWeight.w600,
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
                          itemCount: availableEmojis.length,
                          itemBuilder: (context, emojiIndex) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedEmojis[index] =
                                      availableEmojis[emojiIndex];
                                });
                                _autoSave(); // Auto-save when emoji is selected
                                Navigator.of(context).pop();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color:
                                      selectedEmojis[index] ==
                                              availableEmojis[emojiIndex]
                                          ? const Color(
                                            0xFF00A886,
                                          ).withOpacity(0.3)
                                          : Colors.transparent,
                                  borderRadius: BorderRadius.circular(
                                    UIUtils.spacing4,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    availableEmojis[emojiIndex],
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
