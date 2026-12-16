import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/dashboard_model.dart';
import '../models/dashboard_repository.dart';

final dataRepositoryProvider = Provider((_) => DataRepository());

final dataProvider = FutureProvider<Dashboard>(
  (ref) => ref.watch(dataRepositoryProvider).load(),
  // Riverpod retries by itself; here the customer decides with Try again.
  retry: (_, _) => null,
);
