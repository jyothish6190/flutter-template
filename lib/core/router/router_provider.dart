import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/core_providers.dart';
import 'app_router.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final analytics = ref.watch(analyticsProvider);
  return AppRouter.create(observers: [analytics.routeObserver]);
});
