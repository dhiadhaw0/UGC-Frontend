import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/features/chat/data/chat_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes conversations, la plus récente d'abord. `autoDispose` : oubliées à la
/// déconnexion ; relues à chaque ouverture de la liste.
final FutureProvider<List<ConversationView>> conversationsProvider =
    FutureProvider.autoDispose<List<ConversationView>>((ref) async {
      final list = await ref.watch(chatRepositoryProvider).conversations();
      DateTime when(ConversationView c) =>
          c.lastMessage?.createdAt ??
          c.createdAt ??
          DateTime.fromMillisecondsSinceEpoch(0);
      return [...list]..sort((a, b) => when(b).compareTo(when(a)));
    });

/// Nombre total de messages non lus (pastille de l'onglet « Messages »).
final Provider<int> unreadMessagesProvider = Provider.autoDispose<int>((ref) {
  final list = ref.watch(conversationsProvider).value ?? const [];
  return list.fold<int>(0, (sum, c) => sum + (c.unreadCount ?? 0));
});

/// Conversation d'un booking (`GET /conversations`, filtrée par `bookingId` :
/// `BookingView` ne porte pas l'id de la conversation). `null` tant que le
/// chat n'est pas ouvert, c'est-à-dire avant la confirmation du booking.
// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final conversationOfBookingProvider = FutureProvider.autoDispose
    .family<ConversationView?, String>((ref, bookingId) async {
      final list = await ref.watch(chatRepositoryProvider).conversations();
      for (final c in list) {
        if (c.bookingId == bookingId) return c;
      }
      return null;
    });
