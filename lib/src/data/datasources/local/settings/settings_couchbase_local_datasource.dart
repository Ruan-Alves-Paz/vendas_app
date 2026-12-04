import 'package:vendas_app/src/services/couchbase_service.dart';
import 'settings_local_datasource.dart';

class SettingsCouchbaseLocalDatasource implements SettingsLocalDatasource {
  static const _collectionName = 'settings';
  static const _themeDocumentId = 'theme_preference';
  static const _isDarkModeKey = 'isDarkMode';

  final CouchbaseService _couchbaseService;

  SettingsCouchbaseLocalDatasource(this._couchbaseService);

  @override
  Future<bool> isDarkMode() async {
    final data = await _couchbaseService.getDocument(
      _collectionName,
      _themeDocumentId,
    );
    if (data == null) {
      return false;
    }
    return (data[_isDarkModeKey] as bool?) ?? false;
  }

  @override
  Future<void> setDarkMode(bool isDarkMode) async {
    await _couchbaseService.saveDocument(
      _collectionName,
      _themeDocumentId,
      {_isDarkModeKey: isDarkMode},
    );
  }
}
