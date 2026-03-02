import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/app_router.dart';
import 'widgets/home_presenter.dart';

/// Container: handles all external actions (navigation).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return HomePresenter(
      onNavigateToProfile: () => context.goNamed(RouteNames.profile),
      onNavigateToLogin: () => context.goNamed(RouteNames.login),
    );
  }
}
