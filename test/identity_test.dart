import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wiremit_app/core/helper.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/dashboard/models/dashboard_repository.dart';
import 'package:wiremit_app/features/identity/controllers/camera_controller.dart';
import 'package:wiremit_app/features/identity/controllers/identity_controller.dart';
import 'package:wiremit_app/features/identity/controllers/liveness_controller.dart';
import 'package:wiremit_app/features/identity/models/camera_model.dart';
import 'package:wiremit_app/features/identity/models/liveness_model.dart';
import 'package:wiremit_app/features/identity/models/photo_store.dart';
import 'package:wiremit_app/main.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class _NoCamera extends CameraNotifier {
  _NoCamera(super.lens);

  @override
  CameraModel build() => const CameraModel(.unavailable);
}

class _FakePhotos extends PhotoStore {
  int deletes = 0;

  @override
  Future<void> save(String name, Uint8List photo) async {}

  @override
  Future<Uint8List?> read(String name) async => null;

  @override
  Future<void> deleteAll() async => deletes++;
}

final photos = _FakePhotos();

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
      overrides: [
        dataProvider.overrideWith((ref) => data),
        photoStoreProvider.overrideWithValue(photos),
        cameraProvider.overrideWith2(_NoCamera.new),
      ],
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
    FlutterSecureStorage.setMockInitialValues({});
    final font = FontLoader('packages/wm_ui/Poppins');
    for (final weight in ['Regular', 'Medium', 'SemiBold']) {
      font.addFont(rootBundle.load('packages/wm_ui/fonts/Poppins-$weight.ttf'));
    }
    await font.load();
  });

  test('documents must be JPG, PNG or PDF up to 5 MB', () {
    const limit = 5 * 1024 * 1024;
    expect(validateDocument('passport.PDF', limit), isNull);
    expect(validateDocument('passport.jpg', limit + 1), contains('5 MB'));
    expect(validateDocument('passport.docx', 10), contains('JPG, PNG or PDF'));
  });

  test('an encrypted photo opens only with its own key', () async {
    final photo = Uint8List.fromList(List.generate(1000, (i) => i % 256));
    final key = List.filled(32, 1);
    final encrypted = await encryptPhoto(photo, key);
    expect(encrypted, isNot(containsAllInOrder(photo)));
    expect(await decryptPhoto(encrypted, key), photo);
    expect(decryptPhoto(encrypted, List.filled(32, 2)), throwsException);
  });

  testWidgets('passing every check and submitting puts identity in review', (
    tester,
  ) async {
    await _openLiveness(tester, .passed);
    await _wait(tester, 14);
    expect(find.text('Liveness passed'), findsOneWidget);

    // Retaking the document keeps the passed liveness check.
    await tester.tap(find.text('Retake').first);
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Take photo'));
    await tester.pump();
    expect(find.text('Liveness passed'), findsOneWidget);

    await tester.tap(find.textContaining('I confirm'));
    await tester.pump();
    final before = photos.deletes;
    await tester.tap(find.text('Submit'));
    await _wait(tester, 3);
    expect(find.text('Submitted'), findsOneWidget);
    expect(photos.deletes, greaterThan(before));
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
