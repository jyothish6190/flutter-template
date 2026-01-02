import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/logger_service.dart';
import '../../../core/providers/app_providers.dart';
import '../../../domain/usecases/login_usecase.dart';
import '../../../domain/entities/user.dart';

class AuthState {
  final bool isLoading;
  final String? errorMessage;
  final User? user;

  AuthState({
    this.isLoading = false,
    this.errorMessage,
    this.user,
  });

  bool get isAuthenticated => user != null;

  AuthState copyWith({
    bool? isLoading,
    String? errorMessage,
    User? user,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage, 
      user: user ?? this.user,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  late final LoginUseCase _loginUseCase;
  late final LoggerService _logger;

  @override
  AuthState build() {
    _loginUseCase = ref.watch(loginUseCaseProvider);
    _logger = ref.watch(loggerProvider);
    return AuthState();
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    _logger.info('Attempting login for $email');
    
    try {
      final user = await _loginUseCase(LoginParams(email, password));
      state = state.copyWith(isLoading: false, user: user);
      _logger.info('Login successful for $email');
    } catch (e, stack) {
      _logger.error('Login failed', e, stack); // Fixed: e is object, stack is StackTrace
      state = state.copyWith(
        isLoading: false, 
        errorMessage: e.toString()
      );
    }
  }
  
  void logout() {
    state = AuthState();
  }
}

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repo = ref.watch(userRepositoryProvider);
  return LoginUseCase(repo);
});

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
