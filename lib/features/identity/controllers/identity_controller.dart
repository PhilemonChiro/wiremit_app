import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/helper.dart';
import 'package:wiremit_app/features/identity/models/identity_model.dart';
import 'package:wiremit_app/features/identity/models/photo_store.dart';
import 'package:wiremit_app/main.dart';

final photoStoreProvider = Provider((_) => PhotoStore());

/// A decrypted photo for the review screen, forgotten when it closes.
final photoProvider = FutureProvider.autoDispose.family<Uint8List?, String>(
  (ref, name) => ref.watch(photoStoreProvider).read(name),
);

class IdentityNotifier extends Notifier<IdentityModel> {
  static const document = 'document', selfie = 'selfie';

  late PhotoStore _photos;

  @override
  IdentityModel build() {
    _photos = ref.read(photoStoreProvider);
    // Also clears photos left behind if the app was closed mid-flow.
    _photos.deleteAll();
    ref.onDispose(_photos.deleteAll);
    return const IdentityModel();
  }

  void goTo(IdentityStep step) => state = state.copyWith(step: step);

  void selectDocument(DocumentType type) =>
      state = state.copyWith(documentType: type);

  /// Retaking only the document must not repeat a passed liveness check.
  /// [photo] is null on a simulator with no camera.
  Future<void> documentCaptured(Uint8List? photo) async {
    if (photo != null) await _photos.save(document, photo);
    if (ref.mounted) goTo(state.livenessPassed ? .review : .liveness);
  }

  /// Returns a message to show, or null if it worked or was cancelled.
  Future<String?> uploadDocument() async {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: documentExtensions,
    );
    if (file == null) return null;
    try {
      final error = validateDocument(file.name, await file.length() ?? 0);
      if (error != null) return error;
      await documentCaptured(await file.readAsBytes());
      return null;
    } finally {
      await FilePicker.clearTemporaryFiles(); // the picker's unencrypted copy
    }
  }

  Future<void> livenessPassed(Uint8List? photo) async {
    if (photo != null) await _photos.save(selfie, photo);
    if (!ref.mounted) return;
    state = state.copyWith(livenessPassed: true, step: .review);
  }

  Future<void> submit() async {
    if (state.submitting) return;
    state = state.copyWith(submitting: true);
    await Future<void>.delayed(const Duration(seconds: 2));
    await _photos.deleteAll();
    if (!ref.mounted) return;
    ref.read(appProvider.notifier).setState(identityStatus: .inReview);
    state = state.copyWith(submitting: false, step: .submitted);
  }
}

// autoDispose: leaving the flow abandons it and deletes the photos.
final identityProvider =
    NotifierProvider.autoDispose<IdentityNotifier, IdentityModel>(
      IdentityNotifier.new,
    );
