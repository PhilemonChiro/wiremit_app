import 'dart:convert';
import 'dart:isolate';

import 'package:flutter/services.dart';

import 'dashboard_model.dart';

class DashboardRepository {
  DashboardRepository({AssetBundle? bundle , this.delay = const Duration(seconds: 2)}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final Duration delay;

  static bool fail = false;

  Future<Dashboard> load() async{
      await Future<void>.delayed(delay);
    if (fail) throw Exception("Couldn't load your dashboard");
    final raw = await _bundle.loadString('lib/data/data.json');
    // Parse 1,000 items off the UI thread so the skeleton never stutters.
    return Isolate.run(() => DashboardDto(jsonDecode(raw)).toModel());
  }
}