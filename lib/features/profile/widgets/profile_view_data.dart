/// View data for profile presenter.
class ProfileViewData {
  const ProfileViewData({
    required this.displayName,
    required this.email,
    this.photoUrl,
  });
  final String displayName;
  final String email;
  final String? photoUrl;
}
