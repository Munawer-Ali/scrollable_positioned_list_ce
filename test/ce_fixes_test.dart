import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scrollable_positioned_list_ce/scrollable_positioned_list.dart';

void main() {
  testWidgets('ignores unrelated PageStorage state (#514)', (tester) async {
    final bucket = PageStorageBucket();
    const key = PageStorageKey('list');
    await tester.pumpWidget(MaterialApp(
      home: PageStorage(
        bucket: bucket,
        child: Builder(builder: (context) {
          bucket.writeState(context, 'not an ItemPosition', identifier: key);
          return const SizedBox();
        }),
      ),
    ));
    await tester.pumpWidget(MaterialApp(
      home: PageStorage(
        bucket: bucket,
        child: ScrollablePositionedList.builder(
          key: key,
          itemCount: 50,
          itemBuilder: (_, i) => SizedBox(height: 50, child: Text('Item $i')),
        ),
      ),
    ));
    expect(tester.takeException(), isNull);
    expect(find.text('Item 0'), findsOneWidget);
  });

  testWidgets('ScrollOffsetController.jumpTo jumps to an absolute offset',
      (tester) async {
    final controller = ScrollOffsetController();
    await tester.pumpWidget(MaterialApp(
      home: ScrollablePositionedList.builder(
        itemCount: 100,
        scrollOffsetController: controller,
        itemBuilder: (_, i) => SizedBox(height: 50, child: Text('Item $i')),
      ),
    ));
    expect(controller.isAttached, isTrue);
    controller.jumpTo(500);
    await tester.pump();
    expect(controller.currentPosition, 500);
    expect(find.text('Item 10'), findsOneWidget);
    controller.jumpTo(100);
    await tester.pump();
    expect(controller.currentPosition, 100);
  });
}
