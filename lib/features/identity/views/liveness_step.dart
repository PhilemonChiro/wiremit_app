import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/identity/controllers/identity_controlller.dart';
import 'package:wm_ui/wm_ui.dart';

class LivenessStep extends ConsumerStatefulWidget {
  const LivenessStep({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LivenessStepState();
}

class _LivenessStepState extends ConsumerState<LivenessStep> {
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: WmSpacing.lg,
      children: [
        GestureDetector(
          onTap: () {
                ref.read(
                  stepNavProvider.notifier
                 ).setIndex(3);
          },
          child: CameraFrame.face(progress: 0.55)),
        Text('Turn your head slowly to the left', style: WmTypography.title),
        Text('Good light, no glasses or hat', style: WmTypography.caption),
        Row(
          mainAxisAlignment: .spaceEvenly,
          children: [
            StatusChip(
              'Look straight',
              icon: CupertinoIcons.check_mark,
              status: .neutral,
            ),
            StatusChip(
              'Blink',
              icon: CupertinoIcons.check_mark,
              status: .neutral,
            ),
            StatusChip('Turn left', withBorder: true, withIcon: false),
            StatusChip('Smile', withBorder: true, withIcon: false),
          ],
        ),
      ],
    );
  }
}
