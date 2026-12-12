import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/dashboard/views/dashboard.dart';
import 'package:wm_ui/wm_ui.dart';

void main() {
  runApp(const ProviderScope(child: WiremitApp()));
}

class WiremitApp extends StatelessWidget {
  const WiremitApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wiremit Practical',
      debugShowCheckedModeBanner: false,
      theme: WmTheme.light(),
      darkTheme: WmTheme.dark(),
      themeMode: ThemeMode.system,
      themeAnimationDuration: WmMotion.platformDefault,
      themeAnimationCurve: WmMotion.curve,
      home: const Dashboard(),
    );
  }
}
