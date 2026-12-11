import 'package:intl/intl.dart';

/// Nombre de décimales d'une devise (norme ISO 4217) : 3 pour le dinar
/// tunisien (millimes), 2 pour la plupart des autres. Le serveur reste
/// l'autorité : l'app ne fait que l'affichage et la saisie.
int currencyDecimals(String? currency) =>
    switch (currency?.toUpperCase()) {
      'TND' || 'BHD' || 'JOD' || 'KWD' || 'OMR' => 3,
      'JPY' || 'KRW' || 'XOF' || 'XAF' => 0,
      _ => 2,
    };

/// Texte d'un montant à modifier dans un champ : toutes les décimales utiles
/// (jamais d'arrondi à deux décimales qui fausserait 12,345 TND), au moins
/// deux. `12.340` s'écrit `12.34`, `12.345` reste `12.345`.
String moneyInputText(num? amount) {
  if (amount == null) return '';
  var text = amount.toStringAsFixed(3);
  if (text.endsWith('0')) text = text.substring(0, text.length - 1);
  return text;
}

/// Montant avec sa devise et le nombre de décimales de cette devise, dans la
/// langue [locale] (`1 234,50 €` en français, `€1,234.50` en anglais,
/// `12,345 TND` pour un dinar).
///
/// La devise vient toujours du backend (`currency`) ; `EUR` par défaut quand
/// elle est absente. L'app n'additionne ni ne convertit jamais ces montants :
/// elle affiche ce que le serveur renvoie.
String formatMoney(num amount, {String? currency, String locale = 'fr'}) {
  final code = (currency == null || currency.length != 3)
      ? 'EUR'
      : currency.toUpperCase();
  // `simpleCurrency` : symbole de la devise (« € », « $ »), pas son code.
  return NumberFormat.simpleCurrency(
    locale: locale,
    name: code,
    decimalDigits: currencyDecimals(code),
  ).format(amount);
}

/// Fourchette « min – max » (l'une des bornes peut manquer).
String? formatMoneyRange(
  num? min,
  num? max, {
  String? currency,
  String locale = 'fr',
}) {
  if (min == null && max == null) return null;
  String f(num v) => formatMoney(v, currency: currency, locale: locale);
  if (min != null && max != null) return '${f(min)} – ${f(max)}';
  return f((min ?? max)!);
}
