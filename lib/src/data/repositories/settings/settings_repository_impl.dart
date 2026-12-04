import 'package:vendas_app/src/data/datasources/local/settings/settings_local_datasource.dart';
import 'settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDatasource _datasource;

  SettingsRepositoryImpl(this._datasource);

  @override
  Future<bool> isDarkMode() => _datasource.isDarkMode();

  @override
  Future<void> setDarkMode(bool isDarkMode) => _datasource.setDarkMode(isDarkMode);
}
