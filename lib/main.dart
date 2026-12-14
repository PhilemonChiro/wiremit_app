import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/dashboard/views/dashboard.dart';
import 'package:wiremit_app/features/gallery/views/gallery.dart';
import 'package:wm_ui/wm_ui.dart';

void main() {
  runApp(const ProviderScope(child: WiremitApp()));
}

// 1. State Notifier for the active navigation index
class AppNotifier extends Notifier<int> {
  @override
  int build() => 0;
  void setIndex(int index) => state = index;
}

final navIndexProvider = NotifierProvider<AppNotifier, int>(
  AppNotifier.new,
);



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
      home: NavigationContainer(),
    );
  }
}

class NavigationContainer extends ConsumerWidget {
  const new({super.key});

  static const _pages = [Dashboard(), Placeholder(), Placeholder(), Gallery()];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navIndexProvider);
    final colors = context.wmColors;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20 ),
        child: IndexedStack(index: currentIndex, children: _pages),
      ),
      bottomNavigationBar: 
         
          Container(
            decoration: BoxDecoration(
              border: Border(top:BorderSide(color: colors.neutralBg))
            ),
            child: NavigationBar(
              selectedIndex: currentIndex,
              onDestinationSelected: (index) {
                ref.read(navIndexProvider.notifier).setIndex(index);
              },
              animationDuration: Duration.zero,
              indicatorShape: CircleBorder(),
              destinations: [
                NavigationDestination(
                  icon: Icon(CupertinoIcons.square_grid_2x2),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(CupertinoIcons.creditcard),
                  label: 'Cards',
                ),
                NavigationDestination(
                  icon: Icon(CupertinoIcons.graph_square),
                  label: 'Activity',
                ),
                NavigationDestination(
                  icon: Icon(CupertinoIcons.person),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        
      
    );
  }
}
