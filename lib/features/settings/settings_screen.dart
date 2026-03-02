import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/settings_presenter.dart';
import 'widgets/settings_view_data.dart';

/// Container: handles all external actions (settings toggles, navigation, logout).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SettingsPresenter(
      data: const SettingsViewData(
        pushNotificationsEnabled: true,
        darkModeEnabled: false,
        version: '1.0.0',
      ),
      onPushNotificationsChanged: (_) {},
      onDarkModeChanged: (_) {},
      onEditProfile: () {},
      onChangePassword: () {},
      onPrivacyPolicy: () {},
      onTermsOfService: () {},
      onLogout: () {},
    );
  }
}
