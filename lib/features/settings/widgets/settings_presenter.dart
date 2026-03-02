import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import 'settings_view_data.dart';

/// Presenter: receives data and events; child widgets receive data and pass events up.
class SettingsPresenter extends StatelessWidget {
  const SettingsPresenter({
    super.key,
    required this.data,
    required this.onPushNotificationsChanged,
    required this.onDarkModeChanged,
    required this.onEditProfile,
    required this.onChangePassword,
    required this.onPrivacyPolicy,
    required this.onTermsOfService,
    required this.onLogout,
  });

  final SettingsViewData data;
  final void Function(bool) onPushNotificationsChanged;
  final void Function(bool) onDarkModeChanged;
  final VoidCallback onEditProfile;
  final VoidCallback onChangePassword;
  final VoidCallback onPrivacyPolicy;
  final VoidCallback onTermsOfService;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        automaticallyImplyLeading: true,
      ),
      body: ListView(
        children: [
          const SectionHeader(title: 'General'),
          SwitchListTile(
            value: data.pushNotificationsEnabled,
            onChanged: onPushNotificationsChanged,
            title: const Text('Push Notifications'),
            secondary: const Icon(Icons.notifications_active_outlined),
          ),
          SwitchListTile(
            value: data.darkModeEnabled,
            onChanged: onDarkModeChanged,
            title: const Text('Dark Mode'),
            secondary: const Icon(Icons.dark_mode_outlined),
          ),
          const SectionHeader(title: 'Account'),
          ListTile(
            title: const Text('Edit Profile'),
            leading: const Icon(Icons.person_outline),
            trailing: const Icon(Icons.chevron_right),
            onTap: onEditProfile,
          ),
          ListTile(
            title: const Text('Change Password'),
            leading: const Icon(Icons.lock_outline),
            trailing: const Icon(Icons.chevron_right),
            onTap: onChangePassword,
          ),
          const SectionHeader(title: 'About'),
          ListTile(
            title: const Text('Privacy Policy'),
            leading: const Icon(Icons.privacy_tip_outlined),
            onTap: onPrivacyPolicy,
          ),
          ListTile(
            title: const Text('Terms of Service'),
            leading: const Icon(Icons.description_outlined),
            onTap: onTermsOfService,
          ),
          ListTile(
            title: const Text('Version'),
            subtitle: Text(data.version),
            leading: const Icon(Icons.info_outline),
          ),
          const SizedBox(height: AppSpacing.xl),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: AppButton(
              text: 'Log Out',
              onPressed: onLogout,
              type: AppButtonType.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}
