import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/blocs/theme_bloc.dart';
import 'package:green/core/widgets/theme_mode_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  test('currentThemeMode reads the loaded mode', () {
    expect(
      currentThemeMode(const ThemeState.loaded(themeMode: ThemeMode.dark)),
      ThemeMode.dark,
    );
    expect(
      currentThemeMode(const ThemeState.loaded(themeMode: ThemeMode.light)),
      ThemeMode.light,
    );
  });

  test('currentThemeMode falls back to system for other states', () {
    expect(currentThemeMode(const ThemeState.loading()), ThemeMode.system);
  });

  test('themeModeIcon maps every mode to a distinct icon', () {
    expect(themeModeIcon(ThemeMode.system), LucideIcons.laptop);
    expect(themeModeIcon(ThemeMode.light), LucideIcons.sun);
    expect(themeModeIcon(ThemeMode.dark), LucideIcons.moon);
  });
}
