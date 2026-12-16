import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wm_ui/wm_ui.dart';

/// Allows 3% of pixels to differ: Linux (CI) draws these chips 2.64%
/// differently from a Mac. Changing any chip's background is over 3.7%.
class _TolerantComparator extends LocalFileComparator {
  _TolerantComparator(super.testFile);

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final result = await GoldenFileComparator.compareLists(
      imageBytes,
      await getGoldenBytes(golden),
    );
    if (result.passed || result.diffPercent <= 0.03) return true;
    throw FlutterError(await generateFailureOutput(result, golden, basedir));
  }
}

void main() {
  setUpAll(() {
    final folder = (goldenFileComparator as LocalFileComparator).basedir;
    goldenFileComparator = _TolerantComparator(
      folder.resolve('status_chip_golden_test.dart'),
    );
  });

  // Text draws as blocks: the test font looks the same on every machine.
  for (final (name, theme) in [
    ('light', WmTheme.light()),
    ('dark', WmTheme.dark()),
  ]) {
    testWidgets('StatusChip in $name', (tester) async {
      tester.view.physicalSize = const Size(200, 200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: theme,
          home: const Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: WmSpacing.md,
                children: [
                  StatusChip('Paid', status: WmStatus.success),
                  StatusChip('Pending', status: WmStatus.warning),
                  StatusChip('Failed', status: WmStatus.error),
                  StatusChip('Cancelled', status: WmStatus.neutral),
                ],
              ),
            ),
          ),
        ),
      );

      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('goldens/status_chip_$name.png'),
      );
    });
  }
}
