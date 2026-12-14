import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wm_ui/wm_ui.dart';

class ReviewStep extends ConsumerStatefulWidget {
  const ReviewStep({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ReviewStepState();
}

class _ReviewStepState extends ConsumerState<ReviewStep> {

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: WmSpacing.lg,
      children: [

    ],);
  }
}