import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/features/identity/models/identity_model.dart';
import 'package:wiremit_app/main.dart';

class IdentityNotifier extends Notifier<IdentityModel> {
  @override
  IdentityModel build() => const IdentityModel();

  void goTo(IdentityStep step) => state = state.copyWith(step: step);

  void selectDocument(DocumentType type) =>
      state = state.copyWith(documentType: type);

  /// Retaking only the document must not repeat a passed liveness check.
  void documentCaptured() => goTo(state.livenessPassed ? .review : .liveness);

  void livenessPassed() =>
      state = state.copyWith(livenessPassed: true, step: .review);

  Future<void> submit() async {
    if (state.submitting) return;
    state = state.copyWith(submitting: true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!ref.mounted) return;
    ref.read(appProvider.notifier).setState(identityStatus: .inReview);
    state = state.copyWith(submitting: false, step: .submitted);
  }
}

// autoDispose: leaving the flow abandons it, so it starts fresh next time.
final identityProvider =
    NotifierProvider.autoDispose<IdentityNotifier, IdentityModel>(
      IdentityNotifier.new,
    );
