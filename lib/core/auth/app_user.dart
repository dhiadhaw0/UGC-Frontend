import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yougc_api/yougc_api.dart';

part 'app_user.freezed.dart';

/// Rôle de l'utilisateur connecté (miroir de `UserType`, sans la valeur
/// « inconnue » : un rôle que l'app ne gère pas n'ouvre aucune session).
enum AppRole { brand, creator, admin }

/// Utilisateur connecté, tel que l'app le manipule.
@freezed
abstract class AppUser with _$AppUser {
  const factory({
    required String id,
    required String email,
    required AppRole role,
    required bool emailVerified,
    String? firstName,
    String? lastName,
  }) = _AppUser;

  /// Convertit la vue du backend ; `null` si elle est incomplète ou si le rôle
  /// est inconnu (backend plus récent que l'app).
  static AppUser? fromView(UserView? view) {
    final id = view?.id;
    final email = view?.email;
    final role = switch (view?.userType) {
      UserType.BRAND => AppRole.brand,
      UserType.CREATOR => AppRole.creator,
      UserType.ADMIN => AppRole.admin,
      _ => null,
    };
    if (view == null || id == null || email == null || role == null) {
      return null;
    }
    return AppUser(
      id: id,
      email: email,
      role: role,
      emailVerified: view.emailVerified ?? false,
      firstName: view.firstName,
      lastName: view.lastName,
    );
  }
}
