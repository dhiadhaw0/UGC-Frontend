/// Jours calendaires entre [now] et [date] (un jour de livraison n'a pas
/// d'heure) : `0` = aujourd'hui, `1` = demain, négatif = en retard.
///
/// Les deux dates sont ramenées à leur jour local puis comparées en UTC, pour
/// qu'un changement d'heure (23 h ou 25 h dans la journée) ne fausse pas le
/// compte.
int calendarDaysUntil({required DateTime now, required DateTime date}) {
  final today = DateTime.utc(now.year, now.month, now.day);
  final target = DateTime.utc(date.year, date.month, date.day);
  return target.difference(today).inDays;
}
