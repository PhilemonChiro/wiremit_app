import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wm_ui/wm_ui.dart';

class ReviewStep extends ConsumerStatefulWidget {
  const ReviewStep({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ReviewStepState();
}

class _ReviewStepState extends ConsumerState<ReviewStep> {
  bool consentConfirmed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return Column(
      spacing: WmSpacing.lg,
      children: [
        CardTile(
          title: 'Passport photo page',
          subTitle: 'Clear and readable',
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(WmRadius.card),
            child: Image.network(
              'https://images.pexels.com/photos/31848622/pexels-photo-31848622.jpeg',
            ),
          ),
          trailing: WmPressable(
            onTap: () {
              Navigator.pop(context);
            },
            builder: (_) => Text(
              'Retake',
              style: WmTypography.button.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
                decorationColor: colors.textPrimary,
              ),
            ),
          ),
          onTap: () {},
        ),
        CardTile(
          title: 'Selfie check',
          subTitle: 'liveness passed',
          leading: ClipOval(
            child: Image.network(
              'https://images.pexels.com/photos/31848622/pexels-photo-31848622.jpeg',
            ),
          ),
          trailing: WmPressable(
            onTap: () {
              Navigator.pop(context);
            },
            builder: (_) => Text(
              'Retake',
              style: WmTypography.button.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
                decorationColor: colors.textPrimary,
              ),
            ),
          ),
          onTap: () {},
        ),
        SizedBox(height: WmSpacing.md),
        WmCheckbox(
          value: consentConfirmed,
          onChanged: (state) {
            setState(() {
              consentConfirmed = state;
            });
          },
          label: 'I confirm these photos are of me and agree to Wiremit checking them to verify my identity',
        ),
        Row(
          crossAxisAlignment: .start,
          spacing: WmSpacing.md,
          children: [
            Container(
              height: 18,
              width: 18,
              decoration: BoxDecoration(
                shape: .circle,
                border: Border.all(color: colors.textSecondary),
              ),
            ),
            Flexible(
              child: Text(
                'Your photos are encrypted on this phone and delted once submitted',
                style: WmTypography.caption,
              ),
            ),
          ],
        ),
        Spacer(),

        WmButton('Submit', onPressed: () {}, active: consentConfirmed),
      ],
    );
  }
}
