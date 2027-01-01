import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:numberpicker_ce/numberpicker.dart';

Future<int> dragWith(
    WidgetTester tester, PointerDeviceKind kind, Axis axis) async {
  var value = 5;
  await tester.pumpWidget(MaterialApp(
    home: Scaffold(
      body: Center(
        child: StatefulBuilder(
          builder: (context, setState) => NumberPicker(
            value: value,
            minValue: 0,
            maxValue: 20,
            axis: axis,
            onChanged: (v) => setState(() => value = v),
          ),
        ),
      ),
    ),
  ));
  final offset =
      axis == Axis.vertical ? const Offset(0, -100) : const Offset(-200, 0);
  final gesture = await tester.startGesture(
      tester.getCenter(find.byType(NumberPicker)),
      kind: kind,
      buttons: kPrimaryButton);
  for (var i = 0; i < 10; i++) {
    await gesture.moveBy(offset / 10);
    await tester.pump(const Duration(milliseconds: 50));
  }
  await gesture.up();
  await tester.pumpAndSettle();
  return value;
}

void main() {
  testWidgets('mouse drag scrolls a vertical picker on web and desktop (#118)',
      (tester) async {
    expect(await dragWith(tester, PointerDeviceKind.mouse, Axis.vertical), 7);
  });

  testWidgets('mouse drag scrolls a horizontal picker (#118)', (tester) async {
    expect(await dragWith(tester, PointerDeviceKind.mouse, Axis.horizontal), 7);
  });

  testWidgets('trackpad-less touch drag still works', (tester) async {
    expect(await dragWith(tester, PointerDeviceKind.touch, Axis.vertical), 7);
  });
}
