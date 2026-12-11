import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/features/auth/application/session_controller.dart';
import 'package:yougc/features/auth/data/auth_repository.dart';

class LoginController extends ActionNotifier {
  Future<bool> submit({required String email, required String password}) => run(
    () => ref
        .read(sessionProvider.notifier)
        .signIn(email: email.trim(), password: password),
  );
}

class RegisterController extends ActionNotifier {
  Future<bool> submit(RegistrationData data) => run(
    () => ref
        .read(authRepositoryProvider)
        .register(data, locale: serverLocaleCode(ref.read(languageProvider))),
  );
}

class VerifyEmailController extends ActionNotifier {
  Future<bool> submit(String token) =>
      run(() => ref.read(authRepositoryProvider).verifyEmail(token.trim()));
}

class ResendVerificationController extends ActionNotifier {
  Future<bool> submit(String email) => run(
    () => ref.read(authRepositoryProvider).resendVerification(email.trim()),
  );
}

class ForgotPasswordController extends ActionNotifier {
  Future<bool> submit(String email) =>
      run(() => ref.read(authRepositoryProvider).forgotPassword(email.trim()));
}

class ResetPasswordController extends ActionNotifier {
  Future<bool> submit({required String token, required String newPassword}) =>
      run(
        () => ref
            .read(authRepositoryProvider)
            .resetPassword(token: token.trim(), newPassword: newPassword),
      );
}

final NotifierProvider<LoginController, ActionState> loginControllerProvider =
    NotifierProvider.autoDispose<LoginController, ActionState>(
      LoginController.new,
    );
final NotifierProvider<RegisterController, ActionState>
registerControllerProvider =
    NotifierProvider.autoDispose<RegisterController, ActionState>(
      RegisterController.new,
    );
final NotifierProvider<VerifyEmailController, ActionState>
verifyEmailControllerProvider =
    NotifierProvider.autoDispose<VerifyEmailController, ActionState>(
      VerifyEmailController.new,
    );
final NotifierProvider<ResendVerificationController, ActionState>
resendVerificationControllerProvider =
    NotifierProvider.autoDispose<ResendVerificationController, ActionState>(
      ResendVerificationController.new,
    );
final NotifierProvider<ForgotPasswordController, ActionState>
forgotPasswordControllerProvider =
    NotifierProvider.autoDispose<ForgotPasswordController, ActionState>(
      ForgotPasswordController.new,
    );
final NotifierProvider<ResetPasswordController, ActionState>
resetPasswordControllerProvider =
    NotifierProvider.autoDispose<ResetPasswordController, ActionState>(
      ResetPasswordController.new,
    );
