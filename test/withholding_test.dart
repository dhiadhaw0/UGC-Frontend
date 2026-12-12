import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/f8_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/invoices_fixtures.dart';
import 'helpers/ui_helpers.dart';

/// Retenue à la source : l'app affiche ce que le serveur a retenu, ne calcule
/// rien, et l'admin peut exonérer un créateur.
void main() {
  group('documents du créateur', () {
    testWidgets('le certificat de retenue montre taux, retenue et net versé', (
      tester,
    ) async {
      final (_, server) = creatorInvoices();
      await openAt(tester, server, '/creator/me/invoices');

      expect(text('CR-2026-000001'), findsOneWidget);
      expect(text('Certificat de retenue à la source'), findsWidgets);
      expect(text('Retenue à la source (10 %)'), findsOneWidget);
      expect(text('42,50'), findsWidgets);
      expect(text('382,50'), findsWidgets);
      expect(text('la plateforme la reverse'), findsOneWidget);
    });

    testWidgets('le filtre « Certificats » demande ce type au serveur', (
      tester,
    ) async {
      final (backend, server) = creatorInvoices();
      await openAt(tester, server, '/creator/me/invoices');

      await tapLabel(tester, 'Certificats');

      expect(
        backend.listCalls.last.queryParameters['kind'],
        'WITHHOLDING_CERTIFICATE',
      );
      expect(text('CR-2026-000001'), findsOneWidget);
      expect(text('FA-2026-000001'), findsNothing);
    });

    testWidgets('un relevé sans retenue n’affiche pas de ligne de retenue', (
      tester,
    ) async {
      final (backend, server) = creatorInvoices();
      backend.invoices.removeWhere((i) => i['id'] == 'i4');
      await openAt(tester, server, '/creator/me/invoices');

      expect(text('Retenue à la source'), findsNothing);
    });

    testWidgets('un relevé avec retenue la détaille', (tester) async {
      final (backend, server) = creatorInvoices();
      backend.invoices
        ..clear()
        ..add({
          ...FakeInvoicesBackend.invoice(
            'i2',
            'PAYOUT_STATEMENT',
            'RV-2026-000001',
            withheld: true,
          ),
        });
      await openAt(tester, server, '/creator/me/invoices');

      expect(text('Retenue à la source (10 %)'), findsOneWidget);
      expect(text('Net versé'), findsOneWidget);
      expect(text('382,50'), findsWidgets);
    });
  });

  group('gains', () {
    testWidgets('les totaux et la part montrent la retenue', (tester) async {
      final (_, server) = creatorInvoices();
      server.on(
        'GET /api/v1/creators/me/earnings',
        (_) => jsonResponse(200, {
          'totals': [
            {
              'currency': 'EUR',
              'inEscrow': 0,
              'released': 382.5,
              'platformFees': 75,
              'refunded': 0,
              'withheld': 42.5,
            },
          ],
          'items': {
            'content': [
              {
                'splitId': 's1',
                'source': 'BOOKING',
                'bookingId': 'b1',
                'status': 'RELEASED',
                'amount': 500,
                'platformFee': 75,
                'withholdingAmount': 42.5,
                'netAmount': 382.5,
                'currency': 'EUR',
                'releasedAt': '2026-12-01T10:00:00Z',
                'createdAt': '2026-11-20T10:00:00Z',
              },
            ],
            'page': 0,
            'size': 20,
            'totalElements': 1,
            'totalPages': 1,
          },
        }),
      );
      await openAt(
        tester,
        server,
        '/creator/me/earnings',
        overrides: [
          preferencesStoreProvider.overrideWithValue(MemoryPreferencesStore()),
        ],
      );

      expect(text('382,50'), findsWidgets);
      expect(find.text('Retenue à la source'), findsOneWidget); // total
      expect(text('Retenue à la source : 42,50'), findsOneWidget); // part
    });
  });

  group('exonération (admin)', () {
    testWidgets('exonérer un créateur vérifié, avec confirmation', (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      await openAt(tester, server, '/admin/creators');
      await tapLabel(tester, 'Profil validé');

      expect(text('Hugo Roux'), findsOneWidget);
      await tapLabel(tester, 'Exonérer de la retenue');
      expect(text('Exonérer de la retenue à la source ?'), findsOneWidget);
      await tapLabel(tester, 'Exonérer de la retenue');

      expect(admin.exemptions.single, {'exempt': true});
      expect(text('Exonéré de la retenue'), findsOneWidget);
      expect(text('Rétablir la retenue'), findsOneWidget);
    });

    testWidgets('annuler la confirmation n’envoie rien', (tester) async {
      final (admin, server) = adminBackend();
      await openAt(tester, server, '/admin/creators');
      await tapLabel(tester, 'Profil validé');

      await tapLabel(tester, 'Exonérer de la retenue');
      await tapLabel(tester, 'Annuler');

      expect(admin.exemptions, isEmpty);
    });

    testWidgets('un refus du serveur est affiché, rien n’est supposé', (
      tester,
    ) async {
      final (admin, server) = adminBackend();
      server.on(
        'PUT /api/v1/admin/creators/c2/withholding-exemption',
        (_) => problem(404, 'RESOURCE_NOT_FOUND'),
      );
      await openAt(tester, server, '/admin/creators');
      await tapLabel(tester, 'Profil validé');

      await tapLabel(tester, 'Exonérer de la retenue');
      await tapLabel(tester, 'Exonérer de la retenue');

      expect(admin.exemptions, isEmpty);
      expect(text('Exonéré de la retenue'), findsNothing);
    });
  });
}
