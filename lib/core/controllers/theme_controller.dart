import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Follows the phone unless the customer picks light or dark.
class ThemeNotifier extends Notifier<ThemeMode> {
  static const _key = 'theme_mode';
  static const _storage = FlutterSecureStorage();

  @override
  ThemeMode build() {
    _load();
    return ThemeMode.system;
  }

  Future<void> _load() async {
    final saved = await _storage.read(key: _key);
    if (ref.mounted) state = ThemeMode.values.asNameMap()[saved] ?? .system;
  }

  void select(ThemeMode mode) {
    state = mode;
    _storage.write(key: _key, value: mode.name);
  }
}

final themeProvider = NotifierProvider<ThemeNotifier, ThemeMode>(
  ThemeNotifier.new,
);
