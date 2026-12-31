import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hexagram/config.dart';
import 'package:hexagram/main.dart';

void main() {
  test('hexagram catalog covers 64 unique teas and assets', () {
    expect(popImages, hasLength(64));
    expect(popImages.map((e) => e.gramName).toSet(), hasLength(64));
    expect(popImages.map((e) => e.path2Image).toSet(), hasLength(64));
    expect(popImages.any((e) => e.gramName.contains('无')), isFalse);
  });

  testWidgets('home screen shows tea hexagram title and zoom controls', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const TeaHexagram());
    await tester.pump();

    expect(find.text('茶卦易經'), findsWidgets);
    expect(find.byTooltip('放大'), findsOneWidget);
    expect(find.byTooltip('縮小'), findsOneWidget);
    expect(find.byTooltip('重設檢視'), findsOneWidget);
  });
}
