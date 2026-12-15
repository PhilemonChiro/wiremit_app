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

enum DocumentType {
  passport('Passport'),
  nationalId('National ID'),
  licence('Licence');

  const DocumentType(this.label);
  final String label;
}

enum IdentityStep {
  document('Verify identity', 'Identity document'),
  liveness('Selfie check', 'Liveness'),
  review('Check your photos', 'Review'),
  submitted('Verify identity', 'Submitted');

  const IdentityStep(this.pageTitle, this.label);
  final String pageTitle, label;
}

class IdentityModel {
  const IdentityModel({
    this.step = IdentityStep.document,
    this.documentType = DocumentType.passport,
    this.livenessPassed = false,
    this.submitting = false,
  });

  final IdentityStep step;
  final DocumentType documentType;
  final bool livenessPassed, submitting;

  IdentityModel copyWith({
    IdentityStep? step,
    DocumentType? documentType,
    bool? livenessPassed,
    bool? submitting,
  }) => IdentityModel(
    step: step ?? this.step,
    documentType: documentType ?? this.documentType,
    livenessPassed: livenessPassed ?? this.livenessPassed,
    submitting: submitting ?? this.submitting,
  );
}
