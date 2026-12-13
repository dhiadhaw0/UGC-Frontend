/// Compte à rebours de la prochaine échéance (affichage seulement : le serveur
/// choisit l'échéance, l'app ne fait que dire « dans combien de temps »).
sealed class DeadlineCountdown {
  const new();
}

/// L'échéance est maintenant (ou son heure est passée de peu).
class CountdownNow extends DeadlineCountdown {
  const new();
}

/// Moins de 24 h : on compte en heures (arrondi au-dessus).
class CountdownHours extends DeadlineCountdown {
  const new(this.hours);

  final int hours;
}

class CountdownToday extends DeadlineCountdown {
  const new();
}

class CountdownTomorrow extends DeadlineCountdown {
  const new();
}

class CountdownDays extends DeadlineCountdown {
  const new(this.days);

  final int days;
}

/// Une heure précise ([startsAt]) se compte en heures sous 24 h ; une date
/// seule ([date]) se compte en jours de calendrier locaux.
DeadlineCountdown deadlineCountdown({
  required DateTime now,
  DateTime? startsAt,
  DateTime? date,
}) {
  if (startsAt != null) {
    final diff = startsAt.difference(now);
    if (diff <= Duration.zero) return const CountdownNow();
    if (diff < const Duration(hours: 24)) {
      return CountdownHours((diff.inMinutes / 60).ceil());
    }
  }
  final day = startsAt?.toLocal() ?? date;
  if (day == null) return const CountdownNow();
  final target = DateTime(day.year, day.month, day.day);
  final today = DateTime(now.year, now.month, now.day);
  final days = target.difference(today).inDays;
  if (days <= 0) return const CountdownToday();
  if (days == 1) return const CountdownTomorrow();
  return CountdownDays(days);
}
