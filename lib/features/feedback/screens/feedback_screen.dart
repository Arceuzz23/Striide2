import 'package:flutter/material.dart';
import 'package:striide_flutter/features/feedback/widgets/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:striide_flutter/core/utils/permission_utils.dart';
import 'package:path/path.dart' as path;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:striide_flutter/core/core.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController _feedbackController = TextEditingController();
  int _starRating = 0;
  FeedbackCategory? _selectedCategory;
  bool? _allowContact;
  bool _isSubmitting = false;
  final List<String> _mediaFiles = [];
  final List<XFile> _pickedImages = [];
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    // Add listener to text controller for real-time validation
    _feedbackController.addListener(() {
      setState(() {}); // Rebuild to update button state
    });
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  bool get _isFormValid {
    return _starRating > 0 &&
        _selectedCategory != null &&
        _feedbackController.text.trim().isNotEmpty &&
        _allowContact != null;
  }

  Future<void> _handleSubmit() async {
    if (!_isFormValid || _isSubmitting) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
      final supabase = Supabase.instance.client;
      final user = supabase.auth.currentUser;

      if (user == null) throw Exception('User not logged in');

      final imageUrls = await _uploadImages(_pickedImages);

      final now = DateTime.now().toUtc().toIso8601String();

      await supabase.from('feedback').insert({
        'user_id': user.id,
        'star_rating': _starRating,
        'category': _selectedCategory?.name,
        'message': _feedbackController.text.trim(),
        'allow_contact': _allowContact,
        'media_urls': imageUrls,
        'created_at': now,
      });

      AppLogger.success('Feedback saved successfully');

      // Pop the feedback screen first
      if (mounted) {
        Navigator.of(context).pop();

        // Then show success dialog
        Future.delayed(const Duration(milliseconds: 200), () {
          if (context.mounted) {
            showFeedbackSuccessDialog(context);
          }
        });

        // Clear form after successful submission
        _clearForm();
      }
    } catch (error) {
      AppLogger.error('Error submitting feedback: $error');

      // Handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to submit feedback: $error'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _clearForm() {
    setState(() {
      _starRating = 0;
      _selectedCategory = null;
      _allowContact = null;
      _mediaFiles.clear();
      _pickedImages.clear();
    });
    _feedbackController.clear();
  }

  Future<void> _handleAddMedia() async {
    // Request media permission using the new method
    final hasPermission = await PermissionUtils.requestMediaPermission(context);

    if (!hasPermission) return;

    try {
      // Show dialog to choose between camera and gallery
      final source = await _showImageSourceDialog();
      if (source == null) return;

      List<XFile> picked = [];

      if (source == ImageSource.camera) {
        final image = await _picker.pickImage(source: ImageSource.camera);
        if (image != null) picked = [image];
      } else {
        // For gallery, check upload limit and only allow remaining slots
        final remainingSlots = 4 - _pickedImages.length;
        if (remainingSlots <= 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Maximum 4 images allowed'),
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 2),
            ),
          );
          return;
        }

        final multiPicked = await _picker.pickMultiImage();
        // Take only the allowed number of images
        picked = multiPicked.take(remainingSlots).toList();
      }

      if (picked.isNotEmpty) {
        // Check total limit including existing images
        final totalImages = _pickedImages.length + picked.length;
        if (totalImages > 4) {
          final allowedCount = 4 - _pickedImages.length;
          picked = picked.take(allowedCount).toList();

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Only added $allowedCount image(s). Maximum 4 images allowed.',
              ),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 3),
            ),
          );
        }

        setState(() {
          _pickedImages.addAll(picked);
          _mediaFiles.addAll(picked.map((img) => path.basename(img.path)));
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Added ${picked.length} image(s)'),
            backgroundColor: const Color(0xFFe3ceff),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking images: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<ImageSource?> _showImageSourceDialog() async {
    return showDialog<ImageSource>(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: const Color(0xFF3F3F4A),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: const Text(
              'Add Photo',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFamily: 'Montserrat',
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.camera_alt,
                    color: Color(0xFFe3ceff),
                  ),
                  title: const Text(
                    'Camera',
                    style: TextStyle(color: Colors.white, fontFamily: 'Nunito'),
                  ),
                  onTap: () => Navigator.pop(context, ImageSource.camera),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.photo_library,
                    color: Color(0xFFe3ceff),
                  ),
                  title: const Text(
                    'Gallery',
                    style: TextStyle(color: Colors.white, fontFamily: 'Nunito'),
                  ),
                  onTap: () => Navigator.pop(context, ImageSource.gallery),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
    );
  }

  void _removeMedia(int index) {
    setState(() {
      _mediaFiles.removeAt(index);
      _pickedImages.removeAt(index);
    });
  }

  Future<List<String>> _uploadImages(List<XFile> images) async {
    final supabase = Supabase.instance.client;
    final List<String> urls = [];

    for (final image in images) {
      try {
        final fileBytes = await image.readAsBytes();
        final fileName = '${const Uuid().v4()}${path.extension(image.path)}';

        await supabase.storage
            .from('feedback-files')
            .uploadBinary(
              fileName,
              fileBytes,
              fileOptions: const FileOptions(contentType: 'image/png'),
            );

        final String publicUrl = supabase.storage
            .from('feedback-files')
            .getPublicUrl(fileName);

        urls.add(publicUrl);
      } catch (e) {
        AppLogger.error('Error uploading feedback image: $e');
      }
    }

    AppLogger.success(
      'Feedback images uploaded successfully: ${urls.length} files',
    );
    return urls;
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      backgroundColor: const Color(0xFF292732),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              UIUtils.verticalSpace12,
              // Header Section
              const FeedbackHeaderWidget(),

              UIUtils.verticalSpace32,

              // Star Rating Section
              StarRatingWidget(
                currentRating: _starRating,
                onRatingChanged: (rating) {
                  setState(() {
                    _starRating = rating;
                  });
                },
              ),

              UIUtils.verticalSpace32,

              // "How are you liking Striide?" text
              Text(
                'How are you liking Striide?',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Nunito',
                  fontSize: UIUtils.responsiveFontSize(16),
                ),
              ),

              UIUtils.verticalSpace32,

              // Category Selection
              Padding(
                padding: UIUtils.horizontalPadding24,
                child: FeedbackCategoryWidget(
                  selectedCategory: _selectedCategory,
                  onCategorySelected: (category) {
                    setState(() {
                      _selectedCategory = category;
                    });
                  },
                ),
              ),

              UIUtils.verticalSpace32,

              // Feedback Text Field
              Padding(
                padding: UIUtils.horizontalPadding24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FeedbackTextFieldWidget(
                      controller: _feedbackController,
                      onAddMedia: _handleAddMedia,
                    ),
                    if (_mediaFiles.isNotEmpty) ...[
                      UIUtils.verticalSpace12,
                      Container(
                        padding: EdgeInsets.all(UIUtils.spacing12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3a3a42),
                          borderRadius: BorderRadius.circular(
                            UIUtils.cardBorderRadius,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Attached Media (${_mediaFiles.length})',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: UIUtils.responsiveFontSize(14),
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            UIUtils.verticalSpace8,
                            Wrap(
                              spacing: UIUtils.spacing8,
                              runSpacing: UIUtils.spacing8,
                              children:
                                  _mediaFiles.asMap().entries.map((entry) {
                                    int index = entry.key;
                                    String fileName = entry.value;
                                    return Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: UIUtils.spacing8,
                                        vertical: UIUtils.spacing4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFFe3ceff,
                                        ).withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(
                                          UIUtils.spacing4,
                                        ),
                                        border: Border.all(
                                          color: const Color(0xFFe3ceff),
                                          width: 1 * UIUtils.widthMultiplier,
                                        ),
                                      ),
                                      child: IntrinsicWidth(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.attach_file,
                                              size: UIUtils.responsiveFontSize(
                                                14,
                                              ),
                                              color: Colors.white.withOpacity(
                                                0.8,
                                              ),
                                            ),
                                            UIUtils.horizontalSpace4,
                                            Flexible(
                                              child: Text(
                                                fileName,
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 1,
                                                style: TextStyle(
                                                  color: Colors.white
                                                      .withOpacity(0.8),
                                                  fontSize:
                                                      UIUtils.responsiveFontSize(
                                                        12,
                                                      ),
                                                  fontFamily: 'Montserrat',
                                                ),
                                              ),
                                            ),
                                            UIUtils.horizontalSpace4,
                                            GestureDetector(
                                              onTap: () => _removeMedia(index),
                                              child: Icon(
                                                Icons.close,
                                                size:
                                                    UIUtils.responsiveFontSize(
                                                      14,
                                                    ),
                                                color: Colors.white.withOpacity(
                                                  0.8,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              UIUtils.verticalSpace32,

              // Contact Permission
              Padding(
                padding: UIUtils.horizontalPadding24,
                child: ContactPermissionWidget(
                  allowContact: _allowContact,
                  onPermissionChanged: (allow) {
                    setState(() {
                      _allowContact = allow;
                    });
                  },
                ),
              ),

              UIUtils.verticalSpace(48),

              // Submit Button
              FeedbackSubmitButtonWidget(
                onSubmit: _handleSubmit,
                isEnabled: _isFormValid && !_isSubmitting,
                text: _isSubmitting ? 'Submitting...' : 'Submit',
              ),

              UIUtils.verticalSpace32,
            ],
          ),
        ),
      ),
    );
  }
}
