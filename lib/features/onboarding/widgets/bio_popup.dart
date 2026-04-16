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
    this.initialEmojis = const ['🏠', '🎓', '💼'],
    this.initialBio = '',
  });

  @override
  State<BioPopup> createState() => _BioPopupState();
}

class _BioPopupState extends State<BioPopup> {
  late List<TextEditingController> cityControllers;
  late List<String> selectedEmojis;
  late TextEditingController bioController;

  static const List<String> _defaultEmojis = ['🏠', '🎓', '💼', '📍', '🛫'];

  final List<String> availableEmojis = [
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

    final initialCount =
        widget.initialCities.isEmpty ? 3 : widget.initialCities.length;

    cityControllers = List.generate(
      initialCount,
      (index) => TextEditingController(
        text:
            widget.initialCities.length > index
                ? widget.initialCities[index]
                : '',
      ),
    );

    selectedEmojis = List.generate(
      initialCount,
      (index) =>
          widget.initialEmojis.length > index
              ? widget.initialEmojis[index]
              : _defaultEmojis[index % _defaultEmojis.length],
    );

    bioController = TextEditingController(text: widget.initialBio);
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
    widget.onSave(cities, List.from(selectedEmojis), bioController.text);
  }

  void _saveAndClose() {
    _autoSave();
    Navigator.of(context).pop();
  }

  void _addCity() {
    setState(() {
      final newController = TextEditingController();
      newController.addListener(_autoSave);
      cityControllers.add(newController);
      selectedEmojis.add(
        _defaultEmojis[cityControllers.length % _defaultEmojis.length],
      );
    });
    _autoSave();
  }

  void _deleteCity(int index) {
    setState(() {
      cityControllers[index].removeListener(_autoSave);
      cityControllers[index].dispose();
      cityControllers.removeAt(index);
      selectedEmojis.removeAt(index);
    });
    _autoSave();
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final controller = cityControllers.removeAt(oldIndex);
      cityControllers.insert(newIndex, controller);
      final emoji = selectedEmojis.removeAt(oldIndex);
      selectedEmojis.insert(newIndex, emoji);
    });
    _autoSave();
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
          onTap: () {},
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.65,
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
                Padding(
                  padding: EdgeInsets.only(bottom: UIUtils.spacing16),
                  child: Text(
                    "Pick the cities that have been a part of your journey for work, home or more!",
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: UIUtils.responsiveFontSize(14),
                      color: const Color(0xFFB8B8B8),
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                Expanded(
                  child: ReorderableListView.builder(
                    shrinkWrap: true,
                    onReorder: _onReorder,
                    proxyDecorator: (child, index, animation) => Material(
                      color: Colors.transparent,
                      child: child,
                    ),
                    itemCount: cityControllers.length,
                    itemBuilder: (context, index) {
                      return _buildCityField(index, key: ValueKey(index));
                    },
                  ),
                ),

                UIUtils.verticalSpace(8 * UIUtils.heightMultiplier),

                GestureDetector(
                  onTap: _addCity,
                  child: Container(
                    height: 44 * UIUtils.heightMultiplier,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1f1926),
                      borderRadius: BorderRadius.circular(UIUtils.spacing4),
                      border: Border.all(
                        color: const Color(0xFFefb33e).withOpacity(0.5),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add,
                          color: const Color(0xFFefb33e),
                          size: UIUtils.iconSizeMedium,
                        ),
                        UIUtils.horizontalSpace(6 * UIUtils.widthMultiplier),
                        Text(
                          'Add City',
                          style: TextStyle(
                            color: const Color(0xFFefb33e),
                            fontSize: UIUtils.responsiveFontSize(14),
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                UIUtils.verticalSpace(8 * UIUtils.heightMultiplier),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _saveAndClose,
                    child: Text(
                      'Done',
                      style: TextStyle(
                        color: const Color(0xFFefb33e),
                        fontSize: UIUtils.responsiveFontSize(14),
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w700,
                      ),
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

  Widget _buildCityField(int index, {required Key key}) {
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
                    borderSide: const BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(UIUtils.spacing4),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(UIUtils.spacing4),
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

          UIUtils.horizontalSpace(8 * UIUtils.widthMultiplier),

          // Emoji selector
          GestureDetector(
            onTap: () => _showEmojiSelector(index),
            child: Container(
              width: 44 * UIUtils.widthMultiplier,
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

          UIUtils.horizontalSpace(6 * UIUtils.widthMultiplier),

          // Delete button
          GestureDetector(
            onTap: cityControllers.length > 1 ? () => _deleteCity(index) : null,
            child: Container(
              width: 32 * UIUtils.widthMultiplier,
              height: 50 * UIUtils.heightMultiplier,
              decoration: BoxDecoration(
                color: const Color(0xFF1f1926),
                borderRadius: BorderRadius.circular(UIUtils.spacing4),
              ),
              child: Center(
                child: Icon(
                  Icons.close,
                  color:
                      cityControllers.length > 1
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

  void _showEmojiSelector(int index) {
    showDialog(
      context: context,
      builder:
          (context) => GestureDetector(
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
                                _autoSave();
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
