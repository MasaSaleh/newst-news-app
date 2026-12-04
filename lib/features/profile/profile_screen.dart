import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/data_source/local_source/prefs_manager.dart';
import '../../core/localization/app_strings.dart';
import '../../core/localization/locale_controller.dart';
import '../../core/theme/app_colors.dart';
import '../auth/login_screen.dart';
import '../home/controller/home_controller.dart';
import 'model/country_model.dart';
import 'terms_screen.dart';
import 'widgets/personal_info_sheet.dart';
import 'widgets/profile_avatar.dart';
import 'widgets/selection_bottom_sheet.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _prefs = PreferencesManager();

  String get _displayName {
    final name = _prefs.getString(PrefsKeys.userName);
    if (name != null && name.isNotEmpty) return name;
    final email = _prefs.getString(PrefsKeys.userEmail) ?? '';
    return email.split('@').first;
  }

  Future<void> _openPersonalInfo() async {
    final saved = await PersonalInfoSheet.show(context);
    if (saved == true && mounted) {
      setState(() {});
      _showSnack(context.tr('Saved'));
    }
  }

  Future<void> _openLanguage() async {
    final localeController = context.read<LocaleController>();
    final selected = await SelectionBottomSheet.show(
      context,
      title: context.tr('Select your language'),
      selectedValue: localeController.locale.languageCode,
      items: const [
        SelectionItem(value: 'en', label: 'English'),
        SelectionItem(value: 'ar', label: 'العربية'),
      ],
    );
    if (selected != null) {
      await localeController.changeLanguage(selected);
    }
  }

  Future<void> _openCountry() async {
    final homeController = context.read<HomeController>();
    final isArabic = context.isArabic;
    final selected = await SelectionBottomSheet.show(
      context,
      title: context.tr('Select your country'),
      selectedValue: homeController.countryCode,
      items: CountryModel.countries
          .map((c) => SelectionItem(
                value: c.code,
                label: c.name(isArabic),
                leading: c.flag,
              ))
          .toList(),
    );
    if (selected != null) {
      await homeController.changeCountry(selected);
      if (mounted) setState(() {});
    }
  }

  Future<void> _logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        content: Text(context.tr('Are you sure you want to log out?')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.tr('Cancel')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(context.tr('Logout')),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    await _prefs.setBool(PrefsKeys.isLoggedIn, false);
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  void _showSnack(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.isArabic;
    final country = CountryModel.byCode(context.watch<HomeController>().countryCode);

    return Scaffold(
      backgroundColor: AppColors.onBoardingBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          context.tr('Profile'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          const ProfileAvatar(),
          const SizedBox(height: 8),
          Text(
            _displayName,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Color(0xFF161F1B)),
          ),
          const SizedBox(height: 16),
          Text(
            context.tr('Profile Info'),
            style: const TextStyle(fontSize: 14, color: Color(0xFF161F1B)),
          ),
          _ProfileTile(
            icon: Icons.person_outline,
            title: context.tr('Personal Info'),
            onTap: _openPersonalInfo,
          ),
          _ProfileTile(
            icon: Icons.language,
            title: context.tr('Language'),
            trailingText: isArabic ? 'العربية' : 'English',
            onTap: _openLanguage,
          ),
          _ProfileTile(
            icon: Icons.flag_outlined,
            title: context.tr('Country'),
            trailingText: '${country.flag} ${country.name(isArabic)}',
            onTap: _openCountry,
          ),
          _ProfileTile(
            icon: Icons.description_outlined,
            title: context.tr('Terms & Conditions'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TermsScreen()),
            ),
          ),
          _ProfileTile(
            icon: Icons.logout,
            title: context.tr('Logout'),
            color: AppColors.primary,
            showDivider: false,
            onTap: _logout,
          ),
        ],
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailingText;
  final Color color;
  final bool showDivider;
  final VoidCallback onTap;

  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailingText,
    this.color = const Color(0xFF161F1B),
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(title, style: TextStyle(fontSize: 16, color: color)),
                ),
                if (trailingText != null)
                  Text(
                    trailingText!,
                    style: const TextStyle(fontSize: 14, color: AppColors.mediumGray),
                  ),
                Icon(Icons.chevron_right, color: color),
              ],
            ),
          ),
        ),
        if (showDivider) const Divider(height: 1, color: Color(0xFFD3D3D3)),
      ],
    );
  }
}
