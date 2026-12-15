import 'package:flutter/cupertino.dart';

class WmStep {
  const WmStep({
    required this.page,
    required this.stepTitle,
    required this.pageTitle,
  });

  final Widget page;
  final String stepTitle;
  final String pageTitle;
}

enum DocumentType { passport, nationalId, licence }
