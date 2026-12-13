import 'package:dio/dio.dart';

import 'f8_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Accueil de l'administrateur : la vue du serveur (`GET /admin/home`) pour un
/// rôle donné. Le serveur ne renseigne que les blocs du rôle ; le faux renvoie
/// ce qu'on lui donne, rien n'est calculé par le test.
class FakeAdminHomeBackend {
  new(this.server, {required this.view}) {
    server.on(
      'GET /api/v1/admin/home',
      (_) => failure ?? jsonResponse(200, view),
    );
  }

  final FakeServer server;
  Map<String, Object?> view;
  ResponseBody? failure;

  /// Trente jours se terminant le 13 décembre 2026.
  static List<DateTime> days() => [
    for (var i = 29; i >= 0; i--) DateTime.utc(2026, 12, 13 - i),
  ];

  static String _date(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static Map<String, Object?> growth({bool withVolume = true}) => {
    'signups': [
      for (final (i, d) in days().indexed)
        {
          'date': _date(d),
          'brands': i == 29 ? 2 : 0,
          'creators': i == 29 ? 3 : 1,
        },
    ],
    'paymentVolume': [
      if (withVolume)
        {
          'currency': 'EUR',
          'days': [
            for (final (i, d) in days().indexed)
              {
                'date': _date(d),
                'amount': i == 10 ? 1500 : (i == 29 ? 200 : 0),
                'count': i == 10 || i == 29 ? 1 : 0,
              },
          ],
        },
    ],
    'topBrands': [
      {
        'brandId': 'b1',
        'name': 'Atelier Acme',
        'payments': 4,
        'volume': [
          {'currency': 'EUR', 'amount': 2100},
        ],
      },
      {
        'brandId': 'b2',
        'name': 'Studio Nord',
        'payments': 1,
        'volume': <Object?>[],
      },
    ],
    'topCreators': [
      {
        'creatorId': 'c1',
        'name': 'Lina Photo',
        'releasedShares': 3,
        'ratingAvg': 4.8,
        'ratingCount': 6,
      },
    ],
  };

  static Map<String, Object?> superView() => {
    'role': 'SUPER',
    'alerts': {
      'withdrawalsPending': 2,
      'disputesOver48h': 1,
      'filesScanStuck': 0,
      'filesScanError': 3,
      'ledgerUnbalanced': 0,
    },
    'growth': growth(),
  };

  static Map<String, Object?> financeView({bool consistent = true}) => {
    'role': 'FINANCE',
    'finance': {
      'escrow': [
        {'currency': 'EUR', 'amount': 1960},
        {'currency': 'TND', 'amount': 450.5},
      ],
      'withdrawalsToPay': 2,
      'withdrawalsToPayTotals': [
        {'currency': 'EUR', 'amount': 80},
        {'currency': 'TND', 'amount': 120.25},
      ],
      'documentsThisMonth': {
        'commissionInvoices': 7,
        'payoutStatements': 7,
        'withholdingCertificates': 2,
      },
      'refundsLast30Days': 1,
      'refundsLast30DaysTotals': [
        {'currency': 'EUR', 'amount': 40},
      ],
      'reconciliation': {
        'consistent': consistent,
        'checks': [
          {'code': 'LEDGER_BALANCED', 'ok': true, 'count': 0},
          if (consistent)
            {'code': 'ESCROW_MATCHES_SPLITS', 'ok': true, 'count': 0}
          else
            {
              'code': 'ESCROW_MATCHES_SPLITS',
              'ok': false,
              'count': 1,
              'differences': [
                {'currency': 'EUR', 'amount': -30},
              ],
            },
          {'code': 'WITHDRAWALS_HELD', 'ok': true, 'count': 0},
        ],
      },
    },
    'growth': growth(),
  };

  static Map<String, Object?> moderationView({int pending = 4}) => {
    'role': 'MODERATION',
    'moderation': {
      'creatorsPending': pending,
      'reportsOpen': 2,
      'usersSuspendedLast7Days': 1,
      'disputesOpen': 3,
    },
    'growth': growth(),
  };

  static Map<String, Object?> supportView({bool measured = true}) => {
    'role': 'SUPPORT',
    'support': {
      'ticketsAwaitingReply': 5,
      'mediationsOpen': 1,
      if (measured) 'averageFirstResponseHours': 4.5,
      'firstResponseSamples': measured ? 12 : 0,
    },
    'growth': growth(),
  };
}

/// Un administrateur d'un rôle donné, avec le tableau de bord général.
(FakeServer, FakeAdminHomeBackend, FakeAdminBackend) adminHome(
  Map<String, Object?> view,
) {
  final (admin, server) = adminBackend();
  return (server, FakeAdminHomeBackend(server, view: view), admin);
}
