/// View data for settings presenter.
class SettingsViewData {
  const SettingsViewData({
    required this.pushNotificationsEnabled,
    required this.darkModeEnabled,
    required this.version,
  });
  final bool pushNotificationsEnabled;
  final bool darkModeEnabled;
  final String version;
}
