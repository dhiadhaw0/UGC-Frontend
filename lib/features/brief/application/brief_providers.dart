import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/brief/data/brief_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un brief de la marque (lecture seule), relu à chaque ouverture.
// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final briefDetailProvider = FutureProvider.autoDispose
    .family<BriefView, String>(
      (ref, id) => ref.watch(briefRepositoryProvider).get(id),
    );
