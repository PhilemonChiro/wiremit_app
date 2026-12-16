import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Whether the balance is hidden, remembered between launches.
class HideBalanceNotifier extends Notifier<bool> {
  static const _key = 'hide_balance';
  static const _storage = FlutterSecureStorage();

  @override
  bool build() {
    _load();
    return true; // hidden until we know, so a hidden balance never flashes
  }

  Future<void> _load() async {
    final saved = await _storage.read(key: _key);
    if (ref.mounted) state = saved == 'true';
  }

  void toggle() {
    state = !state;
    _storage.write(key: _key, value: '$state');
  }
}

final hideBalanceProvider = NotifierProvider<HideBalanceNotifier, bool>(
  HideBalanceNotifier.new,
);
