import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/identity/views/liveness_step.dart';
import 'package:wm_ui/wm_ui.dart';

import '../models/identity_model.dart';

class VerificationStep extends ConsumerStatefulWidget {
  const VerificationStep({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _VerifyStepState();
}

class _VerifyStepState extends ConsumerState<VerificationStep> {
  DocumentType selectedDocumentType = DocumentType.passport;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return Column(
      children: [
        Expanded(
          child: Column(
            spacing: WmSpacing.md,
            children: [
              PillSwitcher<DocumentType>(
                segments: const {
                  DocumentType.passport: 'Passport',
                  DocumentType.nationalId: 'National ID',
                  DocumentType.licence: 'Licence',
                },
                selected: selectedDocumentType,
                onChanged: (DocumentType doctype) {
                  setState(() {
                    selectedDocumentType = doctype;
                  });
                },
              ),
              CameraFrame.document(),
              Text(
                'Fit the photo page inside the frame',
                style: WmTypography.caption,
              ),
              Row(
                mainAxisAlignment: .spaceEvenly,
                children: [
                  StatusChip('No glare', withBorder: true, withIcon: false),
                  StatusChip(
                    'All corners visible',
                    withBorder: true,
                    withIcon: false,
                  ),
                  StatusChip('In focus', withBorder: true, withIcon: false),
                ],
              ),
            ],
          ),
        ),

        Row(
          mainAxisAlignment: .spaceEvenly,
          children: [
            WmPressable(
              onTap: () {},
              builder: (_) => Text(
                'Upload a file',
                style: WmTypography.button.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.underline,
                  decorationColor: colors.textPrimary,
                ),
              ),
            ),

            WmPressable(
              onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => const LivenessStep(),
                      ),
                    );
              },
              builder: (_) => Stack(
                alignment: .center,
                children: [
                  AnimatedContainer(
                    duration: WmMotion.standard,
                    curve: WmMotion.curve,
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      border: Border.all(color: colors.textPrimary, width: 3),
                      shape: .circle,
                    ),
                  ),
                  AnimatedContainer(
                    duration: WmMotion.standard,
                    curve: WmMotion.curve,
                    width: 57,
                    height: 57,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      shape: .circle,
                    ),
                  ),
                ],
              ),
            ),
            Icon(CupertinoIcons.camera_rotate),
          ],
        ),

        SizedBox(height: WmSpacing.xl),
      ],
    );
  }
}
