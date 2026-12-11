import 'package:intl/intl.dart';

/// Une part de revenus (points de base, 10 000 = 100 %) en pourcentage lisible :
/// `50 %`, `33,33 %`. Valeur du serveur, affichée telle quelle.
String formatShare(int bps, {String locale = 'fr'}) =>
    NumberFormat.decimalPercentPattern(
      locale: locale,
      decimalDigits: bps % 100 == 0 ? 0 : 2,
    ).format(bps / 10000);

/// Lit une saisie de pourcentage (`33,33`, `33.33`, `50`) en points de base.
/// Calcul entier, sans `double` : `null` si la saisie est invalide (plus de
/// deux décimales, négative, ou au-dessus de 100).
int? parseShareBps(String? input) {
  final text = (input ?? '').trim().replaceAll(',', '.');
  final match = RegExp(r'^(\d{1,3})(?:\.(\d{1,2}))?$').firstMatch(text);
  if (match == null) return null;
  final whole = int.parse(match.group(1)!);
  final fraction = (match.group(2) ?? '').padRight(2, '0');
  final bps = whole * 100 + int.parse(fraction.isEmpty ? '0' : fraction);
  return bps > 10000 ? null : bps;
}

/// Valeur initiale d'un champ de pourcentage : `50` ou `33.33`.
String shareInput(int bps) {
  if (bps % 100 == 0) return '${bps ~/ 100}';
  final cents = (bps % 100).toString().padLeft(2, '0');
  final trimmed = cents.endsWith('0') ? cents.substring(0, 1) : cents;
  return '${bps ~/ 100}.$trimmed';
}
