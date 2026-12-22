import 'package:firesoss/main.dart';
import 'package:firesoss/storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('All four Thai navigation tabs open their own screens', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await AppStore.instance.load();
    await tester.pumpWidget(const FireSosApp());

    expect(find.text('SOS'), findsOneWidget);
    const tabs = {
      'ผู้ติดต่อ': 'ยังไม่มีผู้ติดต่อฉุกเฉิน',
      'ประวัติ': 'ยังไม่มีประวัติการแจ้งเหตุ',
      'สถานี': 'ค้นหาสถานีดับเพลิงรอบตัวคุณ',
      'หลัก': 'SOS',
    };
    for (final tab in tabs.entries) {
      await tester.tap(find.text(tab.key));
      await tester.pump();
      // The SOS pulse repeats indefinitely, so wait only for the tab transition.
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text(tab.value), findsOneWidget);
    }
  });
}
