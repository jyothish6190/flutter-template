import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'page_transitions.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/auth/screens/signup_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/otp_screen.dart';
import 'auth_routes.dart';

class RouteNames {
  static const String home = 'home';
  static const String login = 'login';
  static const String profile = 'profile';
}

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        name: RouteNames.home,
        path: '/',
        pageBuilder: (context, state) {
          return PageTransitions.fadeScale(
            context: context,
            state: state,
            child: const HomeScreen(),
          );
        },
      ),
      GoRoute(
        name: RouteNames.login,
        path: '/login',
        pageBuilder: (context, state) {
          return PageTransitions.slideRight(
            context: context,
            state: state,
            child: const LoginScreen(),
          );
        },
      ),
      GoRoute(
        name: RouteNames.profile,
        path: '/profile',
        pageBuilder: (context, state) {
          return PageTransitions.slideRight(
            context: context,
            state: state,
            child: const ProfileScreen(),
          );
        },
      ),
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
