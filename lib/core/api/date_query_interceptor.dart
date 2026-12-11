import 'package:dio/dio.dart';

/// Envoie les dates de paramètres de requête au format `yyyy-MM-dd`.
///
/// Le client généré passe un `DateTime` tel quel, que Dio écrit
/// `2027-03-15 00:00:00.000` : le backend attend un `LocalDate` ISO
/// (`2027-03-15`). Seuls `availableFrom` et `availableTo` (format `date` dans
/// le contrat) sont concernés ; aucun paramètre de requête n'est un horodatage.
class DateQueryInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    for (final entry in options.queryParameters.entries.toList()) {
      final value = entry.value;
      if (value is DateTime) {
        options.queryParameters[entry.key] = formatIsoDate(value);
      }
    }
    handler.next(options);
  }
}

/// `2027-03-05` (date locale, sans fuseau).
String formatIsoDate(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
