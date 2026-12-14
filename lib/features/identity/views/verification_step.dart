import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    return Column(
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
        CameraFrame.document()
      ],
    );
  }
}
