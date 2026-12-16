import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wiremit_app/core/controllers/theme_controller.dart';
import 'package:wiremit_app/core/views/theme_switcher.dart';
import 'package:wm_ui/wm_ui.dart';

Future<void> _open(WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      child: Consumer(
        builder: (_, ref, _) => MaterialApp(
          theme: WmTheme.light(),
          darkTheme: WmTheme.dark(),
          themeMode: ref.watch(themeProvider),
          home: const Scaffold(body: ThemeSwitcher()),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the chosen theme is remembered after a restart', (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    Brightness brightness() =>
        Theme.of(tester.element(find.byType(ThemeSwitcher))).brightness;

    await _open(tester);
    expect(brightness(), Brightness.light); // the test phone is in light mode
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.dark);

    await _open(tester);
    expect(brightness(), Brightness.dark);
  });
}
