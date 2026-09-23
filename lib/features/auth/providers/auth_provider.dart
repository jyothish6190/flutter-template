import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/result.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/services/analytics_service.dart';
import '../../../core/services/app_logger.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/usecases/login_usecase.dart';
import 'user_data_providers.dart';

class AuthState {
  final bool isLoading;
  final String? errorMessage;
  final User? user;

  AuthState({this.isLoading = false, this.errorMessage, this.user});

  bool get isAuthenticated => user != null;

  AuthState copyWith({bool? isLoading, String? errorMessage, User? user}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      user: user ?? this.user,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  late final LoginUseCase _loginUseCase;
  late final AppLogger _logger;
  late final AnalyticsService _analytics;

  @override
  AuthState build() {
    _loginUseCase = ref.watch(loginUseCaseProvider);
    _logger = ref.watch(loggerProvider);
    _analytics = ref.watch(analyticsProvider);
    return AuthState();
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    _logger.info('Attempting login for $email');

    final result = await _loginUseCase(LoginParams(email, password));
    switch (result) {
      case Success(:final value):
        state = state.copyWith(isLoading: false, user: value);
        _logger.info('Login successful for $email');
        unawaited(_analytics.logLogin());
      case Err(:final error):
        _logger.error('Login failed', error);
        unawaited(
          _analytics.logEvent(
            'login_failed',
            parameters: {'reason': error.runtimeType.toString()},
          ),
        );
        state = state.copyWith(isLoading: false, errorMessage: error.message);
    }
  }

  void logout() {
    unawaited(_analytics.logEvent('logout'));
    state = AuthState();
  }
}

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repo = ref.watch(userRepositoryProvider);
  return LoginUseCase(repo);
});

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
