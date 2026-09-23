import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import 'profile_view_data.dart';

/// Presenter: receives data and events; child widgets receive data and pass events up.
class ProfilePresenter extends StatelessWidget {
  const ProfilePresenter({
    super.key,
    required this.data,
    required this.onEditProfile,
    required this.onSettings,
    required this.onHelpSupport,
    required this.onLogout,
  });

  final ProfileViewData data;
  final VoidCallback onEditProfile;
  final VoidCallback onSettings;
  final VoidCallback onHelpSupport;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        automaticallyImplyLeading: false,
        actions: [
          const NotificationIcon(),
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: onEditProfile,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primary.withAlpha(50),
                    backgroundImage: data.photoUrl != null
                        ? NetworkImage(data.photoUrl!)
                        : null,
                    child: data.photoUrl == null
                        ? Text(
                            data.displayName.isNotEmpty
                                ? data.displayName[0].toUpperCase()
                                : 'U',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  H2(data.displayName, textAlign: TextAlign.center),
                  const SizedBox(height: AppSpacing.xs),
                  BodyText(
                    data.email,
                    color: AppColors.textMuted,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                StatItem(label: 'Tasks', value: '12'),
                AppVerticalDivider(),
                StatItem(label: 'Notes', value: '5'),
                AppVerticalDivider(),
                StatItem(label: 'Completed', value: '8'),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            const Divider(height: 1),
            const SizedBox(height: AppSpacing.xl),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.infoContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.settings_outlined, color: AppColors.info),
              ),
              title: const Text('Settings'),
              trailing: const Icon(Icons.chevron_right),
              onTap: onSettings,
            ),
            const SizedBox(height: AppSpacing.sm),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.helpContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.help_outline, color: AppColors.help),
              ),
              title: const Text('Help & Support'),
              trailing: const Icon(Icons.chevron_right),
              onTap: onHelpSupport,
            ),
            const SizedBox(height: AppSpacing.xl * 2),
            SizedBox(
              width: double.infinity,
              child: AppButton(
                text: 'Logout',
                type: AppButtonType.secondary,
                onPressed: onLogout,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
