import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/dashboard/models/dashboard_repository.dart';
import 'package:wiremit_app/features/identity/controllers/liveness_controller.dart';
import 'package:wiremit_app/features/identity/models/liveness_model.dart';
import 'package:wiremit_app/main.dart';

Future<void> _openLiveness(WidgetTester tester, LivenessResult result) async {
  LivenessNotifier.debugResult = result;
  addTearDown(() => LivenessNotifier.debugResult = LivenessResult.passed);
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final data = (await tester.runAsync(
    DataRepository(delay: Duration.zero).load,
  ))!;
  await tester.pumpWidget(
    ProviderScope(
      overrides: [dataProvider.overrideWith((ref) => data)],
      child: const WiremitApp(),
    ),
  );
  await tester.pump();
  await tester.tap(find.text('Start'));
  await tester.pumpAndSettle();
  await tester.tap(find.bySemanticsLabel('Take photo'));
  await tester.pump();
}

Future<void> _wait(WidgetTester tester, int seconds) async {
  for (var i = 0; i < seconds * 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() async {
    final font = FontLoader('packages/wm_ui/Poppins');
    for (final weight in ['Regular', 'Medium', 'SemiBold']) {
      font.addFont(rootBundle.load('packages/wm_ui/fonts/Poppins-$weight.ttf'));
    }
    await font.load();
  });

  testWidgets('passing every check and submitting puts identity in review', (
    tester,
  ) async {
    await _openLiveness(tester, .passed);
    await _wait(tester, 5);
    await _wait(tester, 9);
    expect(find.text('Liveness passed'), findsOneWidget);

    // Retaking the document keeps the passed liveness check.
    await tester.tap(find.text('Retake').first);
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Take photo'));
    await tester.pump();
    expect(find.text('Liveness passed'), findsOneWidget);

    await tester.tap(find.textContaining('I confirm'));
    await tester.pump();
    await tester.tap(find.text('Submit'));
    await _wait(tester, 3);
    expect(find.text('Submitted'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await _wait(tester, 1);
    expect(find.textContaining('being reviewed'), findsOneWidget);
  });

  testWidgets('a failed check gives advice and can be retried', (tester) async {
    await _openLiveness(tester, .failed);
    await _wait(tester, 6);
    expect(find.text('Liveness failed'), findsOneWidget);
    expect(find.textContaining('good light'), findsOneWidget);

    LivenessNotifier.debugResult = LivenessResult.passed;
    await tester.tap(find.text('Try again'));
    await _wait(tester, 14);
    expect(find.text('Liveness passed'), findsOneWidget);
  });

  testWidgets('a check that is never completed times out', (tester) async {
    await _openLiveness(tester, .timedOut);
    await _wait(tester, 12);
    expect(find.text('Liveness failed'), findsNothing);
    await _wait(tester, 2);
    expect(find.textContaining('ran out of time'), findsOneWidget);
  });
}
