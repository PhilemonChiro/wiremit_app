enum IdentityStatus {
  notStarted,
  inReview,
  verified;

  static IdentityStatus fromJson(String? value) {
    return switch (value) {
      'not_started' => IdentityStatus.notStarted,
      'in_review' => IdentityStatus.inReview,
      'verified' => IdentityStatus.verified,
      _ => IdentityStatus.notStarted, // safe fallback
    };
  }
}
