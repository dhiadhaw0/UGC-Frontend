import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Accueil guidé : une checklist servie telle quelle (le serveur la calcule).
class FakeOnboardingBackend {
  new(this.server, {required this.steps}) {
    server.on('GET /api/v1/onboarding', (_) {
      calls++;
      if (failing) return problem(500, 'INTERNAL_ERROR');
      final done = steps.values.where((d) => d).length;
      return jsonResponse(200, {
        'steps': [
          for (final e in steps.entries) {'step': e.key, 'done': e.value},
        ],
        'doneCount': done,
        'totalCount': steps.length,
        'complete': done == steps.length,
      });
    });
  }

  final FakeServer server;

  /// Code d'étape → fait.
  final Map<String, bool> steps;
  bool failing = false;
  int calls = 0;
}

const _creatorSteps = {
  'PROFILE': true,
  'PORTFOLIO': false,
  'RATES': false,
  'PAYOUT': false,
  'VERIFIED': false,
};

const _brandSteps = {
  'PROFILE': false,
  'FIRST_PROJECT': false,
  'FIRST_PAYMENT': false,
};

(FakeServer, FakeOnboardingBackend) creatorOnboarding({
  String verification = 'VERIFIED',
  Map<String, bool>? steps,
}) {
  final server = creatorServer(verification: verification);
  return (
    server,
    FakeOnboardingBackend(server, steps: {...(steps ?? _creatorSteps)}),
  );
}

(FakeServer, FakeOnboardingBackend) brandOnboarding({
  Map<String, bool>? steps,
}) {
  final server = serverFor('BRAND');
  return (
    server,
    FakeOnboardingBackend(server, steps: {...(steps ?? _brandSteps)}),
  );
}
