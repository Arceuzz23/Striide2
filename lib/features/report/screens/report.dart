import 'package:flutter/material.dart';
import 'package:striide_flutter/core/theme/report_theme.dart';
import 'package:striide_flutter/features/report/widgets/widgets.dart';
import 'package:striide_flutter/features/report/screens/map_location_picker.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as path;
import 'package:uuid/uuid.dart';
import 'package:striide_flutter/core/utils/permission_utils.dart';
import 'package:striide_flutter/features/home/screens/map.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:geocoding/geocoding.dart';
import 'package:striide_flutter/core/core.dart';

class ReportScreen extends StatefulWidget {
  final mp.Position initialPosition;
  const ReportScreen({super.key, required this.initialPosition});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final TextEditingController _reportController = TextEditingController();
  bool _isSubmitting = false;
  final List<String> _mediaFiles = [];
  final List<XFile> _pickedImages = [];
  final ImagePicker _picker = ImagePicker();

  // Location related variables
  late mp.Position _currentPosition;
  String _currentAddress = 'Loading address...';
  bool _isLoadingAddress = false;

  @override
  void initState() {
    super.initState();
    _currentPosition = widget.initialPosition;

    // Add listener to text controller for real-time validation
    _reportController.addListener(() {
      setState(() {}); // Rebuild to update button state
    });

    // Get address from coordinates
    _getAddressFromCoordinates(_currentPosition);
  }

  @override
  void dispose() {
    _reportController.dispose();
    super.dispose();
  }

  bool get _isFormValid {
    return _reportController.text.trim().isNotEmpty;
  }

  Future<void> _getAddressFromCoordinates(mp.Position position) async {
    if (!mounted) return;

    setState(() {
      _isLoadingAddress = true;
    });

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.lat.toDouble(),
        position.lng.toDouble(),
      );

