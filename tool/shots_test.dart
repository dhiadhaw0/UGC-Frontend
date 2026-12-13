// Captures des écrans pour relecture visuelle (police, icônes et photos
// réelles). Lancer : flutter test tool/shots_test.dart
// Les PNG sont écrits dans SHOT_DIR (variable d'environnement) ou build/shots.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:yougc/app/router.dart';

import '../test/helpers/content_fixtures.dart';
import '../test/helpers/f2_fixtures.dart';
import '../test/helpers/f8_fixtures.dart';
import '../test/helpers/landing_fixtures.dart';
import '../test/helpers/market_fixtures.dart';
import '../test/helpers/pump_yougc.dart';
import '../test/helpers/subscription_fixtures.dart';
import '../test/helpers/ui_helpers.dart';
import '../test/helpers/wallet_fixtures.dart';

Future<void> _loadFonts() async {
  final jakarta = FontLoader('PlusJakartaSans')
    ..addFont(rootBundle.load('assets/fonts/PlusJakartaSans.ttf'));
  await jakarta.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(
      Future.value(
        ByteData.sublistView(
          File(
            'C:/src/flutter/bin/cache/artifacts/material_fonts/materialicons-regular.otf',
          ).readAsBytesSync(),
        ),
      ),
    );
  await icons.load();
}

Future<void> _precacheAll(WidgetTester tester) async {
  await tester.runAsync(() async {
    final element = tester.element(find.byType(Scaffold).first);
    for (final name in const [
      'fashion', 'portrait', 'video', 'podcast', 'event', 'conference',
      'product', 'crew', 'team',
    ]) {
      await precacheImage(AssetImage('assets/images/$name.jpg'), element);
    }
  });
  await tester.pumpAndSettle();
}

Future<void> _shot(WidgetTester tester, String name) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byType(RepaintBoundary).first,
  );
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final dir = Directory(
      Platform.environment['SHOT_DIR'] ?? 'build/shots',
    )..createSync(recursive: true);
    File('${dir.path}/$name.png').writeAsBytesSync(
      bytes!.buffer.asUint8List(),
    );
  });
}

Future<void> _phone(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390 * 2, 844 * 2);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
}

void main() {
  const admin = <String, String>{
    'admin_home': '/admin',
    'admin_creators': '/admin/creators',
    'admin_payments': '/admin/payments',
    'admin_disputes': '/admin/disputes',
    'admin_more': '/admin/more',
    'admin_settings': '/admin/settings',
    'admin_catalog': '/admin/catalog',
    'admin_reports': '/admin/reports',
  };
  for (final e in admin.entries) {
    testWidgets('shot ${e.key}', (tester) async {
      await _loadFonts();
      final (_, server) = adminBackend();
      await openAt(tester, server, e.value);
      await _phone(tester);
      await tester.pumpAndSettle();
      await _precacheAll(tester);
      await _shot(tester, e.key);
    });
  }
  final money = <String, (FakeServer, String)>{
    'creator_wallet': (creatorWallet().$1, '/creator/me/wallet'),
    'brand_subscription': (brandSubscription().$1, '/brand/subscription'),
    'brand_quote': (brandMarket().$1, '/brand/quotes/q1'),
  };
  for (final e in money.entries) {
    testWidgets('shot ${e.key}', (tester) async {
      await _loadFonts();
      await openAt(tester, e.value.$1, e.value.$2);
      await _phone(tester);
      await tester.pumpAndSettle();
      await _precacheAll(tester);
      await _shot(tester, e.key);
    });
  }
  const publicScreens = <String, String>{
    'public_welcome': '/welcome',
    'public_help': '/help',
    'public_legal': '/legal/TERMS',
    'public_role': '/metiers/PHOTOGRAPHER',
    'admin_content_new': '/admin/content/new',
  };
  for (final e in publicScreens.entries) {
    testWidgets('shot ${e.key}', (tester) async {
      await _loadFonts();
      if (e.key.startsWith('admin')) {
        await openAt(tester, adminContent().$1, e.value);
      } else {
        final h = await pumpYouGc(
          tester,
          server: visitorContent().$1,
          overrides: [landingFirstProvider.overrideWithValue(true)],
        );
        h.go(e.value);
        await h.settle();
      }
      await _phone(tester);
      await tester.pumpAndSettle();
      await _precacheAll(tester);
      await _shot(tester, e.key);
    });
  }
  const screens = <String, (String, bool)>{
    'brand_home': ('/brand', true),
    'brand_catalog': ('/brand/catalog', true),
    'brand_creators': ('/brand/creators', true),
    'brand_bookings': ('/brand/bookings', true),
    'brand_messages': ('/brand/messages', true),
    'brand_brief_new': ('/brand/brief/new', true),
    'brand_ugc': ('/brand/ugc', true),
    'brand_settings': ('/settings', true),
    'brand_profile': ('/brand/profile', true),
    'creator_public': ('/creators/c1', true),
    'creator_home': ('/creator', false),
    'creator_bookings': ('/creator/bookings', false),
    'creator_profile': ('/creator/me', false),
    'creator_jobs': ('/creator/jobs', false),
    'brand_job_new': ('/brand/jobs/new', true),
    'brand_quote_new': ('/brand/quotes/new', true),
    'brand_ugc_new': ('/brand/ugc/new', true),
    'creator_edit': ('/creator/me/edit', false),
    'creator_gig_new': ('/creator/gigs/new', false),
    'creator_billing': ('/creator/me/billing', false),
    'creator_availability': ('/creator/me/availability', false),
    'creator_portfolio': ('/creator/me/portfolio', false),
    'creator_ugc_profile': ('/creator/me/ugc', false),
    'creator_enrichment': ('/creator/me/enrichment', false),
    'login': ('/login', false),
    'register': ('/register', false),
  };
  for (final e in screens.entries) {
    testWidgets('shot ${e.key}', (tester) async {
      await _loadFonts();
      final brand = e.value.$2;
      if (e.key == 'login' || e.key == 'register') {
        await pumpYouGc(tester, server: brandServer());
        if (e.key == 'register') {
          await tester.tap(find.text('Créer un compte'));
          await tester.pumpAndSettle();
        }
      } else {
        await openAt(tester, brand ? brandServer() : creatorServer(), e.value.$1);
      }
      await _phone(tester);
      await tester.pumpAndSettle();
      await _precacheAll(tester);
      await _shot(tester, e.key);
    });
  }

  // Accueil public : une capture très haute montre toute la page (la liste ne
  // construit que ce qui est visible).
  for (final e in {
    'landing_web': const Size(1280, 3400),
    'landing_phone': const Size(390, 5200),
  }.entries) {
    testWidgets('shot ${e.key}', (tester) async {
      await _loadFonts();
      final (server, _, _) = landingVisitor(
        stats: statsJson(funds: [('EUR', 48250), ('TND', 1200.5)]),
        testimonials: [
          testimonialJson('t1', 'Sana Ben Ali'),
          testimonialJson(
            't2',
            'Karim Trabelsi',
            kind: 'CREATOR',
            label: 'Photographe',
            quote: 'Des paiements sans stress, des marques sérieuses.',
          ),
        ],
      );
      await pumpYouGc(
        tester,
        server: server,
        overrides: [landingFirstProvider.overrideWithValue(true)],
      );
      tester.view.physicalSize = e.value * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      await tester.pumpAndSettle();
      await _precacheAll(tester);
      await _shot(tester, e.key);
    });
  }
}
