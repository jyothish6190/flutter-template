import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'page_transitions.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/auth/screens/signup_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/otp_screen.dart';
import '../../features/tasks/screens/task_list_screen.dart';
import '../../features/notes/screens/note_list_screen.dart';
import '../../features/notifications/screens/notification_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../widgets/scaffold_with_navbar.dart';
import 'auth_routes.dart';

class RouteNames {
  static const String tasks = 'tasks';
  static const String notes = 'notes';
  static const String notifications = 'notifications';
  static const String settings = 'settings';
  static const String login = 'login';
  static const String profile = 'profile';
}

class AppRouter {
  static final GoRouter router = GoRouter(
    // Initial route is now covered by shell, but we redirect if not logged in ideally
    // For now, let's keep '/' as the tasks page inside the shell
    initialLocation: '/',
    routes: <RouteBase>[
      // Shell Route for Bottom Navigation
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          // Branch A: Tasks (Home)
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: RouteNames.tasks,
                path: '/',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: TaskListScreen(),
                ),
              ),
            ],
          ),
          // Branch B: Notes
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: RouteNames.notes,
                path: '/notes',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: NoteListScreen(),
                ),
              ),
            ],
          ),
          // Branch C: Profile
          StatefulShellBranch(
            routes: [
               GoRoute(
                name: RouteNames.profile,
                path: '/profile',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: ProfileScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
      // Auth Routes (Outside Shell)
      GoRoute(
        name: RouteNames.settings,
        path: '/settings',
        pageBuilder: (context, state) {
           return PageTransitions.slideRight(
            context: context,
            state: state,
            child: const SettingsScreen(),
          );
        },
      ),
      GoRoute(
        name: RouteNames.notifications,
        path: '/notifications',
        pageBuilder: (context, state) {
           return PageTransitions.slideRight(
            context: context,
            state: state,
            child: const NotificationScreen(),
          );
        },
      ),
      // Auth Routes (Outside Shell)
      GoRoute(
        name: AuthRoutes.signup,
        path: '/signup',
        pageBuilder: (context, state) {
          return PageTransitions.slideRight(
            context: context,
            state: state,
            child: const SignUpScreen(),
          );
        },
      ),
      GoRoute(
        name: AuthRoutes.forgotPassword,
        path: '/forgot-password',
        pageBuilder: (context, state) {
          return PageTransitions.slideRight(
            context: context,
            state: state,
            child: const ForgotPasswordScreen(),
          );
        },
      ),
      GoRoute(
        name: AuthRoutes.verifyOtp,
        path: '/verify-otp',
        pageBuilder: (context, state) {
          return PageTransitions.slideRight(
            context: context,
            state: state,
            child: const OtpScreen(),
          );
        },
      ),
    ],
  );
}