      if (placemarks.isNotEmpty && mounted) {
        final placemark = placemarks.first;
        String address = '';

        if (placemark.street != null && placemark.street!.isNotEmpty) {
          address += placemark.street!;
        }
        if (placemark.locality != null && placemark.locality!.isNotEmpty) {
          if (address.isNotEmpty) address += ', ';
          address += placemark.locality!;
        }
        if (placemark.administrativeArea != null &&
            placemark.administrativeArea!.isNotEmpty) {
          if (address.isNotEmpty) address += ', ';
          address += placemark.administrativeArea!;
        }
        if (placemark.postalCode != null && placemark.postalCode!.isNotEmpty) {
          if (address.isNotEmpty) address += '-';
          address += placemark.postalCode!;
        }

        setState(() {
          _currentAddress = address.isNotEmpty ? address : 'Unknown address';
          _isLoadingAddress = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _currentAddress = 'Unable to load address';
          _isLoadingAddress = false;
        });
      }
      AppLogger.error('Error getting address: $e');
    }
  }

  Future<void> _showChangeLocationDialog() async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            decoration: BoxDecoration(
              color: ReportTheme.bottomSheetBackground,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(ReportTheme.bottomSheetRadius),
                topRight: Radius.circular(ReportTheme.bottomSheetRadius),
              ),
            ),
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40 * UIUtils.widthMultiplier,
                  height: UIUtils.spacing4,
                  decoration: BoxDecoration(
                    color: ReportTheme.handleBarColor,
                    borderRadius: BorderRadius.circular(
                      2 * UIUtils.widthMultiplier,
                    ),
                  ),
                ),
                UIUtils.verticalSpace16,
                Text('Choose Location', style: ReportTheme.titleStyle),
                UIUtils.verticalSpace24,
                _buildLocationOption(
                  icon: Icons.my_location,
                  title: 'Use current location',
                  onTap: _useCurrentLocation,
                ),
                UIUtils.verticalSpace16,
                _buildLocationOption(
                  icon: Icons.map,
                  title: 'Pick from map',
                  onTap: _pickFromMap,
                ),
                UIUtils.verticalSpace24,
              ],
            ),
          ),
    );
  }

  Widget _buildLocationOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: ReportTheme.cardBackground,
        borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
        border: Border.all(color: ReportTheme.cardBorder),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(ReportTheme.cardRadius),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: ReportTheme.accentText,
                  size: 24 * UIUtils.widthMultiplier,
                ),
                UIUtils.horizontalSpace16,
                Expanded(child: Text(title, style: ReportTheme.cardTitleStyle)),
                Icon(
                  Icons.arrow_forward_ios,
                  color: ReportTheme.secondaryText,
                  size: UIUtils.spacing16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _useCurrentLocation() async {
    Navigator.of(context).pop(); // Close dialog

    try {
      // Check location services and permissions
      bool serviceEnabled = await gl.Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await gl.Geolocator.openLocationSettings();
        return;
      }

      gl.LocationPermission permission = await gl.Geolocator.checkPermission();
      if (permission == gl.LocationPermission.denied) {
        permission = await gl.Geolocator.requestPermission();
        if (permission == gl.LocationPermission.denied) {
          _showLocationError('Location permission is required');
          return;
        }
      }

      if (permission == gl.LocationPermission.deniedForever) {
        _showLocationError(
          'Location permission is permanently denied. Please enable in settings.',
        );
        return;
      }

      setState(() {
        _isLoadingAddress = true;
        _currentAddress = 'Getting current location...';
      });

      // Get current position with increased timeout and better error handling
      gl.Position position = await gl.Geolocator.getCurrentPosition(
        locationSettings: const gl.LocationSettings(
          accuracy: gl.LocationAccuracy.high,
          timeLimit: Duration(seconds: 30), // Increased timeout to 30 seconds
        ),
      ).timeout(
        const Duration(seconds: 35), // Additional timeout wrapper
        onTimeout: () {
          throw Exception(
            'Location request timed out. Please try again or check your GPS signal.',
          );
        },
      );

      // Update position
      setState(() {
        _currentPosition = mp.Position(position.longitude, position.latitude);
      });

      // Get new address
      await _getAddressFromCoordinates(_currentPosition);
    } catch (error) {
      setState(() {
        _isLoadingAddress = false;
      });

      String errorMessage = 'Failed to get current location';
      if (error.toString().contains('timed out') ||
          error.toString().contains('TimeoutException')) {
        errorMessage =
            'Location request timed out. Please try again or check your GPS signal.';
      } else if (error.toString().contains('PERMISSION')) {
        errorMessage = 'Location permission denied';
      } else if (error.toString().contains('disabled')) {
        errorMessage = 'Location services are disabled';
      }

      _showLocationError(errorMessage);
    }
  }

  Future<void> _pickFromMap() async {
    Navigator.of(context).pop(); // Close dialog

    try {
      final result = await Navigator.of(context).push<mp.Position>(
        MaterialPageRoute(
          builder:
              (context) => MapLocationPicker(initialPosition: _currentPosition),
        ),
      );

      if (result != null) {
        setState(() {
          _currentPosition = result;
        });
        await _getAddressFromCoordinates(_currentPosition);
      }
    } catch (error) {
      _showLocationError('Error opening map picker: $error');
    }
  }

  void _showLocationError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(fontFamily: AppTheme.bodyFontFamily),
        ),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 4),
      ),
    );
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

      final insertData = {
        'user_id': user.id,
        'description': _reportController.text.trim(),
        'media_urls': imageUrls,
        'coordinates':
            '${_currentPosition.lat.toStringAsFixed(6)}, ${_currentPosition.lng.toStringAsFixed(6)}',
        'location': _currentAddress, // Human-readable location
        'address':
            _currentAddress, // Street address (keeping both for compatibility)
        'created_at': now,
      };

      await supabase.from('reports').insert(insertData);

      if (mounted) {
        Navigator.of(context).pop();
        Future.delayed(const Duration(milliseconds: 200), () {
          if (context.mounted) {
            _showSuccessDialog();
            mapScreenKey.currentState?.refreshReports();
          }
        });
        _clearForm();
      }
    } catch (error) {
      AppLogger.error('Report submission error: $error');

      String errorMessage = 'Failed to submit report';
      if (error.toString().contains('HandshakeException')) {
        errorMessage =
            'Connection error. Please check your internet connection and try again.';
      } else if (error.toString().contains('SocketException')) {
        errorMessage = 'Network error. Please check your internet connection.';
      } else if (error.toString().contains('TimeoutException')) {
        errorMessage = 'Request timed out. Please try again.';
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              errorMessage,
              style: TextStyle(fontFamily: AppTheme.bodyFontFamily),
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: () => _handleSubmit(),
            ),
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

  void _showSuccessDialog() {
    showReportSuccessDialog(context);
  }

  void _clearForm() {
    setState(() {
      _mediaFiles.clear();
      _pickedImages.clear();
    });
    _reportController.clear();
  }

  Future<void> _handleAddMedia() async {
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
            backgroundColor: ReportTheme.accentText,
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
            backgroundColor: ReportTheme.bottomSheetBackground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text('Add Photo', style: ReportTheme.titleStyle),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(
                    Icons.camera_alt,
                    color: ReportTheme.accentText,
                  ),
                  title: Text('Camera', style: ReportTheme.cardTitleStyle),
                  onTap: () => Navigator.pop(context, ImageSource.camera),
                ),
                ListTile(
                  leading: Icon(
                    Icons.photo_library,
                    color: ReportTheme.accentText,
                  ),
                  title: Text('Gallery', style: ReportTheme.cardTitleStyle),
                  onTap: () => Navigator.pop(context, ImageSource.gallery),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    color: ReportTheme.secondaryText,
                    fontFamily: 'Nunito',
                  ),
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
            .from('report-media-files')
            .uploadBinary(
              fileName,
              fileBytes,
              fileOptions: const FileOptions(contentType: 'image/png'),
            );

        final publicUrl = supabase.storage
            .from('report-media-files')
            .getPublicUrl(fileName);

        urls.add(publicUrl);
      } catch (e) {
        AppLogger.error('Error uploading report image: $e');
      }
    }

    return urls;
  }

  @override
  Widget build(BuildContext context) {
    UIUtils.init(context);

    return Scaffold(
      backgroundColor: ReportTheme.bottomSheetBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              UIUtils.verticalSpace16,

              // Header Section
              const ReportHeaderWidget(),

              UIUtils.verticalSpace48,

              // Location Input with improved widget
              Padding(
                padding: UIUtils.horizontalPadding24,
                child: ReportLocationWidget(
                  address: _currentAddress,
                  isLoadingAddress: _isLoadingAddress,
                  onChangeLocation: _showChangeLocationDialog,
                ),
              ),

              UIUtils.verticalSpace32,

              // Report Text Field with improved widget
              Padding(
                padding: UIUtils.horizontalPadding24,
                child: ImprovedReportTextFieldWidget(
                  controller: _reportController,
                  onAddMedia: _handleAddMedia,
                ),
              ),

              // Attached Media Display (improved styling)
              if (_mediaFiles.isNotEmpty) ...[
                UIUtils.verticalSpace16,
                Padding(
                  padding: UIUtils.horizontalPadding24,
                  child: Container(
                    padding: UIUtils.allPadding16,
                    decoration: BoxDecoration(
                      color: ReportTheme.cardBackground,
                      borderRadius: BorderRadius.circular(
                        ReportTheme.cardRadius,
                      ),
                      border: Border.all(color: ReportTheme.cardBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.attach_file,
                              size: 18 * UIUtils.widthMultiplier,
                              color: ReportTheme.accentText,
                            ),
                            UIUtils.horizontalSpace8,
                            Text(
                              'Attached Media (${_mediaFiles.length})',
                              style: ReportTheme.cardTitleStyle,
                            ),
                          ],
                        ),
                        UIUtils.verticalSpace12,
                        Wrap(
                          spacing: UIUtils.spacing8,
                          runSpacing: UIUtils.spacing8,
                          children:
                              _mediaFiles.asMap().entries.map((entry) {
                                int index = entry.key;
                                String fileName = entry.value;
                                return Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: UIUtils.spacing12,
                                    vertical: 6 * UIUtils.heightMultiplier,
                                  ),
                                  decoration: BoxDecoration(
                                    color: ReportTheme.accentText.withOpacity(
                                      0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      6 * UIUtils.widthMultiplier,
                                    ),
                                    border: Border.all(
                                      color: ReportTheme.accentText.withOpacity(
                                        0.3,
                                      ),
                                      width: 1,
                                    ),
                                  ),
                                  child: IntrinsicWidth(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.image,
                                          size: 14 * UIUtils.widthMultiplier,
                                          color: ReportTheme.accentText,
                                        ),
                                        UIUtils.horizontalSpace(6),
                                        Flexible(
                                          child: Text(
                                            fileName,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: TextStyle(
                                              color: ReportTheme.primaryText,
                                              fontSize:
                                                  UIUtils.responsiveFontSize(
                                                    12,
                                                  ),
                                              fontFamily:
                                                  AppTheme.bodyFontFamily,
                                            ),
                                          ),
                                        ),
                                        UIUtils.horizontalSpace(6),
                                        GestureDetector(
                                          onTap: () => _removeMedia(index),
                                          child: Icon(
                                            Icons.close,
                                            size: 14 * UIUtils.widthMultiplier,
                                            color: ReportTheme.secondaryText,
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
                ),
              ],

              UIUtils.verticalSpace(36),

              // Disclaimer text (improved styling)
              Padding(
                padding: UIUtils.horizontalPadding24,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ReportTheme.cardBackground.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: ReportTheme.cardBorder.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: UIUtils.spacing16,
                        color: ReportTheme.accentText,
                      ),
                      UIUtils.horizontalSpace8,
                      Expanded(
                        child: Text(
                          'Only your friends and their connections can view this report and it is NOT ANONYMOUS',
                          style: TextStyle(
                            color: ReportTheme.secondaryText,
                            fontSize: UIUtils.responsiveFontSize(12),
                            fontFamily: AppTheme.bodyFontFamily,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              UIUtils.verticalSpace24,

              // Submit Button with improved widget
              ImprovedReportSubmitButtonWidget(
                onSubmit: _handleSubmit,
                isEnabled: _isFormValid,
                isLoading: _isSubmitting,
              ),

              UIUtils.verticalSpace32,
            ],
          ),
        ),
      ),
    );
  }
}
