import 'dart:convert';
import 'dart:isolate';

import 'package:flutter/services.dart';

import 'dashboard_model.dart';

class DashboardRepository {
  DashboardRepository({AssetBundle? bundle , this.delay = const Duration(microseconds: 900)}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final Duration delay;

  static bool fail = false;
}