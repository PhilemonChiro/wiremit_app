import 'package:flutter_test/flutter_test.dart';
import 'package:wiremit_app/core/helper.dart';
import 'package:wm_ui/wm_ui.dart';

void main() {
  test('cents become an amount with commas and two decimals', () {
    expect(formatCents(0), '0.00');
    expect(formatCents(5), '0.05');
    expect(formatCents(99999), '999.99');
    expect(formatCents(124050), '1,240.50');
    expect(formatCents(123456789), '1,234,567.89');
    expect(formatCents(-124050), '-1,240.50');
  });

  test('older activity shows the full date', () {
    expect(formatTime(DateTime(2025, 3, 9, 14, 30)), '9 Mar 2025,  14:30');
  });

  test('minutes always have two digits', () {
    expect(formatTime(DateTime(2025, 3, 9, 14, 5)), endsWith('14:05'));
  });

  test('activity from today says Today', () {
    final now = DateTime.now();
    final time = DateTime(now.year, now.month, now.day, 8, 12);
    expect(formatTime(time), 'Today,  8:12');
  });

  test('each activity status gets the right chip', () {
    expect(toWmStatus(.completed), WmStatus.success);
    expect(toWmStatus(.pending), WmStatus.warning);
    expect(toWmStatus(.failed), WmStatus.error);
  });
}
