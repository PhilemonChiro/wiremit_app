import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/identity/controllers/identity_controlller.dart';
import 'package:wiremit_app/features/identity/models/identity_model.dart';
import 'package:wiremit_app/features/identity/views/liveness_step.dart';
import 'package:wiremit_app/features/identity/views/review_step.dart';
import 'package:wiremit_app/features/identity/views/verification_step.dart';
import 'package:wm_ui/wm_ui.dart';

class Identity extends ConsumerStatefulWidget {
  const Identity({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _VerifyState();
}

class _VerifyState extends ConsumerState<Identity> {
  List<WmStep> steps = [
    WmStep(
      pageTitle: 'Verify Identity',
      stepTitle: 'Identity Document',
      page: VerificationStep(),
    ),
    WmStep(
      pageTitle: 'Selfie check',
      stepTitle: 'Liveness',
      page: LivenessStep(),
    ),
    WmStep(
      pageTitle: 'Check your photos',
      stepTitle: 'Review',
      page: ReviewStep(),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final stepnavindex = ref.watch(stepNavProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(steps[stepnavindex - 1].pageTitle),
        automaticallyImplyLeading: stepnavindex == 2 ? false : true,
        leading: stepnavindex == 2
            ? null
            : GestureDetector(
                onTap: () {
                  stepnavindex > 1
                      ? ref
                            .read(stepNavProvider.notifier)
                            .setIndex(stepnavindex - 1)
                      : Navigator.pop(context);
                },
                child: const BackButtonIcon(),
              ),
        actions: stepnavindex == 2
            ? [
                IconButton(
                  onPressed: () {
                    ref.read(stepNavProvider.notifier).setIndex(1);
                  },
                  icon: Icon(CupertinoIcons.clear),
                ),
              ]
            : null,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: WmSpacing.screen),
          child: Column(
            spacing: WmSpacing.md,
            children: [
              StepIndicator(
                current: stepnavindex,
                total: steps.length,
                label: steps[stepnavindex - 1].stepTitle,
              ),
              Expanded(child: steps[stepnavindex - 1].page),
            ],
          ),
        ),
      ),
    );
  }
}
