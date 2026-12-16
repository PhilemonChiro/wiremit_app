// import 'dart:js_interop';

import 'package:wiremit_app/features/dashboard/models/dashboard_model.dart';
import 'package:wm_ui/wm_ui.dart';

String formatCents(int cents) {
  final parts = (cents / 100).toStringAsFixed(2).split('.');
  final wholeWithCommas = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );
  return '$wholeWithCommas.${parts[1]}';
}

String formatTime(DateTime time) {
  final now = DateTime.now();
  final bool isToday =
      time.year == now.year && time.month == now.month && time.day == now.day;
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${isToday ? 'Today,  ' : '${time.day} ${months[time.month - 1]} ${time.year},  '}${time.hour}:${'${time.minute}'.padLeft(2, '0')}';
}

WmStatus toWmStatus(ActivityStatus status) {
  return switch (status) {
    .completed => .success,
    .failed => .error,
    .pending => .warning,
  };
}

String get walletName => WalletButton.current == WalletPlatform.apple
    ? 'Apple Wallet'
    : 'Google Wallet';

const documentExtensions = ['jpg', 'jpeg', 'png', 'pdf'];

/// Returns what is wrong with an uploaded document, or null if it is fine.
String? validateDocument(String name, int bytes) {
  if (!documentExtensions.contains(name.split('.').last.toLowerCase())) {
    return 'Choose a JPG, PNG or PDF file.';
  }
  if (bytes > 5 * 1024 * 1024) return 'Choose a file smaller than 5 MB.';
  return null;
}
