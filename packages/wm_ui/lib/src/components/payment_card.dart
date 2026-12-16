import 'package:flutter/widgets.dart';

import '../tokens/tokens.dart';

/// Full-size card face. Masked by default: the full number and CVV are only
class PaymentCard extends StatelessWidget {
  const PaymentCard({
    super.key,
    required this.lastFour,
    required this.holderName,
    required this.expiry,
    this.fullNumber,
    this.cvv,
    this.frozen = false,
    this.network = 'VISA',
  });

  final String lastFour;
  final String holderName;
  final String expiry;

  /// Grouped, e.g. '4000 1234 5678 4417'. Null = masked.
  final String? fullNumber;
  final String? cvv;
  final bool frozen;
  final String network;

  bool get _revealed => fullNumber != null;

  static const _digits = [FontFeature.tabularFigures()];

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final cardFaceColour = colors.onCardFace;
    final duration = WmMotion.of(context);
    final number = _revealed ? fullNumber! : lastFour;

    final semantics = _revealed
        ? 'Wiremit $network card. Number $fullNumber. '
              'Expires $expiry. Security code ${cvv ?? ''}'
        : 'Wiremit $network card ending $lastFour, '
              'expires $expiry${frozen ? ', frozen' : ''}';

    return Semantics(
      label: semantics,
      excludeSemantics: true,
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: AspectRatio(
          aspectRatio: 17 / 9,
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: colors.cardFace,
              borderRadius: WmRadius.cardAll,
            ),
            child: LayoutBuilder(
              builder: (context, box) {
                final w = box.maxWidth;
                return Stack(
                  children: [
                    Positioned(
                      right: -w * 0.12,
                      top: -w * 0.08,
                      child: ExcludeSemantics(
                        child: Image.asset(
                          'assets/brand/Wiremit-logo.png',
                          height: w * 0.50,
                          color: colors.onCardFace.withValues(alpha: 0.08),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: AnimatedOpacity(
                        opacity: frozen ? 0.35 : 1,
                        duration: duration,
                        curve: WmMotion.curve,
                        child: Padding(
                          padding: const EdgeInsets.all(WmSpacing.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'wiremit',
                                    style: WmTypography.heading.copyWith(
                                      color: cardFaceColour,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    network,
                                    style: WmTypography.heading.copyWith(
                                      color: cardFaceColour,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              AnimatedSwitcher(
                                duration: duration,
                                reverseDuration: Duration.zero, // Hide at once, no fade on the way out.
                                switchInCurve: WmMotion.curve,
                                switchOutCurve: WmMotion.curve,
                                child: FittedBox(
                                  key: ValueKey(_revealed),
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    number,
                                    maxLines: 1,
                                    style: WmTypography.title.copyWith(
                                      color: cardFaceColour,
                                      fontWeight: FontWeight.w500,
                                      fontFeatures: _digits,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: WmSpacing.lg),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Expanded(
                                    child: _Field(
                                      'Cardholder',
                                      holderName.toUpperCase(),
                                      cardFaceColour,
                                    ),
                                  ),
                                  _Field('Expires', expiry, cardFaceColour),
                                  if (_revealed && cvv != null) ...[
                                    const SizedBox(width: WmSpacing.xl),
                                    _Field('CVV', cvv!, cardFaceColour),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Center(
                          child: AnimatedOpacity(
                            opacity: frozen ? 1 : 0,
                            duration: duration,
                            curve: WmMotion.curve,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: WmSpacing.lg,
                                vertical: WmSpacing.sm,
                              ),
                              decoration: BoxDecoration(
                                color: colors.surface,
                                borderRadius: WmRadius.pillAll,
                              ),
                              child: Text(
                                'Frozen',
                                style: WmTypography.caption.copyWith(
                                  color: colors.textPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field(this.label, this.value, this.color);

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: WmTypography.caption.copyWith(color: color)),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.fade,
          softWrap: false,
          style: WmTypography.body.copyWith(
            color: color,
            fontWeight: FontWeight.w500,
            fontFeatures: PaymentCard._digits,
          ),
        ),
      ],
    );
  }
}

class BlankCard extends StatelessWidget {
  const BlankCard({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return AspectRatio(
      aspectRatio: 85.6 / 53.98,
      child: LayoutBuilder(
        builder: (context, box) {
          final w = box.maxWidth;
          return Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: colors.cardFace,
              borderRadius: WmRadius.cardAll,
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -w * 0.12,
                  top: -w * 0.08,
                  child: ExcludeSemantics(
                    child: Image.asset(
                      'assets/brand/Wiremit-logo.png',
                      height: w * 0.60,
                      color: colors.onCardFace.withValues(alpha: 0.3),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
