import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
  int currentStep = 1;
  List<WmStep> steps = [
    WmStep(label:'Identity Document', page:VerificationStep()),
    WmStep(label:'Liveness',page: LivenessStep()),
    WmStep(label:'Review', page: ReviewStep()),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Verify identity')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: WmSpacing.screen),
          child: Column(
            spacing: WmSpacing.md,
            children: [
              StepIndicator(
                current: currentStep,
                total: steps.length,
                label: steps[currentStep-1].label,
              ),
              Expanded(child: steps[currentStep-1].page)
            ],
          ),
        ),
      ),
    );
  }
}
