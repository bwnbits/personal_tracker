import 'package:flutter_test/flutter_test.dart';
import 'package:personal_tracker/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('invalid saved theme falls back to system', () async {
    SharedPreferences.setMockInitialValues({
      'theme_preference': 'not_a_theme',
    });

    final provider = await ThemeProvider.loadTheme();

    expect(provider.themeName, 'system');
  });

  test('legacy creme theme name is normalized', () async {
    SharedPreferences.setMockInitialValues({
      'theme_preference': 'creme',
    });

    final provider = await ThemeProvider.loadTheme();

    expect(provider.themeName, 'bwnbits_cream');
  });

  test('custom RGB theme name is loaded', () async {
    SharedPreferences.setMockInitialValues({
      'theme_preference': ThemeProvider.customThemeKey,
    });

    final provider = await ThemeProvider.loadTheme();

    expect(provider.themeName, ThemeProvider.customThemeKey);
  });
}
