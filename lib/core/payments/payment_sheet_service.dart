import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:yougc/core/config/app_config.dart';

/// Ce que l'utilisateur a fait de la feuille de paiement.
///
/// **`completed` ne veut pas dire « payé »** : seule la lecture du paiement
/// côté serveur (`ESCROWED`) prouve le succès (le webhook Stripe est la
/// source de vérité).
enum PaymentSheetOutcome { completed, canceled, failed }

/// Feuille de paiement Stripe. Une interface : remplacée dans les tests, et
/// non disponible sur le web (Stripe n'y propose pas de PaymentSheet).
abstract interface class PaymentSheetService {
  /// `false` sur le web ou sans clé publique Stripe configurée.
  bool get isSupported;

  /// Affiche la feuille pour le `client_secret` d'un PaymentIntent.
  Future<PaymentSheetOutcome> present({required String clientSecret});
}

class StripePaymentSheetService implements PaymentSheetService {
  new({required this.publishableKey, required this.merchantName});

  final String publishableKey;
  final String merchantName;
  bool _configured = false;

  @override
  bool get isSupported => !kIsWeb && publishableKey.isNotEmpty;

  @override
  Future<PaymentSheetOutcome> present({required String clientSecret}) async {
    if (!isSupported) return PaymentSheetOutcome.failed;
    try {
      if (!_configured) {
        // Seule la clé *publique* est dans l'app (`--dart-define`).
        Stripe.publishableKey = publishableKey;
        await Stripe.instance.applySettings();
        _configured = true;
      }
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: merchantName,
        ),
      );
      await Stripe.instance.presentPaymentSheet();
      return PaymentSheetOutcome.completed;
    } on StripeException catch (e) {
      return e.error.code == FailureCode.Canceled
          ? PaymentSheetOutcome.canceled
          : PaymentSheetOutcome.failed;
    }
  }
}

final paymentSheetServiceProvider = Provider<PaymentSheetService>(
  (ref) => StripePaymentSheetService(
    publishableKey: ref.watch(appConfigProvider).stripePublishableKey,
    merchantName: 'YouGC',
  ),
);
