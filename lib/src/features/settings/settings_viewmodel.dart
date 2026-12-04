import 'package:flutter/material.dart';
import 'package:vendas_app/src/data/repositories/settings/settings_repository.dart';

class SettingsViewModel extends ChangeNotifier {
  final SettingsRepository? _repository;
  bool _isDarkMode = false;
  bool _hasUserInteracted = false;

  SettingsViewModel([this._repository]);

  bool get isDarkMode => _isDarkMode;

  Future<void> loadTheme() async {
    final repository = _repository;
    if (repository == null) return;

    final savedIsDarkMode = await repository.isDarkMode();
    if (_hasUserInteracted) return;

    if (_isDarkMode != savedIsDarkMode) {
      _isDarkMode = savedIsDarkMode;
      notifyListeners();
    }
  }

  Future<void> toggleTheme() async {
    _hasUserInteracted = true;
    _isDarkMode = !_isDarkMode;
    notifyListeners();

    await _repository?.setDarkMode(_isDarkMode);
  }
}
