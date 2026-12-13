String formatCents(int cents) {
  final parts = (cents / 100).toStringAsFixed(2).split('.');
  final wholeWithCommas = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );
  return '$wholeWithCommas.${parts[1]}';
}