import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/identity/controllers/identity_controller.dart';
import 'package:wm_ui/wm_ui.dart';

class ReviewStep extends ConsumerStatefulWidget {
  const ReviewStep({super.key});

  @override
  ConsumerState<ReviewStep> createState() => _ReviewStepState();
}

class _ReviewStepState extends ConsumerState<ReviewStep> {
  bool consentConfirmed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final identity = ref.watch(identityProvider);
    final notifier = ref.read(identityProvider.notifier);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              spacing: WmSpacing.lg,
              children: [
                CardTile(
                  title: identity.documentType.label,
                  subTitle: 'Clear and readable',
                  leading: const _Photo(
                    IdentityNotifier.document,
                    CupertinoIcons.doc_text,
                  ),
                  trailing: _Retake(
                    'Retake document',
                    onTap: () => notifier.goTo(.document),
                  ),
                ),
                CardTile(
                  title: 'Selfie check',
                  subTitle: 'Liveness passed',
                  leading: const _Photo(
                    IdentityNotifier.selfie,
                    CupertinoIcons.person_crop_circle,
                  ),
                  trailing: _Retake(
                    'Retake selfie check',
                    onTap: () => notifier.goTo(.liveness),
                  ),
                ),
                WmCheckbox(
                  value: consentConfirmed,
                  onChanged: (value) =>
                      setState(() => consentConfirmed = value),
                  label: 'I confirm these photos are of me and agree to Wiremit checking them to verify my identity',
                ),
                Row(
                  spacing: WmSpacing.md,
                  children: [
                    Icon(
                      CupertinoIcons.lock,
                      size: WmSizes.icon,
                      color: colors.textSecondary,
                    ),
                    const Expanded(
                      child: Text(
                        'Your photos are encrypted on this phone and deleted once submitted',
                        style: WmTypography.caption,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        WmButton(
          'Submit',
          active: consentConfirmed,
          loading: identity.submitting,
          loadingLabel: 'Submitting…',
          onPressed: notifier.submit,
        ),
      ],
    );
  }
}

class _Retake extends StatelessWidget {
  const _Retake(this.semanticLabel, {required this.onTap});

  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return WmPressable(
      onTap: onTap,
      semanticLabel: semanticLabel,
      builder: (_) => Text(
        'Retake',
        style: WmTypography.button.copyWith(
          color: colors.textPrimary,
          fontWeight: FontWeight.w700,
          decoration: TextDecoration.underline,
          decorationColor: colors.textPrimary,
        ),
      ),
    );
  }
}

/// Thumbnail, or [icon] for a PDF and when there is no camera.
class _Photo extends ConsumerWidget {
  const _Photo(this.name, this.icon);

  final String name;
  final IconData icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photo = ref.watch(photoProvider(name)).value;
    final fallback = Icon(icon, size: 32);
    if (photo == null) return fallback;
    return ClipRRect(
      borderRadius: WmRadius.inputAll,
      child: Image.memory(
        photo,
        height: 44,
        fit: BoxFit.cover,
        cacheWidth: 168, // decode small: the full photo would waste memory
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}
