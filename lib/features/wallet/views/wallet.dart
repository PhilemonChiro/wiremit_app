import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/helper.dart';
import 'package:wiremit_app/core/views/error.dart';
import 'package:wiremit_app/core/views/loading.dart';
import 'package:wiremit_app/core/views/result.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/dashboard/models/dashboard_model.dart';
import 'package:wiremit_app/features/wallet/controllers/wallet_controller.dart';
import 'package:wm_ui/wm_ui.dart';

// class _WalletState extends ConsumerState<Wallet> {
//   final platform = switch (Platform.operatingSystem) {
//     'android' => 'Google',
//     'ios' => 'Apple',
//     _ => 'Google',
//   };
//   bool termsAccepted = false;
//   final int seconds = 60;
//   final codecontroller = TextEditingController();
//   String code = '';

//   @override
//   Widget build(BuildContext context) {
//     final dataprovider = ref.watch(dataProvider);
//     final colors = context.wmColors;
//     return Scaffold(
//       appBar: AppBar(title: Text('Add to $platform Wallet')),

class Wallet extends ConsumerWidget {
  const Wallet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(walletProvider.select((wallet) => wallet.step));
    void close() => Navigator.pop(context);

    ref.listen(walletProvider.select((wallet) => wallet.step), (_, next) {
      if (next == .added) HapticFeedback.mediumImpact();
      if (next == .tooManyAttempts) HapticFeedback.heavyImpact();
    });

    return PopScope(
      canPop: step != .adding,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: step == .confirm,
          title: Text('Add to $walletName'),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(WmSpacing.screen),
            child: ref
                .watch(dataProvider)
                .when(
                  skipError: true,
                  error: (_, _) => const ErrorView(),
                  loading: () => const LoadingView(),
                  data: (data) => AnimatedSwitcher(
                    duration: WmMotion.of(context),
                    child: switch (step) {
                      .confirm => _Confirm(data),
                      .adding => const _Adding(),
                      .added => ResultView(
                        key: const ValueKey('added'),
                        success: true,
                        icon: CupertinoIcons.checkmark_alt,
                        title: 'Card added',
                        message:
                            '${data.card.name} ${data.card.shortLastFour()} is ready to use in $walletName.',
                        actionLabel: 'Done',
                        onAction: close,
                      ),
                      .tooManyAttempts => ResultView(
                        key: const ValueKey('tooManyAttempts'),
                        icon: CupertinoIcons.lock,
                        title: 'Too many wrong codes',
                        message: 'To keep your card safe, we stopped adding it. Your card still works as normal and you can try again from your card.',
                        actionLabel: 'Back to card',
                        onAction: close,
                      ),
                      .notEligible => ResultView(
                        key: const ValueKey('notEligible'),
                        icon: CupertinoIcons.creditcard,
                        title: 'This card can\'t be added',
                        message:
                            '${data.card.name} ${data.card.shortLastFour()} isn\'t eligible for $walletName. You can still use it everywhere else.',
                        actionLabel: 'Back to card',
                        onAction: close,
                      ),
                    },
                  ),
                ),
          ),
        ),
      ),
    );
  }
}

class _Confirm extends ConsumerStatefulWidget {
  const _Confirm(this.data);

  final Dashboard data;

  @override
  ConsumerState<_Confirm> createState() => _ConfirmState();
}

class _ConfirmState extends ConsumerState<_Confirm> {
  final controller = TextEditingController();
  bool termsAccepted = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> verify() async {
    await ref.read(walletProvider.notifier).verify(controller.text);
    // Still on this step means the code was wrong.
    if (!mounted || ref.read(walletProvider).step != .confirm) return;
    HapticFeedback.heavyImpact();
    setState(controller.clear);
  }

  void showTerms() => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (_) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(WmSpacing.screen),
        child: Column(
          spacing: WmSpacing.md,
          crossAxisAlignment: .start,
          children: [
            const Text('Card terms', style: WmTypography.title),
            Text(
              'Payments you make with $walletName use your Wiremit balance.',
            ),
            const Text('Keep your phone locked with a passcode or biometrics.'),
            const Text('If you lose your phone, freeze your card in the app.'),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final wallet = ref.watch(walletProvider);
    final colors = context.wmColors;
    final data = widget.data;
    final left = wallet.attemptsLeft;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              spacing: WmSpacing.md,
              crossAxisAlignment: .start,
              children: [
                CardTile(
                  title: '${data.card.name} ${data.card.shortLastFour()}',
                  subTitle:
                      '${data.firstName} ${data.lastName} • Expires ${data.card.expiry}',
                  leading: const BlankCard(),
                ),
                const Text('Confirm it\'s you', style: WmTypography.title),
                Text(
                  'We sent a 6-digit code to ${data.mobileNumber.replaceRange(6, 9, ' *** ')}',
                  style: WmTypography.caption,
                ),
                CodeInput(
                  controller: controller,
                  onChanged: (_) => setState(() {}),
                  errorText: left < 3 && controller.text.isEmpty
                      ? 'That code isn\'t right. $left ${left == 1 ? 'try' : 'tries'} left.'
                      : null,
                ),
                Center(
                  child: wallet.resendIn > 0
                      ? Text(
                          'Resend code in ${wallet.resendIn ~/ 60}:${'${wallet.resendIn % 60}'.padLeft(2, '0')}',
                          style: WmTypography.caption,
                        )
                      : WmButton.text(
                          'Resend code',
                          onPressed: ref.read(walletProvider.notifier).resend,
                        ),
                ),
                WmCheckbox(
                  value: termsAccepted,
                  onChanged: (value) => setState(() => termsAccepted = value),
                  label: 'I agree to the ',
                  linkLabel: 'card terms for digital wallets',
                  onLinkTap: showTerms,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: WmSpacing.sm),
        WmButton(
          'Verify and add card',
          active: controller.text.length == 6 && termsAccepted,
          loading: wallet.verifying,
          loadingLabel: 'Verifying…',
          onPressed: verify,
        ),
        const SizedBox(height: WmSpacing.xl),
        WmPressable(
          onTap: () => Navigator.pop(context),
          builder: (_) => Text(
            'Cancel',
            style: WmTypography.button.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
              decorationColor: colors.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: WmSpacing.lg),
      ],
    );
  }
}

class _Adding extends StatelessWidget {
  const _Adding();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        spacing: WmSpacing.lg,
        children: [
          const SizedBox(width: 180, child: BlankCard()),
          const CupertinoActivityIndicator(radius: 12),
          Semantics(
            liveRegion: true,
            child: Text(
              'Adding your card to $walletName…',
              style: WmTypography.heading,
              textAlign: TextAlign.center,
            ),
          ),
          Text(
            'This takes a few seconds. Keep the app open.',
            textAlign: TextAlign.center,
            style: WmTypography.caption.copyWith(
              color: context.wmColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
