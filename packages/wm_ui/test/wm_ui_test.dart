import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wm_ui/wm_ui.dart';

Widget _host(Widget child) => MaterialApp(
  theme: WmTheme.light(),
  home: Scaffold(body: child),
);

void main() {
  testWidgets('CardTile lays out with a card thumbnail at 2x text', (
    tester,
  ) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2)),
        child: _host(
          const CardTile(
            title: 'Wiremit Visa',
            subTitle: '•••• 4417',
            // Same unbounded AspectRatio shape as BlankCard, without its app asset.
            leading: AspectRatio(
              aspectRatio: 85.6 / 53.98,
              child: ColoredBox(color: Colors.black),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Wiremit Visa'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('WmCheckbox reports taps on the whole row', (tester) async {
    bool? value;
    await tester.pumpWidget(
      _host(
        WmCheckbox(
          value: false,
          label: 'I accept the terms',
          onChanged: (v) => value = v,
        ),
      ),
    );
    await tester.tap(find.text('I accept the terms'));
    expect(value, isTrue);
  });
}
