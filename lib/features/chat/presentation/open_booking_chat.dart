import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/features/chat/application/conversations_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Ouvre la conversation d'un booking. `BookingView` ne porte pas l'id de la
/// conversation : on la cherche dans `GET /conversations` (relu à chaque
/// ouverture, la conversation naît avec la confirmation du booking).
Future<void> openBookingChat(
  BuildContext context,
  WidgetRef ref,
  String bookingId,
) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final router = GoRouter.of(context);
  ref.invalidate(conversationOfBookingProvider(bookingId));
  try {
    final conversation = await ref.read(
      conversationOfBookingProvider(bookingId).future,
    );
    final id = conversation?.id;
    if (id == null) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.chatNotAvailable)));
      return;
    }
    await router.push(AppRoutes.chatOf(id));
  } on ApiFailure catch (failure) {
    messenger.showSnackBar(
      SnackBar(content: Text(failureMessage(l10n, failure))),
    );
  }
}
