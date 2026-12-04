import 'settings_local_datasource.dart';

class SettingsMemoryLocalDatasource implements SettingsLocalDatasource {
  bool _isDarkMode;

  SettingsMemoryLocalDatasource({bool initialDarkMode = false})
      : _isDarkMode = initialDarkMode;

  @override
  Future<bool> isDarkMode() async => _isDarkMode;

  @override
  Future<void> setDarkMode(bool isDarkMode) async {
    _isDarkMode = isDarkMode;
  }
}
