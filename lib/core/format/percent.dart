import 'package:intl/intl.dart';

/// Un taux en pourcentage tel que le serveur le donne (`5`, `12.5`), sans le
/// signe « % » : jusqu'à deux décimales, aucune si elles sont nulles. Affichage
/// seulement : l'app n'en calcule jamais de commission.
String formatPercent(num value, {String locale = 'fr'}) {
  final format = NumberFormat.decimalPattern(locale)
    ..minimumFractionDigits = 0
    ..maximumFractionDigits = 2;
  return format.format(value);
}
