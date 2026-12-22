import 'package:firesoss/main.dart';
import 'package:firesoss/storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final store = AppStore.instance;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await store.load();
  });

  Future<void> openHistory(WidgetTester tester) async {
    await tester.pumpWidget(const FireSosApp());
    await tester.tap(find.text('ประวัติ'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('Map shortcuts require a complete coordinate pair', (
    tester,
  ) async {
    await store.addLog(lat: 0, lng: 0);
    await store.addLog();
    await openHistory(tester);

    expect(find.byTooltip('เปิดใน Google Maps'), findsOneWidget);
    expect(find.text('ไม่ทราบพิกัด'), findsOneWidget);
  });

  testWidgets('Cancelling the clear dialog preserves history', (tester) async {
    await store.addLog();
    await openHistory(tester);
    await tester.tap(find.text('ล้าง'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('ล้างประวัติทั้งหมด?'), findsOneWidget);
    await tester.tap(find.text('ยกเลิก'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('ล้างประวัติทั้งหมด?'), findsNothing);
    expect(find.text('ไม่ทราบพิกัด'), findsOneWidget);
    expect(store.logs, hasLength(1));
  });
}
