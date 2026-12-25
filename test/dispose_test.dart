import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:numberpicker_ce/numberpicker.dart';

void main() {
  testWidgets('removing the picker while it scrolls does not throw',
      (tester) async {
    var value = 5;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: StatefulBuilder(
            builder: (context, setState) => NumberPicker(
              value: value,
              minValue: 0,
              maxValue: 100,
              onChanged: (v) => setState(() => value = v),
            ),
          ),
        ),
      ),
    ));
    await tester.fling(find.byType(NumberPicker), const Offset(0, -300), 2000);
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('horizontal picker inside a vertical list overscrolls safely',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ListView(
          children: [
            NumberPicker(
              value: 1,
              minValue: 1,
              maxValue: 5,
              axis: Axis.horizontal,
              itemWidth: 30,
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    ));
    await tester.drag(find.byType(NumberPicker), const Offset(200, 0));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
