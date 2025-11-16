class ThemeService {
  static final ThemeService _instance = ThemeService._internal();

  ThemeService._internal();

  factory ThemeService() => _instance;

  bool _isDark = false;

  bool get isDark => _isDark;

  void toggleTheme() {
    _isDark = !_isDark;
  }
}
