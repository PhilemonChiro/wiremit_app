import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';
import 'wm_pressable.dart';

enum WalletPlatform { apple, google }

/// Official "Add to Apple Wallet" / "Add to Google Wallet" button.
class WalletButton extends StatelessWidget {
  const WalletButton({super.key, required this.onPressed, this.platform});

  final VoidCallback onPressed;

  /// Override for the gallery; defaults to the device's platform.
  final WalletPlatform? platform;

  static WalletPlatform get current =>
      defaultTargetPlatform == TargetPlatform.iOS
      ? WalletPlatform.apple
      : WalletPlatform.google;

  @override
  Widget build(BuildContext context) {
    final (asset, label) = switch (platform ?? current) {
      WalletPlatform.apple => (
        'assets/wallet/add_to_apple_wallet.png',
        'Add to Apple Wallet',
      ),
      WalletPlatform.google => (
        'assets/wallet/add_to_google_wallet.png',
        'Add to Google Wallet',
      ),
    };

    return WmPressable(
      onTap: onPressed,
      semanticLabel: label,
      builder: (_) => ExcludeSemantics(
        child: Center(
          child: Image.asset(
            asset,
            package: 'wm_ui',
            height: WmSizes.buttonHeight,
            fit: BoxFit.contain,
            // Until the official artwork is added, show a plain stand-in.
            errorBuilder: (_, _, _) => _Fallback(label),
          ),
        ),
      ),
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    // Platform colours, not ours: both wallet buttons are black with white text.
    return Container(
      height: WmSizes.buttonHeight,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: WmSpacing.xl),
      decoration: BoxDecoration(
        color: const Color(0xFF000000),
        borderRadius: WmRadius.inputAll,
      ),
      child: Text(
        label,
        style: WmTypography.button.copyWith(color: const Color(0xFFFFFFFF)),
      ),
    );
  }
}
