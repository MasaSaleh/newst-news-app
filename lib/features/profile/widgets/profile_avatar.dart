import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/data_source/local_source/prefs_manager.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_colors.dart';

class ProfileAvatar extends StatefulWidget {
  const ProfileAvatar({super.key});

  @override
  State<ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<ProfileAvatar> {
  final _prefs = PreferencesManager();
  final _picker = ImagePicker();

  String? get _imagePath => _prefs.getString(PrefsKeys.profileImage);

  Future<void> _chooseSource() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.onBoardingBackground,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(context.tr('Take a photo')),
              onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(context.tr('Choose from gallery')),
              onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source != null) await _pickImage(source);
  }

  Future<void> _pickImage(ImageSource source) async {
    final picked = await _picker.pickImage(source: source, maxWidth: 600);
    if (picked == null) return;

    final dir = await getApplicationDocumentsDirectory();
    final newPath =
        '${dir.path}/profile_${DateTime.now().millisecondsSinceEpoch}.jpg';
    await File(picked.path).copy(newPath);

    final oldPath = _imagePath;
    if (oldPath != null && File(oldPath).existsSync()) {
      await File(oldPath).delete();
    }

    await _prefs.setString(PrefsKeys.profileImage, newPath);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final path = _imagePath;
    final hasImage = path != null && File(path).existsSync();

    return Center(
      child: GestureDetector(
        onTap: _chooseSource,
        child: SizedBox(
          width: 91,
          height: 91,
          child: Stack(
            children: [
              Container(
                width: 85,
                height: 85,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFD1DAD6)),
                  image: hasImage
                      ? DecorationImage(image: FileImage(File(path)), fit: BoxFit.cover)
                      : null,
                ),
                child: hasImage
                    ? null
                    : const Icon(Icons.person, size: 48, color: AppColors.mediumGray),
              ),
              PositionedDirectional(
                end: 0,
                bottom: 0,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFD1DAD6)),
                  ),
                  child: const Icon(Icons.photo_camera_outlined, size: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
