import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/dashboard/models/dashboard_repository.dart';
import 'package:wiremit_app/main.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  FlutterSecureStorage.setMockInitialValues({});
  final repo = DataRepository(delay: Duration.zero);

  test('loads the seeded dashboard from bundled JSON', () async {
    final data = await repo.load();
    expect(data.firstName, 'Rudo');
    expect(data.balanceMinor, 124050);
    expect(data.card.pan, endsWith('4417'));
    expect(data.activity, hasLength(1000));
  });

  test('fail switch surfaces an error', () async {
    DataRepository.fail = true;
    addTearDown(() => DataRepository.fail = false);
    expect(repo.load(), throwsException);
  });

  testWidgets('dashboard shows the customer once data loads', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532); // iPhone 15
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final data = (await tester.runAsync(repo.load))!;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [dataProvider.overrideWith((ref) => data)],
        child: const WiremitApp(),
      ),
    );
    await tester.pump();

    expect(find.text('Rudo'), findsOneWidget);
  });
}
