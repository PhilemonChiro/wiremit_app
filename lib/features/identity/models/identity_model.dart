import 'package:flutter/cupertino.dart';

class WmStep {
  const WmStep({required this.page, required this.label});

  final Widget page;
  final String label;
}
enum DocumentType { passport, nationalId, licence }