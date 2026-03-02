/// View data for login screen presenter.
class LoginViewData {
  const LoginViewData({
    required this.isLoading,
    this.errorMessage,
  });
  final bool isLoading;
  final String? errorMessage;
}
