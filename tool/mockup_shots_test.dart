// Rend la maquette « après » : SHOT_DIR=<dossier> flutter test tool/mockup_shots_test.dart
// ignore_for_file: type=lint
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:yougc/design_system/theme/app_theme.dart';

import 'mockup/after_screens.dart';

Future<void> _loadFonts() async {
  final jakarta = FontLoader('PlusJakartaSans')..addFont(rootBundle.load('assets/fonts/PlusJakartaSans.ttf'));
  await jakarta.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(Future.value(ByteData.sublistView(File('C:/src/flutter/bin/cache/artifacts/material_fonts/materialicons-regular.otf').readAsBytesSync())));
  await icons.load();
}

Future<void> _precache(WidgetTester tester) async {
  await tester.runAsync(() async {
    final element = tester.element(find.byType(Scaffold).first);
    for (final n in const ['fashion', 'portrait', 'video', 'podcast', 'event', 'conference', 'product', 'crew', 'team']) {
      await precacheImage(AssetImage('assets/images/$n.jpg'), element);
    }
  });
  await tester.pumpAndSettle();
}

Future<void> _shot(WidgetTester tester, String name) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final dir = Directory(Platform.environment['SHOT_DIR'] ?? 'build/shots')..createSync(recursive: true);
    File('${dir.path}/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

void main() {
  final screens = <String, (Widget, Size, bool)>{
    'after_search': (const AfterSearch(), const Size(390, 1330), false),
    'after_search_dark': (const AfterSearch(), const Size(390, 1330), true),
    'after_home': (const AfterHome(), const Size(390, 1500), false),
    'after_home_dark': (const AfterHome(), const Size(390, 1500), true),
    'after_profile': (const AfterProfile(), const Size(390, 1150), false),
    'after_profile_dark': (const AfterProfile(), const Size(390, 1150), true),
  };
  for (final e in screens.entries) {
    testWidgets('mockup ${e.key}', (tester) async {
      await _loadFonts();
      tester.view.physicalSize = e.value.$2 * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(debugShowCheckedModeBanner: false, theme: AppTheme.light, darkTheme: AppTheme.dark, themeMode: e.value.$3 ? ThemeMode.dark : ThemeMode.light, home: RepaintBoundary(key: const ValueKey('shot'), child: e.value.$1)));
      await tester.pumpAndSettle();
      await _precache(tester);
      await _shot(tester, e.key);
    });
  }
}
