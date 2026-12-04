import 'package:flutter/material.dart';

import '../../../core/data_source/local_source/prefs_manager.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../auth/auth_validators.dart';

class PersonalInfoSheet extends StatefulWidget {
  const PersonalInfoSheet({super.key});

  static Future<bool?> show(BuildContext context) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.onBoardingBackground,
      builder: (context) => const PersonalInfoSheet(),
    );
  }

  @override
  State<PersonalInfoSheet> createState() => _PersonalInfoSheetState();
}

class _PersonalInfoSheetState extends State<PersonalInfoSheet> {
  final _formKey = GlobalKey<FormState>();
  final _prefs = PreferencesManager();
  late final _nameController =
      TextEditingController(text: _prefs.getString(PrefsKeys.userName) ?? '');
  late final _emailController =
      TextEditingController(text: _prefs.getString(PrefsKeys.userEmail) ?? '');
  late final _phoneController =
      TextEditingController(text: _prefs.getString(PrefsKeys.userPhone) ?? '');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    if (!_formKey.currentState!.validate()) return;
    await _prefs.setString(PrefsKeys.userName, _nameController.text.trim());
    await _prefs.setString(PrefsKeys.userEmail, _emailController.text.trim());
    await _prefs.setString(PrefsKeys.userPhone, _phoneController.text.trim());
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('Profile Info'),
                style: const TextStyle(fontSize: 16, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'User Name',
                hint: 'User Name',
                controller: _nameController,
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Please enter your name'
                    : null,
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Email',
                hint: 'usama@gmail.com',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: AuthValidators.email,
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Phone',
                hint: '+970 59 000 0000',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _onSave,
                child: Text(context.tr('Save')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
