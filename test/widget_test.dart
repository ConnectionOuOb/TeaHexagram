import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hexagram/config.dart';
import 'package:hexagram/hexagrams.dart';
import 'package:hexagram/main.dart';

const String _simplifiedOnly =
    '国与为这来对会说时个们从开关长门问间东车马鸟鱼龙凤云电气头发体点么经应样种还进过'
    '运动员产业务华语认识请让给边远连选页顶顺须顾预风飞饭饮馆妈吗买卖读写听说见观觉视览'
    '仅伟传伤伦侦侧侨区医协单卖卢卫厂厅历厉压厌厕厢厦厨参双变叠叶号叹听启吴呜响哑哗唤'
    '团园图圆圣场坏块坚坛坟坠垄垫执扩扫扬扰抚抛抢护报担拦拧拨择挂挚挟挠挡挣挤挥损捡换捣'
    '据掷掺揽搀搁搂搅携摄摆摊撑撕撞撤拨击刘则刚创删剂剑劝办务劳势勋无广恒';

bool _containsSimplified(String text) {
  for (final int rune in text.runes) {
    if (_simplifiedOnly.contains(String.fromCharCode(rune))) {
      return true;
    }
  }
  return false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('all 64 hexagrams match the canonical 8x8 trigram matrix', () {
    expect(popImages, hasLength(64));
    expect(kHexagramMatrix, hasLength(8));
    for (int row = 0; row < 8; row++) {
      expect(kHexagramMatrix[row], hasLength(8));
      for (int col = 0; col < 8; col++) {
        final int index = row * 8 + col;
        final String expected = hexagramNameAt(row, col);
        expect(
          popImages[index].gramName,
          expected,
          reason: 'cell ${row + 1}-${col + 1} should be $expected',
        );
      }
    }
    expect(popImages.map((e) => e.gramName).toSet(), hasLength(64));
    expect(popImages.map((e) => e.teaName).toSet(), hasLength(64));
    expect(popImages.map((e) => e.path2Image).toSet(), hasLength(64));
  });

  test('every catalog asset exists and no reference image is orphaned', () {
    final Directory referenceDir = Directory('assets/reference');
    expect(referenceDir.existsSync(), isTrue);
    final Set<String> disk = referenceDir
        .listSync()
        .whereType<File>()
        .map((File file) => file.uri.pathSegments.last)
        .toSet();
    final Set<String> used = <String>{};

    for (final image in popImages) {
      expect(File(image.path2Image).existsSync(), isTrue, reason: image.path2Image);
      expect(File('assets/background/MainView.png').existsSync(), isTrue);
      final String fileName = image.path2Image.split('/').last;
      used.add(fileName);
      expect(fileName.contains(image.teaName), isTrue, reason: fileName);
      expect(fileName.contains(image.gramName.replaceAll('卦', '')), isTrue, reason: fileName);
    }

    expect(used, disk);
    expect(disk.contains('銀駿眉_未濟卦.png'), isFalse);
  });

  test('catalog text is Traditional Chinese with consistent punctuation', () {
    for (final image in popImages) {
      final List<String> fields = <String>[
        image.teaType,
        image.teaMethod,
        image.teaName,
        image.gramName,
        image.description,
        image.reason,
        image.imageName,
        image.imageText,
        image.path2Image,
      ];
      for (final String field in fields) {
        expect(_containsSimplified(field), isFalse, reason: field);
        expect(field.contains('，，'), isFalse, reason: field);
        expect(field.contains('。。'), isFalse, reason: field);
      }
      expect(image.description.endsWith('。'), isTrue, reason: image.gramName);
      expect(image.reason.endsWith('。'), isTrue, reason: image.gramName);
      expect(image.reason.contains(image.gramName.replaceAll('卦', '')), isTrue);
      expect(image.gramName.endsWith('卦'), isTrue);
    }
    expect(popImages.any((e) => e.gramName.contains('无') || e.gramName.contains('遁')), isFalse);
    expect(popImages.any((e) => e.teaName.contains('孟海') || e.teaName.contains('關北')), isFalse);
  });

  test('repository docs and sources contain no Simplified Chinese', () {
    final List<String> paths = <String>[
      'README.md',
      'README.zh-TW.md',
      'lib/config.dart',
      'lib/main.dart',
      'lib/dialog.dart',
      'lib/tts.dart',
      'lib/object.dart',
      'lib/hexagrams.dart',
      'web/index.html',
      'web/manifest.json',
      'pubspec.yaml',
    ];
    for (final String path in paths) {
      final String text = File(path).readAsStringSync();
      expect(_containsSimplified(text), isFalse, reason: path);
    }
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

  testWidgets('zoom controls stay within bounds and reset restores the view', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const TeaHexagram());
    await tester.pump();

    for (int i = 0; i < 20; i++) {
      await tester.tap(find.byTooltip('放大'));
      await tester.pump();
    }
    final Finder zoomIn = find.ancestor(
      of: find.byTooltip('放大'),
      matching: find.byType(FloatingActionButton),
    );
    expect(tester.widget<FloatingActionButton>(zoomIn).onPressed, isNull);

    await tester.tap(find.byTooltip('重設檢視'));
    await tester.pump();
    expect(tester.widget<FloatingActionButton>(zoomIn).onPressed, isNotNull);
  });

  testWidgets('opening a hexagram cell shows the tea dialog and can hide text', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const TeaHexagram());
    await tester.pump();

    await tester.tap(find.bySemanticsLabel(popImages.first.imageName));
    await tester.pumpAndSettle();

    expect(find.text(popImages.first.imageName), findsWidgets);
    expect(find.text(popImages.first.description), findsOneWidget);
    expect(find.text('語音解說'), findsOneWidget);
    expect(find.text('關閉'), findsOneWidget);

    await tester.tap(find.text('隱藏文字'));
    await tester.pump();
    expect(find.text(popImages.first.description), findsNothing);

    await tester.tap(find.text('顯示文字'));
    await tester.pump();
    expect(find.text(popImages.first.description), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('關閉'), findsNothing);
  });

  testWidgets('narrow layout still opens a readable tea dialog', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const TeaHexagram());
    await tester.pump();

    await tester.tap(find.bySemanticsLabel(popImages[7].imageName));
    await tester.pumpAndSettle();
    expect(find.text(popImages[7].description), findsOneWidget);
    expect(find.text('關閉'), findsOneWidget);
  });
}
