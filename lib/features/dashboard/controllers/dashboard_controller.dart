import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/dashboard_model.dart';
import '../models/dashboard_repository.dart';

final dashboardRepositoryProvider = Provider((_) => DashboardRepository());

final dashboardProvider = FutureProvider<Dashboard>(
  (ref) => ref.watch(dashboardRepositoryProvider).load(),
);