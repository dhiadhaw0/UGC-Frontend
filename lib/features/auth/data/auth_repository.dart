import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/auth/auth_result.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Données d'inscription (marque ou créateur).
class RegistrationData {
  const new brand({
    required this.email,
    required this.password,
    required String this.companyName,
    this.firstName,
    this.lastName,
    this.phone,
  }) : userType = UserType.BRAND,
       displayName = null,
       primaryRole = null;

  const new creator({
    required this.email,
    required this.password,
    required String this.displayName,
    required CreativeRole this.primaryRole,
    this.firstName,
    this.lastName,
    this.phone,
  }) : userType = UserType.CREATOR,
       companyName = null;

  final UserType userType;
  final String email;
  final String password;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? companyName;
  final String? displayName;
  final CreativeRole? primaryRole;
}

/// Accès aux routes `/auth/*`. Convertit toute erreur en [ApiFailure].
class AuthRepository {
  new(this._api);

  final AuthApi _api;

  Future<AuthResult> login({required String email, required String password}) =>
      guardApi(() async {
        final response = await _api.login(
          loginRequest: LoginRequest(email: email, password: password),
        );
        return AuthResult.fromResponse(response.data);
      });

  Future<AuthResult> refresh(String refreshToken) => guardApi(() async {
    final response = await _api.refresh(
      refreshRequest: RefreshRequest(refreshToken: refreshToken),
    );
    return AuthResult.fromResponse(response.data);
  });

  /// Inscription : le compte n'est pas connecté tant que l'e-mail n'est pas
  /// vérifié (le backend refuse la connexion).
  ///
  /// [locale] : langue de l'interface (`fr` / `en`), pour que l'e-mail de
  /// vérification arrive dans la bonne langue.
  Future<void> register(RegistrationData data, {String? locale}) =>
      guardApi(() async {
        await _api.register(
          registerRequest: RegisterRequest(
            email: data.email,
            password: data.password,
            userType: data.userType,
            firstName: data.firstName,
            lastName: data.lastName,
            phone: data.phone,
            companyName: data.companyName,
            displayName: data.displayName,
            primaryRole: data.primaryRole,
            locale: locale,
          ),
        );
      });

  Future<void> logout(String refreshToken) => guardApi(() async {
    await _api.logout(logoutRequest: LogoutRequest(refreshToken: refreshToken));
  });

  Future<void> verifyEmail(String token) => guardApi(() async {
    await _api.verifyEmail(
      verifyEmailRequest: VerifyEmailRequest(token: token),
    );
  });

  Future<void> resendVerification(String email) => guardApi(() async {
    await _api.resendVerification(emailRequest: EmailRequest(email: email));
  });

  Future<void> forgotPassword(String email) => guardApi(() async {
    await _api.forgotPassword(emailRequest: EmailRequest(email: email));
  });

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) => guardApi(() async {
    await _api.resetPassword(
      resetPasswordRequest: ResetPasswordRequest(
        token: token,
        newPassword: newPassword,
      ),
    );
  });
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(AuthApi(ref.watch(dioProvider))),
);
