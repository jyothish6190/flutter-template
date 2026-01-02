import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/widgets.dart';
import '../../../core/design_system/design_system.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;

    // Sample data fallback
    final displayName = user?.displayName ?? 'John Doe';
    final email = user?.email ?? 'john.doe@example.com';
    final photoUrl = user?.photoUrl;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        automaticallyImplyLeading: false,
        actions: [
          const NotificationIcon(),
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
               // Edit Profile Action
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            // Profile Header
            Center(
              child: Column(
                children: [
                   CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primary.withAlpha(50),
                    backgroundImage: photoUrl != null ? NetworkImage(photoUrl) : null,
                    child: photoUrl == null 
                        ? Text(
                            displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U',
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.primary),
                          )
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  H2(displayName, textAlign: TextAlign.center),
                  const SizedBox(height: AppSpacing.xs),
                  BodyText(email, color: Colors.grey, textAlign: TextAlign.center),
                ],
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _StatItem(label: 'Tasks', value: '12'),
                _VerticalDivider(),
                _StatItem(label: 'Notes', value: '5'),
                 _VerticalDivider(),
                _StatItem(label: 'Completed', value: '8'),
              ],
            ),
            
            const SizedBox(height: AppSpacing.xl),
             const Divider(height: 1),
             const SizedBox(height: AppSpacing.xl),

            // Options
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.settings_outlined, color: Colors.blue),
              ),
              title: const Text('Settings'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.pushNamed(RouteNames.settings),
             ),
             const SizedBox(height: AppSpacing.sm),
             ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.help_outline, color: Colors.purple),
              ),
              title: const Text('Help & Support'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {}, // Navigate to help
             ),
             
             const SizedBox(height: AppSpacing.xl * 2),
             
            // Logout
            SizedBox(
              width: double.infinity,
              child: AppButton(
                text: 'Logout',
                type: AppButtonType.secondary,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Logout'),
                      content: const Text('Are you sure you want to logout?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            ref.read(authProvider.notifier).logout();
                            Navigator.pop(context); // Close dialog
                            // Ensure the router redirects based on auth state changes, 
                            // or manually go to login if the listener isn't set up yet.
                            context.goNamed(RouteNames.login);
                          },
                          child: const Text('Logout'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTypography.h3.copyWith(color: AppColors.primary),
        ),
        Text(
          label,
          style: AppTypography.caption.copyWith(color: Colors.grey),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 1,
      color: Colors.grey.shade300,
    );
  }
}
