import 'package:flutter_riverpod/flutter_riverpod.dart';

class StepNavNotifier extends Notifier<int> {
  @override
  int build() => 1;
  void setIndex(int index) => state = index;
}

final stepNavProvider = NotifierProvider<StepNavNotifier, int>(
  StepNavNotifier.new,
);
