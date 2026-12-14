import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/dashboard_model.dart';
import '../models/dashboard_repository.dart';

final dataRepositoryProvider = Provider((_) => DataRepository());

final dataProvider = FutureProvider<Dashboard>(
  (ref) => ref.watch(dataRepositoryProvider).load(),
);

class DashboardNotifier extends Notifier<int> {
  @override
  int build() => 0;
  void setIndex(int index) => state = index;
}

final navIndexProvider = NotifierProvider<DashboardNotifier, int>(
  DashboardNotifier.new,
);