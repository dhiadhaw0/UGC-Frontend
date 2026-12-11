import 'package:yougc_api/yougc_api.dart';

/// Fusionne [incoming] dans [existing] : un message déjà connu est
/// **remplacé** (événement `UPDATED` : analyse terminée, modération), un
/// nouveau est ajouté. Résultat du plus récent au plus ancien, sans doublon
/// d'`id` (l'expéditeur reçoit son propre message en REST *et* en WebSocket).
List<MessageView> mergeMessages(
  List<MessageView> existing,
  Iterable<MessageView> incoming,
) {
  final byId = <String, MessageView>{};
  for (final m in existing) {
    final id = m.id;
    if (id != null) byId[id] = m;
  }
  for (final m in incoming) {
    final id = m.id;
    if (id != null) byId[id] = m;
  }
  final merged = byId.values.toList();
  final epoch = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
  // Tri stable : à date égale, l'ordre d'arrivée est conservé.
  final indexed = [for (var i = 0; i < merged.length; i++) (i, merged[i])]
    ..sort((a, b) {
      final byDate = (b.$2.createdAt ?? epoch).compareTo(
        a.$2.createdAt ?? epoch,
      );
      return byDate != 0 ? byDate : a.$1.compareTo(b.$1);
    });
  return [for (final e in indexed) e.$2];
}
