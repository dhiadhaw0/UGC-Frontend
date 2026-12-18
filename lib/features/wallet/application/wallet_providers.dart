import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/idempotency.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/core/storage/file_save_service.dart';
import 'package:yougc/features/wallet/data/wallet_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Mon portefeuille (créateur) : mode de versement, soldes, compte bancaire,
/// demande de retrait ouverte.
final FutureProvider<WalletView> walletProvider =
    FutureProvider.autoDispose<WalletView>(
      (ref) => ref.watch(walletRepositoryProvider).wallet(),
    );

/// Le registre de mon solde (crédits, retraits retenus et rendus).
class WalletEntriesController extends PagedNotifier<WalletEntryView> {
  @override
  Future<PageChunk<WalletEntryView>> load(int page) =>
      ref.read(walletRepositoryProvider).entries(page: page);

  @override
  String? idOf(WalletEntryView item) => item.id;
}

final walletEntriesProvider =
    AsyncNotifierProvider.autoDispose<
      WalletEntriesController,
      Paged<WalletEntryView>
    >(WalletEntriesController.new);

/// Mes demandes de retrait.
class MyWithdrawalsController extends PagedNotifier<WithdrawalView> {
  @override
  Future<PageChunk<WithdrawalView>> load(int page) =>
      ref.read(walletRepositoryProvider).withdrawals(page: page);

  @override
  String? idOf(WithdrawalView item) => item.id;
}

final myWithdrawalsProvider =
    AsyncNotifierProvider.autoDispose<
      MyWithdrawalsController,
      Paged<WithdrawalView>
    >(MyWithdrawalsController.new);

/// La file de retraits de l'admin, filtrée par statut (`null` = tous).
class AdminWithdrawalsController extends PagedNotifier<WithdrawalView> {
  new(this.status);

  final WithdrawalStatus? status;

  @override
  Future<PageChunk<WithdrawalView>> load(int page) => ref
      .read(walletRepositoryProvider)
      .adminWithdrawals(status: status, page: page);

  @override
  String? idOf(WithdrawalView item) => item.id;
}

final adminWithdrawalsProvider = AsyncNotifierProvider.autoDispose
    .family<
      AdminWithdrawalsController,
      Paged<WithdrawalView>,
      WithdrawalStatus?
    >(AdminWithdrawalsController.new);

/// Actions du portefeuille (créateur) et de la file de retraits (admin). Un
/// seul contrôleur ; après **chaque** action, réussie ou refusée, on relit
/// (le serveur est seul juge : solde insuffisant, demande déjà traitée…).
///
/// Une demande de retrait porte une `Idempotency-Key` **gardée jusqu'à la
/// réponse du serveur** : une coupure réseau puis un nouvel essai ne créent
/// jamais deux demandes.
class WalletActions extends ActionNotifier {
  WalletRepository get _repo => ref.read(walletRepositoryProvider);
  IdempotencyKeys get _keys => ref.read(idempotencyKeysProvider);

  /// Remet l'état à zéro à l'ouverture d'un écran ou d'une boîte de dialogue.
  void reset() => state = const ActionState();

  void _refresh() {
    ref
      ..invalidate(walletProvider)
      ..invalidate(walletEntriesProvider)
      ..invalidate(myWithdrawalsProvider);
    for (final status in [null, ...WithdrawalStatus.values]) {
      ref.invalidate(adminWithdrawalsProvider(status));
    }
  }

  Future<bool> _act(Future<void> Function() call) async {
    try {
      return await run(call);
    } finally {
      if (ref.mounted) _refresh();
    }
  }

  Future<bool> setMode(PayoutMode mode) => _act(() async {
    await _repo.setPayoutMode(mode);
  });

  Future<bool> saveBankAccount(WalletBankAccountRequest body) => _act(() async {
    await _repo.saveBankAccount(body);
  });

  /// Demande un retrait de [amount] dans [currency].
  Future<bool> withdraw({required num amount, required String currency}) {
    final intent = 'withdraw:$currency:$amount';
    return _act(() async {
      await _repo.requestWithdrawal(
        WithdrawalCreateRequest(amount: amount, currency: currency),
        idempotencyKey: _keys.keyFor(intent),
      );
      _keys.complete(intent);
    });
  }

  Future<bool> cancel(String id) => _act(() async {
    await _repo.cancelWithdrawal(id);
  });

  Future<bool> markPaid(String id, {required String reference, String? note}) =>
      _act(() async {
        await _repo.markPaid(id, reference: reference, note: note);
      });

  Future<bool> reject(String id, {required String reason}) => _act(() async {
    await _repo.reject(id, reason: reason);
  });

  /// Télécharge l'export CSV puis propose de l'enregistrer. `true` si
  /// enregistré, `false` si l'utilisateur annule (ni succès ni échec affiché).
  Future<bool> exportWithdrawals({WithdrawalStatus? status}) async {
    var saved = false;
    await run(() async {
      final bytes = await _repo.exportWithdrawalsCsv(status: status);
      saved = await ref
          .read(fileSaveServiceProvider)
          .save(
            fileName: 'withdrawals.csv',
            bytes: bytes,
            mimeType: 'text/csv',
          );
    });
    return saved;
  }
}

final NotifierProvider<WalletActions, ActionState> walletActionsProvider =
    NotifierProvider.autoDispose<WalletActions, ActionState>(WalletActions.new);
