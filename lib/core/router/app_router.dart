import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'page_transitions.dart';
import '../../features/home/home_screen.dart';
import '../../features/auth/login/login_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/auth/signup/signup_screen.dart';
import '../../features/auth/forgot_password/forgot_password_screen.dart';
import '../../features/auth/otp/otp_screen.dart';
import '../../features/tasks/task_list/task_list_screen.dart';
import '../../features/tasks/task_detail/task_detail_screen.dart';
import '../../features/notes/note_list/note_list_screen.dart';
import '../../features/notifications/notification_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/calendar/calendar_screen.dart';
import '../widgets/scaffold_with_navbar.dart';
import 'auth_routes.dart';

class RouteNames {
  static const String tasks = 'tasks';
  static const String notes = 'notes';
  static const String calendar = 'calendar';
  static const String notifications = 'notifications';
  static const String settings = 'settings';
  static const String login = 'login';
  static const String profile = 'profile';
  static const String taskDetail = 'taskDetail';
}

class AppRouter {
  static GoRouter create({List<NavigatorObserver> observers = const []}) {
    return GoRouter(
      observers: observers,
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
                  pageBuilder:
                      (context, state) =>
                          const NoTransitionPage(child: TaskListScreen()),
                ),
              ],
            ),
            // Branch B: Notes
            StatefulShellBranch(
              routes: [
                GoRoute(
                  name: RouteNames.notes,
                  path: '/notes',
                  pageBuilder:
                      (context, state) =>
                          const NoTransitionPage(child: NoteListScreen()),
                ),
              ],
            ),
            // Branch C: Calendar
            StatefulShellBranch(
              routes: [
                GoRoute(
                  name: RouteNames.calendar,
                  path: '/calendar',
                  pageBuilder:
                      (context, state) =>
                          const NoTransitionPage(child: CalendarScreen()),
                ),
              ],
            ),
            // Branch D: Profile
            StatefulShellBranch(
              routes: [
                GoRoute(
                  name: RouteNames.profile,
                  path: '/profile',
                  pageBuilder:
                      (context, state) =>
                          const NoTransitionPage(child: ProfileScreen()),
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
        GoRoute(
          name: RouteNames.taskDetail,
          path: '/task/:id',
          pageBuilder: (context, state) {
            final taskId = state.pathParameters['id']!;
            return PageTransitions.slideRight(
              context: context,
              state: state,
              child: TaskDetailScreen(taskId: taskId),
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
}
