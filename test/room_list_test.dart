import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/room_list_page.dart';
import 'package:hotel_reservation_app/room_type.dart';

Future<void> pumpRooms(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 1800);
  tester.view.devicePixelRatio = 1;

  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    const MaterialApp(
      home: RoomListPage(
        preferred: RoomPreference.family,
        guests: 4,
        checkIn: '01/12/2026',
      ),
    ),
  );

  await tester.pumpAndSettle();
}

List<ExpansionPanel> panels(WidgetTester tester) {
  return tester
      .widget<ExpansionPanelList>(find.byType(ExpansionPanelList))
      .children;
}

void main() {
  testWidgets('Preferred family room starts expanded', (tester) async {
    await pumpRooms(tester);

    expect(panels(tester).map((p) => p.isExpanded), [false, false, true]);
  });

  testWidgets('Tapping a closed room opens the panel', (tester) async {
    await pumpRooms(tester);

    await tester.tap(find.text('Single Room'));
    await tester.pumpAndSettle();

    expect(panels(tester).map((p) => p.isExpanded), [true, false, true]);
  });
}
