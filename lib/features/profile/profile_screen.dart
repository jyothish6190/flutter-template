import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/app_router.dart';
import '../auth/providers/auth_provider.dart';
import 'widgets/profile_presenter.dart';
import 'widgets/profile_view_data.dart';

/// Container: handles auth state, logout, navigation.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;

    final data = ProfileViewData(
      displayName: user?.displayName ?? 'John Doe',
      email: user?.email ?? 'john.doe@example.com',
      photoUrl: user?.photoUrl,
    );

    return ProfilePresenter(
      data: data,
      onEditProfile: () {},
      onSettings: () => context.pushNamed(RouteNames.settings),
      onHelpSupport: () {},
      onLogout: () {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Logout'),
            content: const Text('Are you sure you want to logout?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  ref.read(authProvider.notifier).logout();
                  Navigator.pop(ctx);
                  context.goNamed(RouteNames.login);
                },
                child: const Text('Logout'),
              ),
            ],
          ),
        );
      },
    );
  }
}
