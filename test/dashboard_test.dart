import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/dashboard/models/dashboard_model.dart';
import 'package:wiremit_app/features/dashboard/models/dashboard_repository.dart';
import 'package:wiremit_app/features/dashboard/views/activity_tile.dart';
import 'package:wiremit_app/features/dashboard/views/debug_fail_switch.dart';
import 'package:wiremit_app/main.dart';

class _FakeRepository extends DataRepository {
  _FakeRepository(this.data);

  final Dashboard data;
  bool offline = false;

  @override
  Future<Dashboard> load() async {
    if (offline || DataRepository.fail) throw Exception('offline');
    return data;
  }
}

const _balance = 'USD 1,240.50';

Future<_FakeRepository> _open(
  WidgetTester tester, {
  bool offline = false,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final data = (await tester.runAsync(
    DataRepository(delay: Duration.zero).load,
  ))!;
  final repository = _FakeRepository(data)..offline = offline;
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [dataRepositoryProvider.overrideWithValue(repository)],
      child: const WiremitApp(),
    ),
  );
  await tester.pumpAndSettle();
  return repository;
}

void main() {
  setUpAll(() async {
    final font = FontLoader('packages/wm_ui/Poppins');
    for (final weight in ['Regular', 'Medium', 'SemiBold']) {
      font.addFont(rootBundle.load('packages/wm_ui/fonts/Poppins-$weight.ttf'));
    }
    await font.load();
  });

  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  testWidgets('a hidden balance stays hidden after a restart', (tester) async {
    await _open(tester);
    expect(find.text(_balance), findsOneWidget);
    await tester.tap(find.byTooltip('Hide balance'));
    await tester.pumpAndSettle();
    expect(find.text(_balance), findsNothing);

    await _open(tester);
    expect(find.text(_balance), findsNothing);
    expect(find.byTooltip('Show balance'), findsOneWidget);
  });

  testWidgets('an error can be retried', (tester) async {
    final repository = await _open(tester, offline: true);
    expect(find.text('We couldn\'t load your account'), findsOneWidget);
    repository.offline = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text(_balance), findsOneWidget);
  });

  testWidgets('a failed refresh keeps the data on screen', (tester) async {
    final repository = await _open(tester);
    repository.offline = true;
    await tester.fling(find.text(_balance), const Offset(0, 400), 1000);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('couldn\'t refresh'), findsOneWidget);
    expect(find.text(_balance), findsOneWidget);
  });

  testWidgets('the debug switch shows the error screen', (tester) async {
    addTearDown(() => DataRepository.fail = false);
    await _open(tester);
    await tester.tap(find.text('Profile'));
    await tester.pump();
    final debugSwitch = find.descendant(
      of: find.byType(DebugFailSwitch),
      matching: find.byType(Switch),
    );
    await tester.tap(debugSwitch);
    await tester.pumpAndSettle();
    expect(find.text('We couldn\'t load your account'), findsOneWidget);
  });

  testWidgets('See all opens the list and builds only visible rows', (
    tester,
  ) async {
    await _open(tester);
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(ActivityTile).evaluate().length, lessThan(30));
  });
}
