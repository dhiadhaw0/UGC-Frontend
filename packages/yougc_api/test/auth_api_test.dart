import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for AuthApi
void main() {
  final instance = YougcApi().getAuthApi();

  group(AuthApi, () {
    // Demande de réinitialisation du mot de passe (réponse identique que le compte existe ou non)
    //
    //Future forgotPassword(EmailRequest emailRequest) async
    test('test forgotPassword', () async {
      // TODO
    });

    // Connexion : JWT d'accès (15 min) + refresh token
    //
    //Future<TokenResponse> login(LoginRequest loginRequest) async
    test('test login', () async {
      // TODO
    });

    // Déconnexion : révoque le refresh token
    //
    //Future logout(LogoutRequest logoutRequest) async
    test('test logout', () async {
      // TODO
    });

    // Rotation du refresh token (l'ancien est révoqué)
    //
    //Future<TokenResponse> refresh(RefreshRequest refreshRequest) async
    test('test refresh', () async {
      // TODO
    });

    // Inscription d'une marque ou d'un créateur (e-mail de vérification envoyé)
    //
    //Future<RegisterResponse> register(RegisterRequest registerRequest) async
    test('test register', () async {
      // TODO
    });

    // Renvoie l'e-mail de vérification (réponse identique que le compte existe ou non)
    //
    //Future resendVerification(EmailRequest emailRequest) async
    test('test resendVerification', () async {
      // TODO
    });

    // Définit un nouveau mot de passe avec le jeton reçu par e-mail (révoque toutes les sessions)
    //
    //Future resetPassword(ResetPasswordRequest resetPasswordRequest) async
    test('test resetPassword', () async {
      // TODO
    });

    // Valide l'adresse e-mail avec le jeton reçu par e-mail
    //
    //Future verifyEmail(VerifyEmailRequest verifyEmailRequest) async
    test('test verifyEmail', () async {
      // TODO
    });

  });
}
