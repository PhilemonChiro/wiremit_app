import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/models/app_model.dart';
import 'package:wiremit_app/core/models/card_model.dart';
import 'package:wiremit_app/core/models/identity_model.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wiremit_app/features/dashboard/views/dashboard.dart';
import 'package:wiremit_app/features/gallery/views/gallery.dart';
import 'package:wm_ui/wm_ui.dart';
import 'package:wiremit_app/features/card_details/views/card_details.dart';
import 'package:wiremit_app/features/dashboard/views/activity.dart';
import 'package:wiremit_app/core/controllers/theme_controller.dart';

void main() {
  runApp(const ProviderScope(child: WiremitApp()));
}

// 1. State Notifier
class AppNotifier extends Notifier<AppModel> {
  @override
  AppModel build() {
    ref.listen(dataProvider, (previous, next) {
      final data = next.value;
      if (data == null || previous?.value != null) return;
      state = AppModel(
        data.card.walletStatus,
        data.identityStatus,
        state.mainNavPageIndex,
        data.card.frozen,
        data.card.contactlessPayments,
        data.card.onlinePayments,
      );
    });

    return AppModel(
      WalletStatus.notAdded,
      IdentityStatus.notStarted,
      0,
      false,
      true,
      true,
    );
  }

  void setState({
    WalletStatus? walletStatus,
    IdentityStatus? identityStatus,
    int? mainNavPageIndex,
    bool? cardFrozen,
    bool? contactlessPayments,
    bool? onlinePayments,
  }) {
    state = AppModel(
      walletStatus ?? state.walletStatus,
      identityStatus ?? state.identityStatus,
      mainNavPageIndex ?? state.mainNavPageIndex,
      cardFrozen ?? state.cardFrozen,
      contactlessPayments ?? state.contactlessPayments,
      onlinePayments ?? state.onlinePayments,
    );
  }
}

final appProvider = NotifierProvider<AppNotifier, AppModel>(AppNotifier.new);

class WiremitApp extends ConsumerWidget {
  const WiremitApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Wiremit Practical',
      debugShowCheckedModeBanner: false,
      theme: WmTheme.light(),
      darkTheme: WmTheme.dark(),
      themeMode: ref.watch(themeProvider),
      themeAnimationDuration: WmMotion.platformDefault,
      themeAnimationCurve: WmMotion.curve,
      home: NavigationContainer(),
    );
  }
}

class NavigationContainer extends ConsumerWidget {
  const NavigationContainer({super.key});

  static const _pages = [
    Padding(padding: WmSpacing.screenInsets, child: Dashboard()),
    CardDetails(),
    ActivityView(),
    Padding(padding: WmSpacing.screenInsets, child: Gallery()),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(appProvider).mainNavPageIndex;
    final colors = context.wmColors;
    return Scaffold(
      // body: Padding(
      //   padding: EdgeInsets.symmetric(horizontal: WmSpacing.screen),
      //   child: IndexedStack(index: currentIndex, children: _pages),
      // ),
      body: _pages[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: colors.neutralBg)),
        ),
        child: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: (index) {
            ref.read(appProvider.notifier).setState(mainNavPageIndex: index);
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
