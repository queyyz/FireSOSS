import 'package:firesoss/main.dart';
import 'package:firesoss/storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final store = AppStore.instance;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await store.load();
  });

  test('Contacts survive a reload and can be removed', () async {
    await store.addContact('Demo', '000');
    await store.load();
    expect(store.contacts.single.name, 'Demo');
    expect(store.contacts.single.phone, '000');
    await store.deleteContact(store.contacts.single.id);
    await store.load();
    expect(store.contacts, isEmpty);
  });

  test('History preserves missing coordinates and clears locally', () async {
    await store.addLog(lat: 1.5, lng: 2.5);
    await store.addLog();
    await store.load();
    expect(store.logs.first.lat, isNull);
    expect(store.logs.last.lng, 2.5);
    await store.clearLogs();
    await store.load();
    expect(store.logs, isEmpty);
  });

  testWidgets('Cancelling SOS leaves the incident history empty', (
    tester,
  ) async {
    await tester.pumpWidget(const FireSosApp());
    await tester.tap(find.text('SOS'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('ยืนยันแจ้งเหตุ SOS'), findsOneWidget);
    await tester.tap(find.widgetWithText(OutlinedButton, 'ยกเลิก'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('ยืนยันแจ้งเหตุ SOS'), findsNothing);
    expect(store.logs, isEmpty);
  });
}
