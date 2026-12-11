import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// Nom de l'application
  ///
  /// In fr, this message translates to:
  /// **'YouGC'**
  String get appName;

  /// No description provided for @commonRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get commonRetry;

  /// No description provided for @commonLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement en cours'**
  String get commonLoading;

  /// No description provided for @commonClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get commonClose;

  /// No description provided for @commonBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get commonBack;

  /// No description provided for @commonShowPassword.
  ///
  /// In fr, this message translates to:
  /// **'Afficher le mot de passe'**
  String get commonShowPassword;

  /// No description provided for @commonHidePassword.
  ///
  /// In fr, this message translates to:
  /// **'Masquer le mot de passe'**
  String get commonHidePassword;

  /// No description provided for @errorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue'**
  String get errorTitle;

  /// No description provided for @errorGenericMessage.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les données. Vérifiez votre connexion puis réessayez.'**
  String get errorGenericMessage;

  /// No description provided for @errorNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion au serveur. Vérifiez votre réseau puis réessayez.'**
  String get errorNetwork;

  /// No description provided for @errorTimeout.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur met trop de temps à répondre. Réessayez dans un instant.'**
  String get errorTimeout;

  /// No description provided for @errorServer.
  ///
  /// In fr, this message translates to:
  /// **'Le service est momentanément indisponible. Réessayez plus tard.'**
  String get errorServer;

  /// No description provided for @errorUnexpected.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur inattendue est survenue. Réessayez.'**
  String get errorUnexpected;

  /// No description provided for @errorRateLimited.
  ///
  /// In fr, this message translates to:
  /// **'Trop de tentatives. Patientez un instant avant de réessayer.'**
  String get errorRateLimited;

  /// No description provided for @errorForbidden.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez pas le droit d\'effectuer cette action.'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Élément introuvable.'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In fr, this message translates to:
  /// **'Cette action n\'est plus possible dans l\'état actuel. Actualisez puis réessayez.'**
  String get errorConflict;

  /// No description provided for @errorValidation.
  ///
  /// In fr, this message translates to:
  /// **'Certains champs sont invalides. Corrigez-les puis réessayez.'**
  String get errorValidation;

  /// No description provided for @errorSessionExpired.
  ///
  /// In fr, this message translates to:
  /// **'Votre session a expiré. Reconnectez-vous.'**
  String get errorSessionExpired;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail ou mot de passe incorrect.'**
  String get authInvalidCredentials;

  /// No description provided for @authEmailNotVerified.
  ///
  /// In fr, this message translates to:
  /// **'Votre adresse e-mail n\'est pas encore vérifiée.'**
  String get authEmailNotVerified;

  /// No description provided for @authAccountLocked.
  ///
  /// In fr, this message translates to:
  /// **'Compte verrouillé après trop d\'échecs. Réessayez dans quelques minutes.'**
  String get authAccountLocked;

  /// No description provided for @authAccountInactive.
  ///
  /// In fr, this message translates to:
  /// **'Ce compte est désactivé.'**
  String get authAccountInactive;

  /// No description provided for @authAccountErased.
  ///
  /// In fr, this message translates to:
  /// **'Ce compte a été supprimé.'**
  String get authAccountErased;

  /// No description provided for @authEmailTaken.
  ///
  /// In fr, this message translates to:
  /// **'Un compte existe déjà avec cette adresse e-mail.'**
  String get authEmailTaken;

  /// No description provided for @authInvalidToken.
  ///
  /// In fr, this message translates to:
  /// **'Ce lien n\'est plus valable. Demandez-en un nouveau.'**
  String get authInvalidToken;

  /// No description provided for @authRoleUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'Ce type de compte n\'est pas pris en charge par l\'application.'**
  String get authRoleUnsupported;

  /// No description provided for @fieldRequired.
  ///
  /// In fr, this message translates to:
  /// **'Ce champ est obligatoire.'**
  String get fieldRequired;

  /// No description provided for @fieldInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Valeur invalide.'**
  String get fieldInvalid;

  /// No description provided for @fieldTooLong.
  ///
  /// In fr, this message translates to:
  /// **'Texte trop long.'**
  String get fieldTooLong;

  /// No description provided for @fieldEmailInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail invalide.'**
  String get fieldEmailInvalid;

  /// No description provided for @fieldPasswordRule.
  ///
  /// In fr, this message translates to:
  /// **'8 à 72 caractères, avec au moins une lettre et un chiffre.'**
  String get fieldPasswordRule;

  /// No description provided for @fieldPasswordMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les mots de passe ne correspondent pas.'**
  String get fieldPasswordMismatch;

  /// No description provided for @fieldPhoneInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone invalide.'**
  String get fieldPhoneInvalid;

  /// No description provided for @fieldEmail.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get fieldEmail;

  /// No description provided for @fieldPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get fieldPassword;

  /// No description provided for @fieldNewPassword.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get fieldNewPassword;

  /// No description provided for @fieldConfirmPassword.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le mot de passe'**
  String get fieldConfirmPassword;

  /// No description provided for @fieldFirstName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get fieldFirstName;

  /// No description provided for @fieldLastName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get fieldLastName;

  /// No description provided for @fieldPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get fieldPhone;

  /// No description provided for @fieldCompanyName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de l\'entreprise'**
  String get fieldCompanyName;

  /// No description provided for @fieldDisplayName.
  ///
  /// In fr, this message translates to:
  /// **'Nom d\'affichage'**
  String get fieldDisplayName;

  /// No description provided for @fieldPrimaryRole.
  ///
  /// In fr, this message translates to:
  /// **'Métier principal'**
  String get fieldPrimaryRole;

  /// No description provided for @fieldVerifyToken.
  ///
  /// In fr, this message translates to:
  /// **'Code de vérification'**
  String get fieldVerifyToken;

  /// No description provided for @fieldOptional.
  ///
  /// In fr, this message translates to:
  /// **'{label} (facultatif)'**
  String fieldOptional(String label);

  /// No description provided for @splashRestoring.
  ///
  /// In fr, this message translates to:
  /// **'Ouverture de votre session'**
  String get splashRestoring;

  /// No description provided for @loginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Retrouvez vos productions et vos campagnes.'**
  String get loginSubtitle;

  /// No description provided for @loginSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get loginSubmit;

  /// No description provided for @loginForgot.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ?'**
  String get loginForgot;

  /// No description provided for @loginNoAccount.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ?'**
  String get loginNoAccount;

  /// No description provided for @loginCreateAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get loginCreateAccount;

  /// No description provided for @loginVerifyCta.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier mon adresse e-mail'**
  String get loginVerifyCta;

  /// No description provided for @registerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get registerTitle;

  /// No description provided for @registerRoleQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes…'**
  String get registerRoleQuestion;

  /// No description provided for @registerSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon compte'**
  String get registerSubmit;

  /// No description provided for @registerHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ?'**
  String get registerHaveAccount;

  /// No description provided for @registerSignIn.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get registerSignIn;

  /// No description provided for @registerBrand.
  ///
  /// In fr, this message translates to:
  /// **'Une marque'**
  String get registerBrand;

  /// No description provided for @registerBrandHint.
  ///
  /// In fr, this message translates to:
  /// **'Je commande des productions et des campagnes.'**
  String get registerBrandHint;

  /// No description provided for @registerCreator.
  ///
  /// In fr, this message translates to:
  /// **'Un créateur'**
  String get registerCreator;

  /// No description provided for @registerCreatorHint.
  ///
  /// In fr, this message translates to:
  /// **'Je propose mes services et je livre des contenus.'**
  String get registerCreatorHint;

  /// No description provided for @creativeRolePhotographer.
  ///
  /// In fr, this message translates to:
  /// **'Photographe'**
  String get creativeRolePhotographer;

  /// No description provided for @creativeRoleVideographer.
  ///
  /// In fr, this message translates to:
  /// **'Vidéaste'**
  String get creativeRoleVideographer;

  /// No description provided for @creativeRoleModel.
  ///
  /// In fr, this message translates to:
  /// **'Modèle'**
  String get creativeRoleModel;

  /// No description provided for @creativeRoleMua.
  ///
  /// In fr, this message translates to:
  /// **'Maquilleur·se'**
  String get creativeRoleMua;

  /// No description provided for @creativeRoleStylist.
  ///
  /// In fr, this message translates to:
  /// **'Styliste'**
  String get creativeRoleStylist;

  /// No description provided for @creativeRoleDa.
  ///
  /// In fr, this message translates to:
  /// **'Directeur·rice artistique'**
  String get creativeRoleDa;

  /// No description provided for @creativeRoleAudio.
  ///
  /// In fr, this message translates to:
  /// **'Ingénieur·e du son'**
  String get creativeRoleAudio;

  /// No description provided for @creativeRoleEditor.
  ///
  /// In fr, this message translates to:
  /// **'Monteur·se'**
  String get creativeRoleEditor;

  /// No description provided for @creativeRoleProducer.
  ///
  /// In fr, this message translates to:
  /// **'Producteur·rice'**
  String get creativeRoleProducer;

  /// No description provided for @creativeRoleUgcCreator.
  ///
  /// In fr, this message translates to:
  /// **'Créateur·rice UGC'**
  String get creativeRoleUgcCreator;

  /// No description provided for @creativeRoleStudio.
  ///
  /// In fr, this message translates to:
  /// **'Studio'**
  String get creativeRoleStudio;

  /// No description provided for @creativeRoleMarketingStrategist.
  ///
  /// In fr, this message translates to:
  /// **'Stratège marketing'**
  String get creativeRoleMarketingStrategist;

  /// No description provided for @creativeRoleCommunityManager.
  ///
  /// In fr, this message translates to:
  /// **'Community manager'**
  String get creativeRoleCommunityManager;

  /// No description provided for @creativeRoleCopywriter.
  ///
  /// In fr, this message translates to:
  /// **'Rédacteur·rice / copywriter'**
  String get creativeRoleCopywriter;

  /// No description provided for @creativeRoleGraphicDesigner.
  ///
  /// In fr, this message translates to:
  /// **'Graphiste'**
  String get creativeRoleGraphicDesigner;

  /// No description provided for @creativeRoleMotionDesigner.
  ///
  /// In fr, this message translates to:
  /// **'Motion designer'**
  String get creativeRoleMotionDesigner;

  /// No description provided for @creativeRoleSeoSpecialist.
  ///
  /// In fr, this message translates to:
  /// **'Spécialiste SEO'**
  String get creativeRoleSeoSpecialist;

  /// No description provided for @creativeRolePaidAds.
  ///
  /// In fr, this message translates to:
  /// **'Spécialiste publicité payante'**
  String get creativeRolePaidAds;

  /// No description provided for @creativeRolePrInfluence.
  ///
  /// In fr, this message translates to:
  /// **'Relations presse et influence'**
  String get creativeRolePrInfluence;

  /// No description provided for @creativeRoleUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get creativeRoleUnknown;

  /// No description provided for @verifyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez votre adresse e-mail'**
  String get verifyTitle;

  /// No description provided for @verifySentTo.
  ///
  /// In fr, this message translates to:
  /// **'Nous avons envoyé un lien de confirmation à {email}.'**
  String verifySentTo(String email);

  /// No description provided for @verifySentGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrez le lien reçu par e-mail ou collez le code ci-dessous.'**
  String get verifySentGeneric;

  /// No description provided for @verifySubmit.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get verifySubmit;

  /// No description provided for @verifyChecking.
  ///
  /// In fr, this message translates to:
  /// **'Vérification en cours'**
  String get verifyChecking;

  /// No description provided for @verifyResend.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer l\'e-mail'**
  String get verifyResend;

  /// No description provided for @verifyResent.
  ///
  /// In fr, this message translates to:
  /// **'Si un compte correspond, un nouvel e-mail vient d\'être envoyé.'**
  String get verifyResent;

  /// No description provided for @verifyDone.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail confirmée. Vous pouvez vous connecter.'**
  String get verifyDone;

  /// No description provided for @verifyGoLogin.
  ///
  /// In fr, this message translates to:
  /// **'Aller à la connexion'**
  String get verifyGoLogin;

  /// No description provided for @forgotTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié'**
  String get forgotTitle;

  /// No description provided for @forgotBody.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez votre adresse e-mail : si un compte existe, vous recevrez un lien de réinitialisation.'**
  String get forgotBody;

  /// No description provided for @forgotSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le lien'**
  String get forgotSubmit;

  /// No description provided for @forgotSent.
  ///
  /// In fr, this message translates to:
  /// **'Si un compte existe pour cette adresse, un e-mail vient d\'être envoyé.'**
  String get forgotSent;

  /// No description provided for @resetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get resetTitle;

  /// No description provided for @resetSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get resetSubmit;

  /// No description provided for @resetDone.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe modifié. Reconnectez-vous avec le nouveau.'**
  String get resetDone;

  /// No description provided for @resetMissingToken.
  ///
  /// In fr, this message translates to:
  /// **'Lien invalide ou incomplet. Demandez un nouveau lien.'**
  String get resetMissingToken;

  /// No description provided for @navHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navHome;

  /// No description provided for @navSettings.
  ///
  /// In fr, this message translates to:
  /// **'Réglages'**
  String get navSettings;

  /// No description provided for @homeBrandTitle.
  ///
  /// In fr, this message translates to:
  /// **'Espace marque'**
  String get homeBrandTitle;

  /// No description provided for @homeBrandBody.
  ///
  /// In fr, this message translates to:
  /// **'Vos briefs, réservations et campagnes apparaîtront ici.'**
  String get homeBrandBody;

  /// No description provided for @homeCreatorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Espace créateur'**
  String get homeCreatorTitle;

  /// No description provided for @homeCreatorBody.
  ///
  /// In fr, this message translates to:
  /// **'Vos invitations, missions et paiements apparaîtront ici.'**
  String get homeCreatorBody;

  /// No description provided for @homeAdminTitle.
  ///
  /// In fr, this message translates to:
  /// **'Administration'**
  String get homeAdminTitle;

  /// No description provided for @creatorPendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil en cours de validation'**
  String get creatorPendingTitle;

  /// No description provided for @creatorPendingBody.
  ///
  /// In fr, this message translates to:
  /// **'Notre équipe vérifie votre profil. Vous serez prévenu dès qu\'il est validé.'**
  String get creatorPendingBody;

  /// No description provided for @creatorRejectedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil refusé'**
  String get creatorRejectedTitle;

  /// No description provided for @creatorRejectedBody.
  ///
  /// In fr, this message translates to:
  /// **'Votre profil n\'a pas été validé. Mettez-le à jour ou contactez le support.'**
  String get creatorRejectedBody;

  /// No description provided for @creatorRefresh.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get creatorRefresh;

  /// No description provided for @settingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Réglages'**
  String get settingsTitle;

  /// No description provided for @settingsAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get settingsAccount;

  /// No description provided for @settingsSignOut.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get settingsSignOut;

  /// No description provided for @userTypeBrand.
  ///
  /// In fr, this message translates to:
  /// **'Marque'**
  String get userTypeBrand;

  /// No description provided for @userTypeCreator.
  ///
  /// In fr, this message translates to:
  /// **'Créateur'**
  String get userTypeCreator;

  /// No description provided for @userTypeAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Administrateur'**
  String get userTypeAdmin;

  /// No description provided for @emptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rien à afficher pour le moment'**
  String get emptyTitle;

  /// No description provided for @offlineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes hors ligne'**
  String get offlineTitle;

  /// No description provided for @offlineMessage.
  ///
  /// In fr, this message translates to:
  /// **'Les dernières données connues sont affichées en lecture seule. Reconnectez-vous pour continuer.'**
  String get offlineMessage;

  /// No description provided for @homePlaceholderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue sur YouGC'**
  String get homePlaceholderTitle;

  /// No description provided for @homePlaceholderBody.
  ///
  /// In fr, this message translates to:
  /// **'Le socle de l\'application est en place. Les écrans arrivent dans les prochaines phases.'**
  String get homePlaceholderBody;

  /// No description provided for @homePlaceholderEnvironment.
  ///
  /// In fr, this message translates to:
  /// **'Environnement : {environment}'**
  String homePlaceholderEnvironment(String environment);

  /// Libellé d'accessibilité d'un badge de statut
  ///
  /// In fr, this message translates to:
  /// **'Statut : {label}'**
  String statusIconLabel(String label);

  /// No description provided for @commonSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get commonDelete;

  /// No description provided for @commonAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get commonAdd;

  /// No description provided for @commonEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get commonEdit;

  /// No description provided for @commonSaved.
  ///
  /// In fr, this message translates to:
  /// **'Modifications enregistrées.'**
  String get commonSaved;

  /// No description provided for @commonAnyOption.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get commonAnyOption;

  /// No description provided for @commonNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun'**
  String get commonNone;

  /// No description provided for @commonOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir'**
  String get commonOpen;

  /// No description provided for @navCreators.
  ///
  /// In fr, this message translates to:
  /// **'Créateurs'**
  String get navCreators;

  /// No description provided for @navCatalog.
  ///
  /// In fr, this message translates to:
  /// **'Catalogue'**
  String get navCatalog;

  /// No description provided for @navProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @fieldIndustry.
  ///
  /// In fr, this message translates to:
  /// **'Secteur d\'activité'**
  String get fieldIndustry;

  /// No description provided for @fieldWebsite.
  ///
  /// In fr, this message translates to:
  /// **'Site web'**
  String get fieldWebsite;

  /// No description provided for @fieldDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get fieldDescription;

  /// No description provided for @fieldLogoUrl.
  ///
  /// In fr, this message translates to:
  /// **'Adresse du logo (URL)'**
  String get fieldLogoUrl;

  /// No description provided for @fieldLocation.
  ///
  /// In fr, this message translates to:
  /// **'Localisation'**
  String get fieldLocation;

  /// No description provided for @fieldDefaultBudget.
  ///
  /// In fr, this message translates to:
  /// **'Budget par défaut'**
  String get fieldDefaultBudget;

  /// No description provided for @fieldCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Devise (TND ou EUR)'**
  String get fieldCurrency;

  /// No description provided for @fieldUsername.
  ///
  /// In fr, this message translates to:
  /// **'Nom d\'utilisateur'**
  String get fieldUsername;

  /// No description provided for @fieldUsernameHelp.
  ///
  /// In fr, this message translates to:
  /// **'3 à 30 caractères : lettres, chiffres, _ ou .'**
  String get fieldUsernameHelp;

  /// No description provided for @fieldBio.
  ///
  /// In fr, this message translates to:
  /// **'Présentation'**
  String get fieldBio;

  /// No description provided for @fieldSecondaryRoles.
  ///
  /// In fr, this message translates to:
  /// **'Autres métiers'**
  String get fieldSecondaryRoles;

  /// No description provided for @fieldCountry.
  ///
  /// In fr, this message translates to:
  /// **'Pays (code à 2 lettres)'**
  String get fieldCountry;

  /// No description provided for @fieldBudgetTier.
  ///
  /// In fr, this message translates to:
  /// **'Palier de tarifs'**
  String get fieldBudgetTier;

  /// No description provided for @fieldRateMin.
  ///
  /// In fr, this message translates to:
  /// **'Tarif minimum'**
  String get fieldRateMin;

  /// No description provided for @fieldRateMax.
  ///
  /// In fr, this message translates to:
  /// **'Tarif maximum'**
  String get fieldRateMax;

  /// No description provided for @fieldAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Disponible pour de nouvelles missions'**
  String get fieldAvailable;

  /// No description provided for @fieldPortfolioUrl.
  ///
  /// In fr, this message translates to:
  /// **'Site ou portfolio externe'**
  String get fieldPortfolioUrl;

  /// No description provided for @fieldExperienceYears.
  ///
  /// In fr, this message translates to:
  /// **'Années d\'expérience'**
  String get fieldExperienceYears;

  /// No description provided for @fieldNumberInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Nombre invalide (3 décimales maximum).'**
  String get fieldNumberInvalid;

  /// No description provided for @fieldRateOrder.
  ///
  /// In fr, this message translates to:
  /// **'Le minimum dépasse le maximum.'**
  String get fieldRateOrder;

  /// No description provided for @fieldUrlInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Adresse web invalide (http ou https).'**
  String get fieldUrlInvalid;

  /// No description provided for @fieldCountryInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Code pays à 2 lettres.'**
  String get fieldCountryInvalid;

  /// No description provided for @fieldCurrencyInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Devises acceptées : TND ou EUR.'**
  String get fieldCurrencyInvalid;

  /// No description provided for @fieldUsernameInvalid.
  ///
  /// In fr, this message translates to:
  /// **'3 à 30 caractères : lettres, chiffres, _ ou .'**
  String get fieldUsernameInvalid;

  /// No description provided for @fieldExperienceInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Un nombre entre 0 et 80.'**
  String get fieldExperienceInvalid;

  /// No description provided for @profileUsernameTaken.
  ///
  /// In fr, this message translates to:
  /// **'Ce nom d\'utilisateur est déjà pris.'**
  String get profileUsernameTaken;

  /// No description provided for @budgetTierBudgetFriendly.
  ///
  /// In fr, this message translates to:
  /// **'Économique'**
  String get budgetTierBudgetFriendly;

  /// No description provided for @budgetTierStandard.
  ///
  /// In fr, this message translates to:
  /// **'Standard'**
  String get budgetTierStandard;

  /// No description provided for @budgetTierPremium.
  ///
  /// In fr, this message translates to:
  /// **'Premium'**
  String get budgetTierPremium;

  /// No description provided for @budgetTierUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get budgetTierUnknown;

  /// No description provided for @creatorTierNano.
  ///
  /// In fr, this message translates to:
  /// **'Nano'**
  String get creatorTierNano;

  /// No description provided for @creatorTierMicro.
  ///
  /// In fr, this message translates to:
  /// **'Micro'**
  String get creatorTierMicro;

  /// No description provided for @creatorTierMid.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get creatorTierMid;

  /// No description provided for @creatorTierMacro.
  ///
  /// In fr, this message translates to:
  /// **'Macro'**
  String get creatorTierMacro;

  /// No description provided for @creatorTierCeleb.
  ///
  /// In fr, this message translates to:
  /// **'Célébrité'**
  String get creatorTierCeleb;

  /// No description provided for @creatorTierUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get creatorTierUnknown;

  /// No description provided for @verificationVerified.
  ///
  /// In fr, this message translates to:
  /// **'Profil validé'**
  String get verificationVerified;

  /// No description provided for @verificationPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente de validation'**
  String get verificationPending;

  /// No description provided for @verificationRejected.
  ///
  /// In fr, this message translates to:
  /// **'Profil refusé'**
  String get verificationRejected;

  /// No description provided for @verificationUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Statut inconnu'**
  String get verificationUnknown;

  /// No description provided for @availabilityKindAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Disponible'**
  String get availabilityKindAvailable;

  /// No description provided for @availabilityKindBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Indisponible'**
  String get availabilityKindBlocked;

  /// No description provided for @availabilityKindUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get availabilityKindUnknown;

  /// No description provided for @reportReasonSpam.
  ///
  /// In fr, this message translates to:
  /// **'Spam'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonHarassment.
  ///
  /// In fr, this message translates to:
  /// **'Harcèlement'**
  String get reportReasonHarassment;

  /// No description provided for @reportReasonInappropriate.
  ///
  /// In fr, this message translates to:
  /// **'Contenu inapproprié'**
  String get reportReasonInappropriate;

  /// No description provided for @reportReasonIllegal.
  ///
  /// In fr, this message translates to:
  /// **'Contenu illégal'**
  String get reportReasonIllegal;

  /// No description provided for @reportReasonOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get reportReasonOther;

  /// No description provided for @reportReasonUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get reportReasonUnknown;

  /// No description provided for @brandProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil de la marque'**
  String get brandProfileTitle;

  /// No description provided for @brandProfileCompanyHint.
  ///
  /// In fr, this message translates to:
  /// **'Ces informations aident les créateurs à vous connaître.'**
  String get brandProfileCompanyHint;

  /// No description provided for @creatorProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil'**
  String get creatorProfileTitle;

  /// No description provided for @creatorProfileEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier mon profil'**
  String get creatorProfileEditTitle;

  /// No description provided for @creatorProfileRates.
  ///
  /// In fr, this message translates to:
  /// **'Tarifs'**
  String get creatorProfileRates;

  /// No description provided for @creatorProfileNoRates.
  ///
  /// In fr, this message translates to:
  /// **'Tarifs non renseignés'**
  String get creatorProfileNoRates;

  /// No description provided for @creatorProfileLinksPortfolio.
  ///
  /// In fr, this message translates to:
  /// **'Portfolio'**
  String get creatorProfileLinksPortfolio;

  /// No description provided for @creatorProfileLinksPortfolioHint.
  ///
  /// In fr, this message translates to:
  /// **'Photos et vidéos visibles par les marques'**
  String get creatorProfileLinksPortfolioHint;

  /// No description provided for @creatorProfileLinksAvailability.
  ///
  /// In fr, this message translates to:
  /// **'Disponibilités'**
  String get creatorProfileLinksAvailability;

  /// No description provided for @creatorProfileLinksAvailabilityHint.
  ///
  /// In fr, this message translates to:
  /// **'Périodes libres ou indisponibles'**
  String get creatorProfileLinksAvailabilityHint;

  /// No description provided for @creatorProfileIncomplete.
  ///
  /// In fr, this message translates to:
  /// **'Complétez votre profil et votre portfolio pour être validé.'**
  String get creatorProfileIncomplete;

  /// No description provided for @portfolioTitle.
  ///
  /// In fr, this message translates to:
  /// **'Portfolio'**
  String get portfolioTitle;

  /// No description provided for @portfolioAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter des photos ou vidéos'**
  String get portfolioAdd;

  /// No description provided for @portfolioEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Votre portfolio est vide'**
  String get portfolioEmpty;

  /// No description provided for @portfolioEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez des photos et des vidéos : les marques les voient sur votre profil.'**
  String get portfolioEmptyHint;

  /// No description provided for @portfolioCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun élément} =1{1 élément} other{{count} éléments}}'**
  String portfolioCount(int count);

  /// No description provided for @portfolioUploadingName.
  ///
  /// In fr, this message translates to:
  /// **'Envoi de {name}'**
  String portfolioUploadingName(String name);

  /// No description provided for @portfolioQueued.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get portfolioQueued;

  /// No description provided for @portfolioCancelUpload.
  ///
  /// In fr, this message translates to:
  /// **'Annuler l\'envoi'**
  String get portfolioCancelUpload;

  /// No description provided for @portfolioRetryUpload.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer l\'envoi'**
  String get portfolioRetryUpload;

  /// No description provided for @portfolioDismiss.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get portfolioDismiss;

  /// No description provided for @portfolioDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cet élément ?'**
  String get portfolioDeleteTitle;

  /// No description provided for @portfolioDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'Il disparaîtra de votre profil public.'**
  String get portfolioDeleteBody;

  /// No description provided for @portfolioDeleteItem.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer {title}'**
  String portfolioDeleteItem(String title);

  /// No description provided for @portfolioUntitled.
  ///
  /// In fr, this message translates to:
  /// **'Sans titre'**
  String get portfolioUntitled;

  /// No description provided for @uploadErrorUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'Format non accepté. Utilisez JPEG, PNG, WebP, GIF, MP4, MOV ou WebM.'**
  String get uploadErrorUnsupported;

  /// No description provided for @uploadErrorTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'Fichier trop volumineux : 15 Mo maximum pour une image, 500 Mo pour une vidéo.'**
  String get uploadErrorTooLarge;

  /// No description provided for @uploadErrorEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Le fichier est vide.'**
  String get uploadErrorEmpty;

  /// No description provided for @uploadErrorRejected.
  ///
  /// In fr, this message translates to:
  /// **'Le stockage a refusé l\'envoi (lien expiré ?). Réessayez.'**
  String get uploadErrorRejected;

  /// No description provided for @uploadErrorFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'envoi a échoué. Réessayez.'**
  String get uploadErrorFailed;

  /// No description provided for @errorPortfolioFull.
  ///
  /// In fr, this message translates to:
  /// **'Votre portfolio est plein : supprimez un élément pour en ajouter.'**
  String get errorPortfolioFull;

  /// No description provided for @errorFileTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'Fichier trop volumineux.'**
  String get errorFileTooLarge;

  /// No description provided for @errorUnsupportedMedia.
  ///
  /// In fr, this message translates to:
  /// **'Format de fichier non accepté.'**
  String get errorUnsupportedMedia;

  /// No description provided for @errorUploadNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Le fichier n\'est pas arrivé jusqu\'au stockage. Réessayez.'**
  String get errorUploadNotFound;

  /// No description provided for @errorPortfolioItemExists.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier est déjà dans votre portfolio.'**
  String get errorPortfolioItemExists;

  /// No description provided for @availabilityTitle.
  ///
  /// In fr, this message translates to:
  /// **'Disponibilités'**
  String get availabilityTitle;

  /// No description provided for @availabilityHelp.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez vos périodes libres ou indisponibles : les marques peuvent filtrer sur ces dates.'**
  String get availabilityHelp;

  /// No description provided for @availabilityAddPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une période'**
  String get availabilityAddPeriod;

  /// No description provided for @availabilityEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune période renseignée'**
  String get availabilityEmpty;

  /// No description provided for @availabilityRange.
  ///
  /// In fr, this message translates to:
  /// **'{start} → {end}'**
  String availabilityRange(String start, String end);

  /// No description provided for @availabilityRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la période {range}'**
  String availabilityRemove(String range);

  /// No description provided for @availabilityLimit.
  ///
  /// In fr, this message translates to:
  /// **'100 périodes au maximum.'**
  String get availabilityLimit;

  /// No description provided for @availabilityPickKind.
  ///
  /// In fr, this message translates to:
  /// **'Type de période'**
  String get availabilityPickKind;

  /// No description provided for @catalogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Catalogue'**
  String get catalogTitle;

  /// No description provided for @catalogTabProductions.
  ///
  /// In fr, this message translates to:
  /// **'Productions'**
  String get catalogTabProductions;

  /// No description provided for @catalogTabRates.
  ///
  /// In fr, this message translates to:
  /// **'Tarifs'**
  String get catalogTabRates;

  /// No description provided for @catalogEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Le catalogue est vide.'**
  String get catalogEmpty;

  /// No description provided for @catalogCampaignBadge.
  ///
  /// In fr, this message translates to:
  /// **'Campagne'**
  String get catalogCampaignBadge;

  /// No description provided for @catalogComplexity.
  ///
  /// In fr, this message translates to:
  /// **'Complexité'**
  String get catalogComplexity;

  /// No description provided for @catalogModes.
  ///
  /// In fr, this message translates to:
  /// **'Modes de réservation'**
  String get catalogModes;

  /// No description provided for @catalogTeam.
  ///
  /// In fr, this message translates to:
  /// **'Équipe type'**
  String get catalogTeam;

  /// No description provided for @catalogRoleRequired.
  ///
  /// In fr, this message translates to:
  /// **'{role} × {count} (obligatoire)'**
  String catalogRoleRequired(String role, int count);

  /// No description provided for @catalogRoleOptional.
  ///
  /// In fr, this message translates to:
  /// **'{role} × {count}'**
  String catalogRoleOptional(String role, int count);

  /// No description provided for @catalogCampaignSizes.
  ///
  /// In fr, this message translates to:
  /// **'Tailles de campagne'**
  String get catalogCampaignSizes;

  /// No description provided for @catalogSizeBudget.
  ///
  /// In fr, this message translates to:
  /// **'Budget : {range}'**
  String catalogSizeBudget(String range);

  /// No description provided for @catalogSizePhotos.
  ///
  /// In fr, this message translates to:
  /// **'{min} à {max} photos'**
  String catalogSizePhotos(int min, int max);

  /// No description provided for @catalogSizeVideos.
  ///
  /// In fr, this message translates to:
  /// **'{min} à {max} vidéos'**
  String catalogSizeVideos(int min, int max);

  /// No description provided for @catalogRateRanges.
  ///
  /// In fr, this message translates to:
  /// **'Fourchettes de tarifs par métier'**
  String get catalogRateRanges;

  /// No description provided for @catalogRateHint.
  ///
  /// In fr, this message translates to:
  /// **'Tarifs indicatifs selon le palier choisi.'**
  String get catalogRateHint;

  /// No description provided for @productionCategoryPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo'**
  String get productionCategoryPhoto;

  /// No description provided for @productionCategoryVideo.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo'**
  String get productionCategoryVideo;

  /// No description provided for @productionCategoryPodcast.
  ///
  /// In fr, this message translates to:
  /// **'Podcast et interview'**
  String get productionCategoryPodcast;

  /// No description provided for @productionCategoryUgc.
  ///
  /// In fr, this message translates to:
  /// **'Contenu UGC'**
  String get productionCategoryUgc;

  /// No description provided for @productionCategoryEvent.
  ///
  /// In fr, this message translates to:
  /// **'Événement'**
  String get productionCategoryEvent;

  /// No description provided for @productionCategoryCampaign.
  ///
  /// In fr, this message translates to:
  /// **'Campagne'**
  String get productionCategoryCampaign;

  /// No description provided for @productionCategoryUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get productionCategoryUnknown;

  /// No description provided for @complexitySimple.
  ///
  /// In fr, this message translates to:
  /// **'Simple'**
  String get complexitySimple;

  /// No description provided for @complexityStandard.
  ///
  /// In fr, this message translates to:
  /// **'Standard'**
  String get complexityStandard;

  /// No description provided for @complexityAdvanced.
  ///
  /// In fr, this message translates to:
  /// **'Avancée'**
  String get complexityAdvanced;

  /// No description provided for @complexityUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get complexityUnknown;

  /// No description provided for @bookingModeBuild.
  ///
  /// In fr, this message translates to:
  /// **'Construire mon équipe'**
  String get bookingModeBuild;

  /// No description provided for @bookingModeSuggest.
  ///
  /// In fr, this message translates to:
  /// **'Équipes suggérées'**
  String get bookingModeSuggest;

  /// No description provided for @bookingModeCurated.
  ///
  /// In fr, this message translates to:
  /// **'Sur mesure'**
  String get bookingModeCurated;

  /// No description provided for @bookingModeUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get bookingModeUnknown;

  /// No description provided for @campaignSizeS.
  ///
  /// In fr, this message translates to:
  /// **'Petite (S)'**
  String get campaignSizeS;

  /// No description provided for @campaignSizeM.
  ///
  /// In fr, this message translates to:
  /// **'Moyenne (M)'**
  String get campaignSizeM;

  /// No description provided for @campaignSizeL.
  ///
  /// In fr, this message translates to:
  /// **'Grande (L)'**
  String get campaignSizeL;

  /// No description provided for @campaignSizeUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get campaignSizeUnknown;

  /// No description provided for @creatorsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créateurs'**
  String get creatorsTitle;

  /// No description provided for @creatorsSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un nom, une ville…'**
  String get creatorsSearchHint;

  /// No description provided for @creatorsFilters.
  ///
  /// In fr, this message translates to:
  /// **'Filtres'**
  String get creatorsFilters;

  /// No description provided for @creatorsFiltersActive.
  ///
  /// In fr, this message translates to:
  /// **'Filtres ({count})'**
  String creatorsFiltersActive(int count);

  /// No description provided for @creatorsFiltersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Filtrer les créateurs'**
  String get creatorsFiltersTitle;

  /// No description provided for @creatorsFiltersApply.
  ///
  /// In fr, this message translates to:
  /// **'Appliquer'**
  String get creatorsFiltersApply;

  /// No description provided for @creatorsFiltersReset.
  ///
  /// In fr, this message translates to:
  /// **'Réinitialiser'**
  String get creatorsFiltersReset;

  /// No description provided for @creatorsFilterRole.
  ///
  /// In fr, this message translates to:
  /// **'Métier'**
  String get creatorsFilterRole;

  /// No description provided for @creatorsFilterTier.
  ///
  /// In fr, this message translates to:
  /// **'Palier de tarifs'**
  String get creatorsFilterTier;

  /// No description provided for @creatorsFilterCountry.
  ///
  /// In fr, this message translates to:
  /// **'Pays (code ISO, ex. FR)'**
  String get creatorsFilterCountry;

  /// No description provided for @creatorsFilterRateMin.
  ///
  /// In fr, this message translates to:
  /// **'Tarif min.'**
  String get creatorsFilterRateMin;

  /// No description provided for @creatorsFilterRateMax.
  ///
  /// In fr, this message translates to:
  /// **'Tarif max.'**
  String get creatorsFilterRateMax;

  /// No description provided for @creatorsFilterAvailableOnly.
  ///
  /// In fr, this message translates to:
  /// **'Disponibles uniquement'**
  String get creatorsFilterAvailableOnly;

  /// No description provided for @creatorsFilterDates.
  ///
  /// In fr, this message translates to:
  /// **'Disponible sur une période'**
  String get creatorsFilterDates;

  /// No description provided for @creatorsFilterDatesPick.
  ///
  /// In fr, this message translates to:
  /// **'Choisir des dates'**
  String get creatorsFilterDatesPick;

  /// No description provided for @creatorsFilterDatesClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer les dates'**
  String get creatorsFilterDatesClear;

  /// No description provided for @creatorsSort.
  ///
  /// In fr, this message translates to:
  /// **'Trier par'**
  String get creatorsSort;

  /// No description provided for @creatorsSortBestRated.
  ///
  /// In fr, this message translates to:
  /// **'Meilleure note'**
  String get creatorsSortBestRated;

  /// No description provided for @creatorsSortRateAscending.
  ///
  /// In fr, this message translates to:
  /// **'Tarif croissant'**
  String get creatorsSortRateAscending;

  /// No description provided for @creatorsSortRateDescending.
  ///
  /// In fr, this message translates to:
  /// **'Tarif décroissant'**
  String get creatorsSortRateDescending;

  /// No description provided for @creatorsSortExperience.
  ///
  /// In fr, this message translates to:
  /// **'Expérience'**
  String get creatorsSortExperience;

  /// No description provided for @creatorsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun créateur} =1{1 créateur} other{{count} créateurs}}'**
  String creatorsCount(int count);

  /// No description provided for @creatorsEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun créateur ne correspond'**
  String get creatorsEmptyTitle;

  /// No description provided for @creatorsEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Élargissez vos critères ou réinitialisez les filtres.'**
  String get creatorsEmptyHint;

  /// No description provided for @creatorsLoadMoreError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger la suite.'**
  String get creatorsLoadMoreError;

  /// No description provided for @creatorsAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Disponible'**
  String get creatorsAvailable;

  /// No description provided for @creatorsUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Indisponible'**
  String get creatorsUnavailable;

  /// No description provided for @creatorsNoRating.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore d\'avis'**
  String get creatorsNoRating;

  /// No description provided for @creatorsRatingValue.
  ///
  /// In fr, this message translates to:
  /// **'{rating} ({count, plural, =1{1 avis} other{{count} avis}})'**
  String creatorsRatingValue(String rating, int count);

  /// No description provided for @creatorsRatingSemantics.
  ///
  /// In fr, this message translates to:
  /// **'Note {rating} sur 5, {count, plural, =1{1 avis} other{{count} avis}}'**
  String creatorsRatingSemantics(String rating, int count);

  /// No description provided for @creatorPublicTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil du créateur'**
  String get creatorPublicTitle;

  /// No description provided for @creatorPublicAbout.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get creatorPublicAbout;

  /// No description provided for @creatorPublicExperience.
  ///
  /// In fr, this message translates to:
  /// **'{years, plural, =0{Moins d\'un an d\'expérience} =1{1 an d\'expérience} other{{years} ans d\'expérience}}'**
  String creatorPublicExperience(int years);

  /// No description provided for @creatorPublicSecondaryRoles.
  ///
  /// In fr, this message translates to:
  /// **'Autres métiers'**
  String get creatorPublicSecondaryRoles;

  /// No description provided for @creatorPublicPortfolio.
  ///
  /// In fr, this message translates to:
  /// **'Portfolio'**
  String get creatorPublicPortfolio;

  /// No description provided for @creatorPublicPortfolioEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun média pour le moment.'**
  String get creatorPublicPortfolioEmpty;

  /// No description provided for @creatorPublicWebsite.
  ///
  /// In fr, this message translates to:
  /// **'Site externe'**
  String get creatorPublicWebsite;

  /// No description provided for @creatorPublicNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Ce profil est introuvable ou n\'est pas encore validé.'**
  String get creatorPublicNotFound;

  /// No description provided for @mediaPlayVideo.
  ///
  /// In fr, this message translates to:
  /// **'Lire la vidéo'**
  String get mediaPlayVideo;

  /// No description provided for @mediaOpenImage.
  ///
  /// In fr, this message translates to:
  /// **'Agrandir l\'image {title}'**
  String mediaOpenImage(String title);

  /// No description provided for @mediaClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer le média'**
  String get mediaClose;

  /// No description provided for @mediaVideoError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de lire cette vidéo.'**
  String get mediaVideoError;

  /// No description provided for @reportAction.
  ///
  /// In fr, this message translates to:
  /// **'Signaler'**
  String get reportAction;

  /// No description provided for @reportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signaler ce contenu'**
  String get reportTitle;

  /// No description provided for @reportReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif'**
  String get reportReason;

  /// No description provided for @reportDetails.
  ///
  /// In fr, this message translates to:
  /// **'Précisions (facultatif)'**
  String get reportDetails;

  /// No description provided for @reportSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le signalement'**
  String get reportSend;

  /// No description provided for @reportSent.
  ///
  /// In fr, this message translates to:
  /// **'Merci, votre signalement a été transmis à la modération.'**
  String get reportSent;

  /// No description provided for @errorAlreadyReported.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà signalé ce contenu.'**
  String get errorAlreadyReported;

  /// No description provided for @errorOwnContent.
  ///
  /// In fr, this message translates to:
  /// **'Vous ne pouvez pas signaler votre propre contenu.'**
  String get errorOwnContent;

  /// No description provided for @settingsMyProfile.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil'**
  String get settingsMyProfile;

  /// No description provided for @commonContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get commonContinue;

  /// No description provided for @briefNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle production'**
  String get briefNewTitle;

  /// No description provided for @briefEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon brief'**
  String get briefEditTitle;

  /// No description provided for @briefExit.
  ///
  /// In fr, this message translates to:
  /// **'Quitter'**
  String get briefExit;

  /// No description provided for @briefDraftSaved.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon enregistré : vous pourrez le reprendre depuis l\'accueil.'**
  String get briefDraftSaved;

  /// No description provided for @briefStepProgress.
  ///
  /// In fr, this message translates to:
  /// **'Question {current} sur {total}'**
  String briefStepProgress(int current, int total);

  /// No description provided for @briefSuggestions.
  ///
  /// In fr, this message translates to:
  /// **'Idées de réponse'**
  String get briefSuggestions;

  /// No description provided for @briefTypeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quel type de production ?'**
  String get briefTypeTitle;

  /// No description provided for @briefTypeHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez dans le catalogue. Ce choix ne pourra plus être modifié pour ce brief.'**
  String get briefTypeHint;

  /// No description provided for @briefTypeEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun type de production n\'est disponible.'**
  String get briefTypeEmpty;

  /// No description provided for @briefObjectiveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quel est l\'objectif ?'**
  String get briefObjectiveTitle;

  /// No description provided for @briefObjectiveHint.
  ///
  /// In fr, this message translates to:
  /// **'Dites ce que cette production doit accomplir.'**
  String get briefObjectiveHint;

  /// No description provided for @fieldBriefObjective.
  ///
  /// In fr, this message translates to:
  /// **'Objectif'**
  String get fieldBriefObjective;

  /// No description provided for @briefObjective1.
  ///
  /// In fr, this message translates to:
  /// **'Lancer un nouveau produit'**
  String get briefObjective1;

  /// No description provided for @briefObjective2.
  ///
  /// In fr, this message translates to:
  /// **'Alimenter nos réseaux sociaux'**
  String get briefObjective2;

  /// No description provided for @briefObjective3.
  ///
  /// In fr, this message translates to:
  /// **'Illustrer une campagne saisonnière'**
  String get briefObjective3;

  /// No description provided for @briefObjective4.
  ///
  /// In fr, this message translates to:
  /// **'Enrichir notre catalogue e-commerce'**
  String get briefObjective4;

  /// No description provided for @briefObjective5.
  ///
  /// In fr, this message translates to:
  /// **'Gagner en notoriété'**
  String get briefObjective5;

  /// No description provided for @briefStyleTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quel style visuel ?'**
  String get briefStyleTitle;

  /// No description provided for @briefStyleHint.
  ///
  /// In fr, this message translates to:
  /// **'Ambiance, références, ton souhaité.'**
  String get briefStyleHint;

  /// No description provided for @fieldBriefStyle.
  ///
  /// In fr, this message translates to:
  /// **'Style'**
  String get fieldBriefStyle;

  /// No description provided for @briefStyle1.
  ///
  /// In fr, this message translates to:
  /// **'Minimaliste et épuré'**
  String get briefStyle1;

  /// No description provided for @briefStyle2.
  ///
  /// In fr, this message translates to:
  /// **'Lifestyle et naturel'**
  String get briefStyle2;

  /// No description provided for @briefStyle3.
  ///
  /// In fr, this message translates to:
  /// **'Luxe et élégant'**
  String get briefStyle3;

  /// No description provided for @briefStyle4.
  ///
  /// In fr, this message translates to:
  /// **'Brut et authentique'**
  String get briefStyle4;

  /// No description provided for @briefStyle5.
  ///
  /// In fr, this message translates to:
  /// **'Coloré et ludique'**
  String get briefStyle5;

  /// No description provided for @briefLocationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Où se déroule la production ?'**
  String get briefLocationTitle;

  /// No description provided for @briefLocationHint.
  ///
  /// In fr, this message translates to:
  /// **'Ville, studio, extérieur… Nous proposons votre localisation habituelle.'**
  String get briefLocationHint;

  /// No description provided for @fieldBriefLocation.
  ///
  /// In fr, this message translates to:
  /// **'Lieu'**
  String get fieldBriefLocation;

  /// No description provided for @briefDatesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quand ?'**
  String get briefDatesTitle;

  /// No description provided for @briefDatesHint.
  ///
  /// In fr, this message translates to:
  /// **'La période souhaitée pour la production. Nous proposons dans deux semaines.'**
  String get briefDatesHint;

  /// No description provided for @briefDatesRange.
  ///
  /// In fr, this message translates to:
  /// **'Du {start} au {end}'**
  String briefDatesRange(String start, String end);

  /// No description provided for @briefDatesPick.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la période'**
  String get briefDatesPick;

  /// No description provided for @briefBudgetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quel budget ?'**
  String get briefBudgetTitle;

  /// No description provided for @briefBudgetHint.
  ///
  /// In fr, this message translates to:
  /// **'Le budget total pour toute l\'équipe. Le palier guide le choix des créateurs.'**
  String get briefBudgetHint;

  /// No description provided for @briefCampaignSize.
  ///
  /// In fr, this message translates to:
  /// **'Taille de la campagne'**
  String get briefCampaignSize;

  /// No description provided for @briefBudgetTier.
  ///
  /// In fr, this message translates to:
  /// **'Palier de tarifs'**
  String get briefBudgetTier;

  /// No description provided for @fieldBudgetAmount.
  ///
  /// In fr, this message translates to:
  /// **'Budget total'**
  String get fieldBudgetAmount;

  /// No description provided for @briefRecapTitle.
  ///
  /// In fr, this message translates to:
  /// **'Récapitulatif'**
  String get briefRecapTitle;

  /// No description provided for @briefRecapType.
  ///
  /// In fr, this message translates to:
  /// **'Production'**
  String get briefRecapType;

  /// No description provided for @briefRecapObjective.
  ///
  /// In fr, this message translates to:
  /// **'Objectif'**
  String get briefRecapObjective;

  /// No description provided for @briefRecapStyle.
  ///
  /// In fr, this message translates to:
  /// **'Style'**
  String get briefRecapStyle;

  /// No description provided for @briefRecapLocation.
  ///
  /// In fr, this message translates to:
  /// **'Lieu'**
  String get briefRecapLocation;

  /// No description provided for @briefRecapDates.
  ///
  /// In fr, this message translates to:
  /// **'Dates'**
  String get briefRecapDates;

  /// No description provided for @briefRecapTier.
  ///
  /// In fr, this message translates to:
  /// **'Palier'**
  String get briefRecapTier;

  /// No description provided for @briefRecapSize.
  ///
  /// In fr, this message translates to:
  /// **'Taille'**
  String get briefRecapSize;

  /// No description provided for @briefRecapBudget.
  ///
  /// In fr, this message translates to:
  /// **'Budget'**
  String get briefRecapBudget;

  /// No description provided for @briefRecapEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get briefRecapEdit;

  /// No description provided for @briefModeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Comment composer l\'équipe ?'**
  String get briefModeTitle;

  /// No description provided for @briefModeBuildHint.
  ///
  /// In fr, this message translates to:
  /// **'Vous choisissez chaque créateur.'**
  String get briefModeBuildHint;

  /// No description provided for @briefModeSuggestHint.
  ///
  /// In fr, this message translates to:
  /// **'Nous proposons des équipes, une par palier.'**
  String get briefModeSuggestHint;

  /// No description provided for @briefModeCuratedHint.
  ///
  /// In fr, this message translates to:
  /// **'Notre équipe prépare une proposition sur mesure.'**
  String get briefModeCuratedHint;

  /// No description provided for @briefSubmitSuggest.
  ///
  /// In fr, this message translates to:
  /// **'Voir les propositions'**
  String get briefSubmitSuggest;

  /// No description provided for @briefSubmitBuild.
  ///
  /// In fr, this message translates to:
  /// **'Construire mon équipe'**
  String get briefSubmitBuild;

  /// No description provided for @briefSubmitCurated.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le brief'**
  String get briefSubmitCurated;

  /// No description provided for @briefFixTitle.
  ///
  /// In fr, this message translates to:
  /// **'À corriger avant de continuer'**
  String get briefFixTitle;

  /// No description provided for @briefFixAction.
  ///
  /// In fr, this message translates to:
  /// **'Corriger'**
  String get briefFixAction;

  /// No description provided for @briefViolationDatesInconsistent.
  ///
  /// In fr, this message translates to:
  /// **'La date de fin doit suivre la date de début.'**
  String get briefViolationDatesInconsistent;

  /// No description provided for @briefViolationDateInPast.
  ///
  /// In fr, this message translates to:
  /// **'La date de début ne peut pas être dans le passé.'**
  String get briefViolationDateInPast;

  /// No description provided for @briefViolationBudgetTooLow.
  ///
  /// In fr, this message translates to:
  /// **'Budget trop bas pour ce type de production et ce palier. Augmentez-le ou choisissez un palier plus économique.'**
  String get briefViolationBudgetTooLow;

  /// No description provided for @briefViolationBudgetTooHigh.
  ///
  /// In fr, this message translates to:
  /// **'Budget trop élevé pour cette taille de campagne : choisissez une taille supérieure.'**
  String get briefViolationBudgetTooHigh;

  /// No description provided for @briefViolationModeNotAllowed.
  ///
  /// In fr, this message translates to:
  /// **'Ce mode de réservation n\'est pas disponible pour ce type de production.'**
  String get briefViolationModeNotAllowed;

  /// No description provided for @briefViolationSizeNotApplicable.
  ///
  /// In fr, this message translates to:
  /// **'La taille de campagne ne s\'applique pas à ce type de production.'**
  String get briefViolationSizeNotApplicable;

  /// No description provided for @briefViolationTypeUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Ce type de production n\'est plus disponible.'**
  String get briefViolationTypeUnavailable;

  /// No description provided for @briefStatusDraft.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon'**
  String get briefStatusDraft;

  /// No description provided for @briefStatusSubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé'**
  String get briefStatusSubmitted;

  /// No description provided for @briefStatusMatched.
  ///
  /// In fr, this message translates to:
  /// **'Propositions prêtes'**
  String get briefStatusMatched;

  /// No description provided for @briefStatusBooked.
  ///
  /// In fr, this message translates to:
  /// **'Réservé'**
  String get briefStatusBooked;

  /// No description provided for @briefStatusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get briefStatusCancelled;

  /// No description provided for @briefStatusUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Statut inconnu'**
  String get briefStatusUnknown;

  /// No description provided for @errorBriefInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Le brief contient des réponses à corriger.'**
  String get errorBriefInvalid;

  /// No description provided for @errorBriefNotEditable.
  ///
  /// In fr, this message translates to:
  /// **'Ce brief n\'est plus modifiable.'**
  String get errorBriefNotEditable;

  /// No description provided for @errorBriefNotReady.
  ///
  /// In fr, this message translates to:
  /// **'Ce brief n\'est pas prêt pour cette action.'**
  String get errorBriefNotReady;

  /// No description provided for @errorBookingModeMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Ce brief utilise un autre mode de réservation.'**
  String get errorBookingModeMismatch;

  /// No description provided for @errorProposalAlreadySelected.
  ///
  /// In fr, this message translates to:
  /// **'Une proposition a déjà été choisie pour ce brief.'**
  String get errorProposalAlreadySelected;

  /// No description provided for @errorProposalNotSelected.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez d\'abord cette proposition.'**
  String get errorProposalNotSelected;

  /// No description provided for @errorCreatorNotPayable.
  ///
  /// In fr, this message translates to:
  /// **'Un créateur de cette équipe n\'a pas terminé la configuration de ses paiements : il ne peut pas être invité.'**
  String get errorCreatorNotPayable;

  /// No description provided for @errorCampaignTeamUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de composer l\'équipe de cette campagne pour le moment.'**
  String get errorCampaignTeamUnavailable;

  /// No description provided for @errorTeamSize.
  ///
  /// In fr, this message translates to:
  /// **'Une équipe compte de 1 à 8 créateurs.'**
  String get errorTeamSize;

  /// No description provided for @errorDuplicateMember.
  ///
  /// In fr, this message translates to:
  /// **'Ce créateur est déjà dans l\'équipe pour ce rôle.'**
  String get errorDuplicateMember;

  /// No description provided for @errorRoleNotOffered.
  ///
  /// In fr, this message translates to:
  /// **'Ce créateur ne propose pas ce rôle.'**
  String get errorRoleNotOffered;

  /// No description provided for @errorCreatorUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Ce créateur n\'est pas disponible ou pas encore validé.'**
  String get errorCreatorUnavailable;

  /// No description provided for @errorTeamInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Cette équipe ne peut pas être enregistrée telle quelle.'**
  String get errorTeamInvalid;

  /// No description provided for @errorOperationInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Cette opération est déjà en cours : patientez un instant puis réessayez.'**
  String get errorOperationInProgress;

  /// No description provided for @proposalsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Propositions'**
  String get proposalsTitle;

  /// No description provided for @proposalsBudget.
  ///
  /// In fr, this message translates to:
  /// **'Votre budget : {budget}'**
  String proposalsBudget(String budget);

  /// No description provided for @proposalsAlreadyBooked.
  ///
  /// In fr, this message translates to:
  /// **'Une proposition a été choisie : la réservation est créée.'**
  String get proposalsAlreadyBooked;

  /// No description provided for @proposalsEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune équipe ne tient dans votre budget et vos dates'**
  String get proposalsEmptyTitle;

  /// No description provided for @proposalsEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Pas assez de créateurs validés, disponibles et prêts à être payés pour ce brief. Créez un brief avec un budget ou des dates plus larges.'**
  String get proposalsEmptyHint;

  /// No description provided for @proposalsEmptyCurated.
  ///
  /// In fr, this message translates to:
  /// **'Votre proposition sur mesure est en préparation'**
  String get proposalsEmptyCurated;

  /// No description provided for @proposalsEmptyCuratedHint.
  ///
  /// In fr, this message translates to:
  /// **'Notre équipe sélectionne les créateurs de votre brief. Revenez ici pour la découvrir.'**
  String get proposalsEmptyCuratedHint;

  /// No description provided for @proposalsRefresh.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get proposalsRefresh;

  /// No description provided for @proposalChosen.
  ///
  /// In fr, this message translates to:
  /// **'Choisie'**
  String get proposalChosen;

  /// No description provided for @proposalRejected.
  ///
  /// In fr, this message translates to:
  /// **'Non retenue'**
  String get proposalRejected;

  /// No description provided for @proposalTier.
  ///
  /// In fr, this message translates to:
  /// **'Palier'**
  String get proposalTier;

  /// No description provided for @proposalTotal.
  ///
  /// In fr, this message translates to:
  /// **'Prix total'**
  String get proposalTotal;

  /// No description provided for @proposalDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get proposalDescription;

  /// No description provided for @proposalTeam.
  ///
  /// In fr, this message translates to:
  /// **'Équipe'**
  String get proposalTeam;

  /// No description provided for @proposalDeliverables.
  ///
  /// In fr, this message translates to:
  /// **'Livrables'**
  String get proposalDeliverables;

  /// No description provided for @proposalChoose.
  ///
  /// In fr, this message translates to:
  /// **'Choisir cette équipe'**
  String get proposalChoose;

  /// No description provided for @proposalChooseCampaign.
  ///
  /// In fr, this message translates to:
  /// **'Choisir cette proposition'**
  String get proposalChooseCampaign;

  /// No description provided for @proposalConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer ce choix ?'**
  String get proposalConfirmTitle;

  /// No description provided for @proposalConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Les créateurs seront invités et pourront accepter ou refuser. Aucun paiement n\'est demandé maintenant : il s\'ouvre quand tous ont accepté.'**
  String get proposalConfirmBody;

  /// No description provided for @proposalConfirmTotal.
  ///
  /// In fr, this message translates to:
  /// **'Prix total : {total}'**
  String proposalConfirmTotal(String total);

  /// No description provided for @proposalConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get proposalConfirm;

  /// No description provided for @buildTitle.
  ///
  /// In fr, this message translates to:
  /// **'Construire mon équipe'**
  String get buildTitle;

  /// No description provided for @buildBasket.
  ///
  /// In fr, this message translates to:
  /// **'Mon équipe'**
  String get buildBasket;

  /// No description provided for @buildBasketEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez des créateurs depuis la liste.'**
  String get buildBasketEmpty;

  /// No description provided for @buildBudget.
  ///
  /// In fr, this message translates to:
  /// **'Budget'**
  String get buildBudget;

  /// No description provided for @buildTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total'**
  String get buildTotal;

  /// No description provided for @buildRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Reste du budget'**
  String get buildRemaining;

  /// No description provided for @buildWithin.
  ///
  /// In fr, this message translates to:
  /// **'Dans le budget'**
  String get buildWithin;

  /// No description provided for @buildOver.
  ///
  /// In fr, this message translates to:
  /// **'Budget dépassé'**
  String get buildOver;

  /// No description provided for @buildSyncing.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour du total…'**
  String get buildSyncing;

  /// No description provided for @buildAdded.
  ///
  /// In fr, this message translates to:
  /// **'Dans l\'équipe'**
  String get buildAdded;

  /// No description provided for @buildAddNamed.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter {name}'**
  String buildAddNamed(String name);

  /// No description provided for @buildRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer {name}'**
  String buildRemove(String name);

  /// No description provided for @buildRolePick.
  ///
  /// In fr, this message translates to:
  /// **'Pour quel rôle ?'**
  String get buildRolePick;

  /// No description provided for @buildFull.
  ///
  /// In fr, this message translates to:
  /// **'Équipe complète : 8 créateurs au maximum.'**
  String get buildFull;

  /// No description provided for @buildValidate.
  ///
  /// In fr, this message translates to:
  /// **'Valider mon équipe'**
  String get buildValidate;

  /// No description provided for @buildBasketSummary.
  ///
  /// In fr, this message translates to:
  /// **'Équipe ({count}) · {total}'**
  String buildBasketSummary(int count, String total);

  /// No description provided for @buildOpenBasket.
  ///
  /// In fr, this message translates to:
  /// **'Voir l\'équipe'**
  String get buildOpenBasket;

  /// No description provided for @bookingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Réservation'**
  String get bookingTitle;

  /// No description provided for @bookingTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total'**
  String get bookingTotal;

  /// No description provided for @bookingTeam.
  ///
  /// In fr, this message translates to:
  /// **'Équipe'**
  String get bookingTeam;

  /// No description provided for @bookingAnswerBefore.
  ///
  /// In fr, this message translates to:
  /// **'Réponse avant le {date}'**
  String bookingAnswerBefore(String date);

  /// No description provided for @bookingStatusPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente des créatifs'**
  String get bookingStatusPending;

  /// No description provided for @bookingStatusConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Confirmé'**
  String get bookingStatusConfirmed;

  /// No description provided for @bookingStatusInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En production'**
  String get bookingStatusInProgress;

  /// No description provided for @bookingStatusDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livré'**
  String get bookingStatusDelivered;

  /// No description provided for @bookingStatusCompleted.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get bookingStatusCompleted;

  /// No description provided for @bookingStatusDisputed.
  ///
  /// In fr, this message translates to:
  /// **'En litige'**
  String get bookingStatusDisputed;

  /// No description provided for @bookingStatusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get bookingStatusCancelled;

  /// No description provided for @bookingStatusUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Statut inconnu'**
  String get bookingStatusUnknown;

  /// No description provided for @inviteStatusInvited.
  ///
  /// In fr, this message translates to:
  /// **'Invité'**
  String get inviteStatusInvited;

  /// No description provided for @inviteStatusAccepted.
  ///
  /// In fr, this message translates to:
  /// **'A accepté'**
  String get inviteStatusAccepted;

  /// No description provided for @inviteStatusDeclined.
  ///
  /// In fr, this message translates to:
  /// **'A refusé'**
  String get inviteStatusDeclined;

  /// No description provided for @inviteStatusExpired.
  ///
  /// In fr, this message translates to:
  /// **'Expirée'**
  String get inviteStatusExpired;

  /// No description provided for @inviteStatusUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Inconnu'**
  String get inviteStatusUnknown;

  /// No description provided for @brandHomeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes productions'**
  String get brandHomeTitle;

  /// No description provided for @brandHomeNewProduction.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle production'**
  String get brandHomeNewProduction;

  /// No description provided for @brandHomeEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune production pour le moment'**
  String get brandHomeEmpty;

  /// No description provided for @brandHomeEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Créez votre premier brief : cinq questions, moins de deux minutes.'**
  String get brandHomeEmptyHint;

  /// No description provided for @brandHomeUntitledProduction.
  ///
  /// In fr, this message translates to:
  /// **'Production'**
  String get brandHomeUntitledProduction;

  /// No description provided for @brandHomeResume.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre'**
  String get brandHomeResume;

  /// No description provided for @brandHomeSeeProposals.
  ///
  /// In fr, this message translates to:
  /// **'Voir les propositions'**
  String get brandHomeSeeProposals;

  /// No description provided for @brandHomeOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir'**
  String get brandHomeOpen;

  /// No description provided for @brandHomeLoadMore.
  ///
  /// In fr, this message translates to:
  /// **'Voir plus'**
  String get brandHomeLoadMore;

  /// No description provided for @catalogStartBrief.
  ///
  /// In fr, this message translates to:
  /// **'Créer un brief avec ce type'**
  String get catalogStartBrief;

  /// No description provided for @navBookings.
  ///
  /// In fr, this message translates to:
  /// **'Réservations'**
  String get navBookings;

  /// No description provided for @navMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get navMessages;

  /// No description provided for @navMissions.
  ///
  /// In fr, this message translates to:
  /// **'Missions'**
  String get navMissions;

  /// No description provided for @bookingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes réservations'**
  String get bookingsTitle;

  /// No description provided for @missionsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes missions'**
  String get missionsTitle;

  /// No description provided for @bookingsFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get bookingsFilterAll;

  /// No description provided for @bookingsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune réservation'**
  String get bookingsEmpty;

  /// No description provided for @bookingsEmptyBrand.
  ///
  /// In fr, this message translates to:
  /// **'Vos réservations apparaîtront ici dès que vous aurez choisi une équipe.'**
  String get bookingsEmptyBrand;

  /// No description provided for @bookingsEmptyCreator.
  ///
  /// In fr, this message translates to:
  /// **'Vos missions apparaîtront ici quand une marque vous invitera.'**
  String get bookingsEmptyCreator;

  /// No description provided for @bookingsEmptyFiltered.
  ///
  /// In fr, this message translates to:
  /// **'Aucune réservation avec ce statut.'**
  String get bookingsEmptyFiltered;

  /// No description provided for @brandHomeBrowseCatalog.
  ///
  /// In fr, this message translates to:
  /// **'Parcourir le catalogue'**
  String get brandHomeBrowseCatalog;

  /// No description provided for @bookingCreatedOn.
  ///
  /// In fr, this message translates to:
  /// **'Créée le {date}'**
  String bookingCreatedOn(String date);

  /// No description provided for @bookingShootOn.
  ///
  /// In fr, this message translates to:
  /// **'Prestation le {date}'**
  String bookingShootOn(String date);

  /// No description provided for @bookingMemberCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 créateur} other{{count} créateurs}}'**
  String bookingMemberCount(int count);

  /// No description provided for @bookingPlatformFee.
  ///
  /// In fr, this message translates to:
  /// **'Frais de plateforme : {amount}'**
  String bookingPlatformFee(String amount);

  /// No description provided for @bookingMemberYou.
  ///
  /// In fr, this message translates to:
  /// **'{name} (vous)'**
  String bookingMemberYou(String name);

  /// No description provided for @bookingMemberReplaced.
  ///
  /// In fr, this message translates to:
  /// **'remplacé'**
  String get bookingMemberReplaced;

  /// No description provided for @bookingOpenChat.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir la discussion'**
  String get bookingOpenChat;

  /// No description provided for @bookingHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get bookingHistory;

  /// No description provided for @bookingHistoryEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun changement de statut pour l\'instant.'**
  String get bookingHistoryEmpty;

  /// No description provided for @bookingHistoryChange.
  ///
  /// In fr, this message translates to:
  /// **'{from} → {to}'**
  String bookingHistoryChange(String from, String to);

  /// No description provided for @bookingCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la réservation'**
  String get bookingCancel;

  /// No description provided for @bookingCancelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler cette réservation ?'**
  String get bookingCancelTitle;

  /// No description provided for @bookingCancelBody.
  ///
  /// In fr, this message translates to:
  /// **'Les invitations en attente seront annulées. Cette action est définitive.'**
  String get bookingCancelBody;

  /// No description provided for @bookingCancelReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif (facultatif)'**
  String get bookingCancelReason;

  /// No description provided for @bookingCancelKeep.
  ///
  /// In fr, this message translates to:
  /// **'Conserver'**
  String get bookingCancelKeep;

  /// No description provided for @bookingCancelConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Oui, annuler'**
  String get bookingCancelConfirm;

  /// No description provided for @bookingNotePendingBrand.
  ///
  /// In fr, this message translates to:
  /// **'Certains rôles ne sont pas encore pourvus : un remplaçant est recherché.'**
  String get bookingNotePendingBrand;

  /// No description provided for @bookingNoteWaiting.
  ///
  /// In fr, this message translates to:
  /// **'En attente de la réponse des créateurs invités.'**
  String get bookingNoteWaiting;

  /// No description provided for @bookingNoteAllAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Tous les créateurs ont accepté. Vous pouvez maintenant payer : les fonds restent en séquestre jusqu\'à la validation de la livraison.'**
  String get bookingNoteAllAccepted;

  /// No description provided for @bookingNotePendingCreator.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà répondu à cette invitation.'**
  String get bookingNotePendingCreator;

  /// No description provided for @bookingNoteConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Réservation confirmée : la discussion est ouverte.'**
  String get bookingNoteConfirmed;

  /// No description provided for @bookingNoteCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Cette réservation a été annulée.'**
  String get bookingNoteCancelled;

  /// No description provided for @bookingNoteDisputed.
  ///
  /// In fr, this message translates to:
  /// **'Un litige est en cours sur cette réservation.'**
  String get bookingNoteDisputed;

  /// No description provided for @invitationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Invitations'**
  String get invitationsTitle;

  /// No description provided for @invitationsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune invitation en attente'**
  String get invitationsEmpty;

  /// No description provided for @invitationsEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Vous serez prévenu quand une marque vous invitera.'**
  String get invitationsEmptyHint;

  /// No description provided for @invitationsPending.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 invitation en attente} other{{count} invitations en attente}}'**
  String invitationsPending(int count);

  /// No description provided for @invitationsSeeAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir mes invitations'**
  String get invitationsSeeAll;

  /// No description provided for @invitationReceived.
  ///
  /// In fr, this message translates to:
  /// **'Invitation reçue'**
  String get invitationReceived;

  /// No description provided for @invitationAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get invitationAccept;

  /// No description provided for @invitationDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get invitationDecline;

  /// No description provided for @invitationAcceptTitle.
  ///
  /// In fr, this message translates to:
  /// **'Accepter l\'invitation ?'**
  String get invitationAcceptTitle;

  /// No description provided for @invitationAcceptBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous vous engagez à intervenir comme {role}. La marque en sera informée.'**
  String invitationAcceptBody(String role);

  /// No description provided for @invitationDeclineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refuser l\'invitation ?'**
  String get invitationDeclineTitle;

  /// No description provided for @invitationDeclineBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous renoncez à intervenir comme {role}. Un autre créateur sera recherché pour cette place.'**
  String invitationDeclineBody(String role);

  /// No description provided for @chatListTitle.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get chatListTitle;

  /// No description provided for @chatListEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune conversation'**
  String get chatListEmpty;

  /// No description provided for @chatListEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'La discussion s\'ouvre quand une réservation est confirmée.'**
  String get chatListEmptyHint;

  /// No description provided for @chatTitle.
  ///
  /// In fr, this message translates to:
  /// **'Discussion'**
  String get chatTitle;

  /// No description provided for @chatTitleBooking.
  ///
  /// In fr, this message translates to:
  /// **'Réservation'**
  String get chatTitleBooking;

  /// No description provided for @chatTitleCampaign.
  ///
  /// In fr, this message translates to:
  /// **'Campagne'**
  String get chatTitleCampaign;

  /// No description provided for @chatNoMessageYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message pour l\'instant'**
  String get chatNoMessageYet;

  /// No description provided for @chatUnreadCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 message non lu} other{{count} messages non lus}}'**
  String chatUnreadCount(int count);

  /// No description provided for @chatEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message'**
  String get chatEmpty;

  /// No description provided for @chatEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Écrivez le premier message.'**
  String get chatEmptyHint;

  /// No description provided for @chatMessageHint.
  ///
  /// In fr, this message translates to:
  /// **'Votre message'**
  String get chatMessageHint;

  /// No description provided for @chatSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get chatSend;

  /// No description provided for @chatSending.
  ///
  /// In fr, this message translates to:
  /// **'Envoi en cours…'**
  String get chatSending;

  /// No description provided for @chatAttach.
  ///
  /// In fr, this message translates to:
  /// **'Joindre un fichier'**
  String get chatAttach;

  /// No description provided for @chatAttachment.
  ///
  /// In fr, this message translates to:
  /// **'Pièce jointe'**
  String get chatAttachment;

  /// No description provided for @chatAttachmentOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir la pièce jointe'**
  String get chatAttachmentOpen;

  /// No description provided for @chatAttachmentScanning.
  ///
  /// In fr, this message translates to:
  /// **'Analyse du fichier en cours…'**
  String get chatAttachmentScanning;

  /// No description provided for @chatAttachmentBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Fichier bloqué par l\'analyse de sécurité'**
  String get chatAttachmentBlocked;

  /// No description provided for @chatMessageRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Message retiré par la modération'**
  String get chatMessageRemoved;

  /// No description provided for @chatRead.
  ///
  /// In fr, this message translates to:
  /// **'Lu'**
  String get chatRead;

  /// No description provided for @chatReportMessage.
  ///
  /// In fr, this message translates to:
  /// **'Signaler ce message'**
  String get chatReportMessage;

  /// No description provided for @chatDiscard.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get chatDiscard;

  /// No description provided for @chatLoadOlder.
  ///
  /// In fr, this message translates to:
  /// **'Voir les messages précédents'**
  String get chatLoadOlder;

  /// No description provided for @chatConnecting.
  ///
  /// In fr, this message translates to:
  /// **'Connexion en cours…'**
  String get chatConnecting;

  /// No description provided for @chatOffline.
  ///
  /// In fr, this message translates to:
  /// **'Hors connexion : reconnexion en cours. Les messages manqués seront rechargés.'**
  String get chatOffline;

  /// No description provided for @chatNotAvailable.
  ///
  /// In fr, this message translates to:
  /// **'La discussion n\'est pas encore ouverte pour cette réservation.'**
  String get chatNotAvailable;

  /// No description provided for @notificationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification'**
  String get notificationsEmpty;

  /// No description provided for @notificationsEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Les invitations, messages et mises à jour de vos réservations apparaissent ici.'**
  String get notificationsEmptyHint;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In fr, this message translates to:
  /// **'Tout marquer comme lu'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsBellUnread.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Notifications, 1 non lue} other{Notifications, {count} non lues}}'**
  String notificationsBellUnread(int count);

  /// No description provided for @notificationUnread.
  ///
  /// In fr, this message translates to:
  /// **'Non lue'**
  String get notificationUnread;

  /// No description provided for @notificationUntitled.
  ///
  /// In fr, this message translates to:
  /// **'Notification'**
  String get notificationUntitled;

  /// No description provided for @errorInviteExpired.
  ///
  /// In fr, this message translates to:
  /// **'Cette invitation a expiré.'**
  String get errorInviteExpired;

  /// No description provided for @errorBookingNotPending.
  ///
  /// In fr, this message translates to:
  /// **'Cette réservation n\'attend plus de réponse.'**
  String get errorBookingNotPending;

  /// No description provided for @errorFileNotScanned.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier est en cours d\'analyse ; réessayez dans un instant.'**
  String get errorFileNotScanned;

  /// No description provided for @errorFileRejected.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier a été refusé par l\'analyse de sécurité.'**
  String get errorFileRejected;

  /// No description provided for @payTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paiement sécurisé'**
  String get payTitle;

  /// No description provided for @payEscrowExplain.
  ///
  /// In fr, this message translates to:
  /// **'Votre paiement est placé en séquestre : les créateurs ne sont payés qu\'après validation de la livraison.'**
  String get payEscrowExplain;

  /// No description provided for @payAction.
  ///
  /// In fr, this message translates to:
  /// **'Payer {total}'**
  String payAction(String total);

  /// No description provided for @payActionNoAmount.
  ///
  /// In fr, this message translates to:
  /// **'Payer en séquestre'**
  String get payActionNoAmount;

  /// No description provided for @payResume.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre le paiement'**
  String get payResume;

  /// No description provided for @payRecheck.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier le paiement'**
  String get payRecheck;

  /// No description provided for @payConfirming.
  ///
  /// In fr, this message translates to:
  /// **'Paiement en cours de confirmation…'**
  String get payConfirming;

  /// No description provided for @payCanceled.
  ///
  /// In fr, this message translates to:
  /// **'Paiement annulé. Aucun montant n\'a été débité.'**
  String get payCanceled;

  /// No description provided for @payFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement a échoué. Vous pouvez réessayer.'**
  String get payFailed;

  /// No description provided for @payTimedOut.
  ///
  /// In fr, this message translates to:
  /// **'La confirmation prend plus de temps que prévu. Vérifiez à nouveau dans un instant : ne payez pas une seconde fois.'**
  String get payTimedOut;

  /// No description provided for @payUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement n\'est pas disponible sur le web. Payez depuis l\'application mobile.'**
  String get payUnsupported;

  /// No description provided for @payConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le paiement'**
  String get payConfirmTitle;

  /// No description provided for @payConfirmAmount.
  ///
  /// In fr, this message translates to:
  /// **'Total : {total}'**
  String payConfirmAmount(String total);

  /// No description provided for @payConfirmFee.
  ///
  /// In fr, this message translates to:
  /// **'Dont frais de service : {fee}'**
  String payConfirmFee(String fee);

  /// No description provided for @payConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Les fonds sont conservés en séquestre et libérés aux créateurs après la validation de la livraison.'**
  String get payConfirmBody;

  /// No description provided for @payConfirmAction.
  ///
  /// In fr, this message translates to:
  /// **'Payer'**
  String get payConfirmAction;

  /// No description provided for @paymentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get paymentTitle;

  /// No description provided for @paymentAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant payé'**
  String get paymentAmount;

  /// No description provided for @paymentFee.
  ///
  /// In fr, this message translates to:
  /// **'Frais de service'**
  String get paymentFee;

  /// No description provided for @paymentEscrowBalance.
  ///
  /// In fr, this message translates to:
  /// **'Solde en séquestre'**
  String get paymentEscrowBalance;

  /// No description provided for @paymentPaidOn.
  ///
  /// In fr, this message translates to:
  /// **'Payé le'**
  String get paymentPaidOn;

  /// No description provided for @paymentShares.
  ///
  /// In fr, this message translates to:
  /// **'Parts des créateurs'**
  String get paymentShares;

  /// No description provided for @paymentYourShare.
  ///
  /// In fr, this message translates to:
  /// **'Votre part'**
  String get paymentYourShare;

  /// No description provided for @paymentReleasedOn.
  ///
  /// In fr, this message translates to:
  /// **'Libérée le {date}'**
  String paymentReleasedOn(String date);

  /// No description provided for @paymentRefunds.
  ///
  /// In fr, this message translates to:
  /// **'Remboursements'**
  String get paymentRefunds;

  /// No description provided for @paymentStatusPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get paymentStatusPending;

  /// No description provided for @paymentStatusEscrowed.
  ///
  /// In fr, this message translates to:
  /// **'En séquestre'**
  String get paymentStatusEscrowed;

  /// No description provided for @paymentStatusPartiallyReleased.
  ///
  /// In fr, this message translates to:
  /// **'Partiellement libéré'**
  String get paymentStatusPartiallyReleased;

  /// No description provided for @paymentStatusReleased.
  ///
  /// In fr, this message translates to:
  /// **'Libéré'**
  String get paymentStatusReleased;

  /// No description provided for @paymentStatusRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Remboursé'**
  String get paymentStatusRefunded;

  /// No description provided for @paymentStatusFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échoué'**
  String get paymentStatusFailed;

  /// No description provided for @paymentStatusUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Statut inconnu'**
  String get paymentStatusUnknown;

  /// No description provided for @splitStatusPending.
  ///
  /// In fr, this message translates to:
  /// **'En séquestre'**
  String get splitStatusPending;

  /// No description provided for @splitStatusReleased.
  ///
  /// In fr, this message translates to:
  /// **'Libérée'**
  String get splitStatusReleased;

  /// No description provided for @splitStatusRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Remboursée'**
  String get splitStatusRefunded;

  /// No description provided for @refundStatusPending.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get refundStatusPending;

  /// No description provided for @refundStatusSucceeded.
  ///
  /// In fr, this message translates to:
  /// **'Effectué'**
  String get refundStatusSucceeded;

  /// No description provided for @refundStatusFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échoué'**
  String get refundStatusFailed;

  /// No description provided for @payoutTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte de paiement'**
  String get payoutTitle;

  /// No description provided for @payoutHeadline.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir vos paiements'**
  String get payoutHeadline;

  /// No description provided for @payoutReadyBody.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte est prêt : vos gains peuvent être versés.'**
  String get payoutReadyBody;

  /// No description provided for @payoutNotReadyBody.
  ///
  /// In fr, this message translates to:
  /// **'Configurez votre compte de paiement pour être invité sur des productions et recevoir vos gains.'**
  String get payoutNotReadyBody;

  /// No description provided for @payoutCheckDetails.
  ///
  /// In fr, this message translates to:
  /// **'Informations transmises'**
  String get payoutCheckDetails;

  /// No description provided for @payoutCheckCharges.
  ///
  /// In fr, this message translates to:
  /// **'Compte vérifié'**
  String get payoutCheckCharges;

  /// No description provided for @payoutCheckPayouts.
  ///
  /// In fr, this message translates to:
  /// **'Versements activés'**
  String get payoutCheckPayouts;

  /// No description provided for @payoutStart.
  ///
  /// In fr, this message translates to:
  /// **'Configurer mon compte'**
  String get payoutStart;

  /// No description provided for @payoutContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer la configuration'**
  String get payoutContinue;

  /// No description provided for @payoutRefresh.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get payoutRefresh;

  /// No description provided for @payoutOpened.
  ///
  /// In fr, this message translates to:
  /// **'La page de configuration s\'est ouverte. Revenez ici ensuite pour actualiser l\'état.'**
  String get payoutOpened;

  /// No description provided for @payoutStatusNotStarted.
  ///
  /// In fr, this message translates to:
  /// **'Non configuré'**
  String get payoutStatusNotStarted;

  /// No description provided for @payoutStatusPending.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get payoutStatusPending;

  /// No description provided for @payoutStatusComplete.
  ///
  /// In fr, this message translates to:
  /// **'Actif'**
  String get payoutStatusComplete;

  /// No description provided for @payoutStatusRestricted.
  ///
  /// In fr, this message translates to:
  /// **'Restreint'**
  String get payoutStatusRestricted;

  /// No description provided for @payoutBannerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte de paiement à configurer'**
  String get payoutBannerTitle;

  /// No description provided for @payoutBannerBody.
  ///
  /// In fr, this message translates to:
  /// **'Sans compte de paiement actif, vous ne pouvez pas être invité ni payé.'**
  String get payoutBannerBody;

  /// No description provided for @payoutBannerAction.
  ///
  /// In fr, this message translates to:
  /// **'Configurer'**
  String get payoutBannerAction;

  /// No description provided for @errorPaymentAlreadyProcessed.
  ///
  /// In fr, this message translates to:
  /// **'Ce paiement a déjà été effectué.'**
  String get errorPaymentAlreadyProcessed;

  /// No description provided for @errorBookingNotReadyForPayment.
  ///
  /// In fr, this message translates to:
  /// **'Tous les créateurs doivent avoir accepté avant de payer.'**
  String get errorBookingNotReadyForPayment;

  /// No description provided for @errorPaymentsNotConfigured.
  ///
  /// In fr, this message translates to:
  /// **'Les paiements ne sont pas encore configurés. Réessayez plus tard.'**
  String get errorPaymentsNotConfigured;

  /// No description provided for @errorPaymentProviderUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Le service de paiement est momentanément indisponible. Réessayez dans un instant.'**
  String get errorPaymentProviderUnavailable;

  /// No description provided for @errorPaymentRejected.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement a été refusé. Vérifiez votre moyen de paiement.'**
  String get errorPaymentRejected;

  /// No description provided for @errorPayoutAccountNotReady.
  ///
  /// In fr, this message translates to:
  /// **'Le compte de paiement d\'un créateur n\'est pas prêt.'**
  String get errorPayoutAccountNotReady;

  /// No description provided for @errorNoPayment.
  ///
  /// In fr, this message translates to:
  /// **'Aucun paiement n\'existe pour cette réservation.'**
  String get errorNoPayment;

  /// No description provided for @errorFundsFrozen.
  ///
  /// In fr, this message translates to:
  /// **'Les fonds sont gelés pendant le litige.'**
  String get errorFundsFrozen;

  /// No description provided for @deliveryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Livraisons'**
  String get deliveryTitle;

  /// No description provided for @deliveryNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune livraison pour l\'instant.'**
  String get deliveryNone;

  /// No description provided for @deliveryStatusPending.
  ///
  /// In fr, this message translates to:
  /// **'À livrer'**
  String get deliveryStatusPending;

  /// No description provided for @deliveryStatusUnderReview.
  ///
  /// In fr, this message translates to:
  /// **'En relecture'**
  String get deliveryStatusUnderReview;

  /// No description provided for @deliveryStatusApproved.
  ///
  /// In fr, this message translates to:
  /// **'Approuvée'**
  String get deliveryStatusApproved;

  /// No description provided for @deliveryStatusRevision.
  ///
  /// In fr, this message translates to:
  /// **'Révision demandée'**
  String get deliveryStatusRevision;

  /// No description provided for @deliveryStatusUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Statut inconnu'**
  String get deliveryStatusUnknown;

  /// No description provided for @deliverableDraft.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon'**
  String get deliverableDraft;

  /// No description provided for @deliverableFinal.
  ///
  /// In fr, this message translates to:
  /// **'Final'**
  String get deliverableFinal;

  /// No description provided for @deliverableRaw.
  ///
  /// In fr, this message translates to:
  /// **'Brut'**
  String get deliverableRaw;

  /// No description provided for @deliverableUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Fichier'**
  String get deliverableUnknown;

  /// No description provided for @deliverySummaryBrand.
  ///
  /// In fr, this message translates to:
  /// **'{approved} sur {total} livraisons approuvées'**
  String deliverySummaryBrand(int approved, int total);

  /// No description provided for @deliverySummaryToReview.
  ///
  /// In fr, this message translates to:
  /// **'{count} à relire'**
  String deliverySummaryToReview(int count);

  /// No description provided for @deliveryViewAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir les livraisons'**
  String get deliveryViewAll;

  /// No description provided for @deliverySubmittedOn.
  ///
  /// In fr, this message translates to:
  /// **'Livrée le {date}'**
  String deliverySubmittedOn(String date);

  /// No description provided for @deliveryRevisionCount.
  ///
  /// In fr, this message translates to:
  /// **'Révisions utilisées : {used} sur {max}'**
  String deliveryRevisionCount(int used, int max);

  /// No description provided for @deliveryYourComment.
  ///
  /// In fr, this message translates to:
  /// **'Votre demande : {comment}'**
  String deliveryYourComment(String comment);

  /// No description provided for @deliveryNoVisibleFile.
  ///
  /// In fr, this message translates to:
  /// **'Aucun fichier visible pour l\'instant.'**
  String get deliveryNoVisibleFile;

  /// No description provided for @deliveryWaitingCreator.
  ///
  /// In fr, this message translates to:
  /// **'En attente de la livraison du créateur.'**
  String get deliveryWaitingCreator;

  /// No description provided for @deliveryScanPending.
  ///
  /// In fr, this message translates to:
  /// **'Les fichiers sont en cours d\'analyse : l\'approbation sera possible dès qu\'ils seront sains.'**
  String get deliveryScanPending;

  /// No description provided for @deliveryRevisionLimit.
  ///
  /// In fr, this message translates to:
  /// **'Plafond de révisions atteint : approuvez, négociez avec le créateur ou signalez un problème.'**
  String get deliveryRevisionLimit;

  /// No description provided for @deliveryApprove.
  ///
  /// In fr, this message translates to:
  /// **'Approuver'**
  String get deliveryApprove;

  /// No description provided for @deliveryApproveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Approuver cette livraison ?'**
  String get deliveryApproveTitle;

  /// No description provided for @deliveryApproveBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous validez le travail de {name}. Sa part du paiement lui sera libérée et cette action est définitive.'**
  String deliveryApproveBody(String name);

  /// No description provided for @deliveryRequestRevision.
  ///
  /// In fr, this message translates to:
  /// **'Demander une révision'**
  String get deliveryRequestRevision;

  /// No description provided for @deliveryRevisionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Demander une révision'**
  String get deliveryRevisionTitle;

  /// No description provided for @deliveryRevisionHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui doit être modifié'**
  String get deliveryRevisionHint;

  /// No description provided for @deliveryRevisionRequired.
  ///
  /// In fr, this message translates to:
  /// **'Expliquez ce qui doit être modifié.'**
  String get deliveryRevisionRequired;

  /// No description provided for @deliveryRevisionSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande'**
  String get deliveryRevisionSend;

  /// No description provided for @deliveryFileOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir le fichier {type}'**
  String deliveryFileOpen(String type);

  /// No description provided for @deliveryFileScanning.
  ///
  /// In fr, this message translates to:
  /// **'Analyse du fichier en cours…'**
  String get deliveryFileScanning;

  /// No description provided for @deliveryFileBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Fichier bloqué : il n\'a pas passé l\'analyse.'**
  String get deliveryFileBlocked;

  /// No description provided for @deliverTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ma livraison'**
  String get deliverTitle;

  /// No description provided for @deliverMyDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Livraison'**
  String get deliverMyDelivery;

  /// No description provided for @deliverNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune livraison n\'est attendue pour l\'instant.'**
  String get deliverNone;

  /// No description provided for @deliverAction.
  ///
  /// In fr, this message translates to:
  /// **'Livrer mes fichiers'**
  String get deliverAction;

  /// No description provided for @deliverViewMine.
  ///
  /// In fr, this message translates to:
  /// **'Voir ma livraison'**
  String get deliverViewMine;

  /// No description provided for @deliverTypesHelp.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon : pour avis. Final : rendu définitif. Brut : fichiers sources, visibles par la marque une fois votre part libérée. Ajoutez au moins un brouillon ou un final.'**
  String get deliverTypesHelp;

  /// No description provided for @deliverAddFiles.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter des fichiers'**
  String get deliverAddFiles;

  /// No description provided for @deliverRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le fichier'**
  String get deliverRemove;

  /// No description provided for @deliverUploaded.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé'**
  String get deliverUploaded;

  /// No description provided for @deliverWaitUploads.
  ///
  /// In fr, this message translates to:
  /// **'Attendez la fin des envois avant de soumettre.'**
  String get deliverWaitUploads;

  /// No description provided for @deliverNeedsReviewable.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez au moins un fichier Brouillon ou Final : des fichiers bruts seuls ne peuvent pas être relus.'**
  String get deliverNeedsReviewable;

  /// No description provided for @deliverTooMany.
  ///
  /// In fr, this message translates to:
  /// **'Au plus {max} fichiers par livraison.'**
  String deliverTooMany(int max);

  /// No description provided for @deliverSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Soumettre la livraison'**
  String get deliverSubmit;

  /// No description provided for @deliverSubmitTitle.
  ///
  /// In fr, this message translates to:
  /// **'Soumettre la livraison ?'**
  String get deliverSubmitTitle;

  /// No description provided for @deliverSubmitBody.
  ///
  /// In fr, this message translates to:
  /// **'La marque pourra relire vos fichiers. Vous ne pourrez plus en ajouter tant qu\'elle n\'a pas répondu.'**
  String get deliverSubmitBody;

  /// No description provided for @deliverUnderReview.
  ///
  /// In fr, this message translates to:
  /// **'Votre livraison est en cours de relecture par la marque.'**
  String get deliverUnderReview;

  /// No description provided for @deliverApproved.
  ///
  /// In fr, this message translates to:
  /// **'Votre livraison est approuvée.'**
  String get deliverApproved;

  /// No description provided for @deliverRevisionAsked.
  ///
  /// In fr, this message translates to:
  /// **'La marque demande une révision'**
  String get deliverRevisionAsked;

  /// No description provided for @reviewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Donner un avis'**
  String get reviewTitle;

  /// No description provided for @reviewOpenAction.
  ///
  /// In fr, this message translates to:
  /// **'Donner un avis'**
  String get reviewOpenAction;

  /// No description provided for @reviewBrand.
  ///
  /// In fr, this message translates to:
  /// **'La marque'**
  String get reviewBrand;

  /// No description provided for @reviewBrandIntro.
  ///
  /// In fr, this message translates to:
  /// **'Notez les créateurs de cette production.'**
  String get reviewBrandIntro;

  /// No description provided for @reviewCreatorIntro.
  ///
  /// In fr, this message translates to:
  /// **'Notez votre collaboration avec la marque.'**
  String get reviewCreatorIntro;

  /// No description provided for @reviewStars.
  ///
  /// In fr, this message translates to:
  /// **'{count} sur 5'**
  String reviewStars(int count);

  /// No description provided for @reviewRatingRequired.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez une note de 1 à 5.'**
  String get reviewRatingRequired;

  /// No description provided for @reviewComment.
  ///
  /// In fr, this message translates to:
  /// **'Commentaire (facultatif)'**
  String get reviewComment;

  /// No description provided for @reviewSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer l\'avis'**
  String get reviewSend;

  /// No description provided for @reviewDone.
  ///
  /// In fr, this message translates to:
  /// **'Avis envoyé, merci.'**
  String get reviewDone;

  /// No description provided for @reviewAlready.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà donné votre avis.'**
  String get reviewAlready;

  /// No description provided for @disputeOpenAction.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un problème'**
  String get disputeOpenAction;

  /// No description provided for @disputeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir un litige'**
  String get disputeTitle;

  /// No description provided for @disputeBody.
  ///
  /// In fr, this message translates to:
  /// **'Un litige gèle les fonds jusqu\'à la décision de l\'équipe YouGC. Essayez d\'abord d\'en parler dans la discussion.'**
  String get disputeBody;

  /// No description provided for @disputeReason.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez le problème'**
  String get disputeReason;

  /// No description provided for @disputeReasonRequired.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez le problème pour ouvrir un litige.'**
  String get disputeReasonRequired;

  /// No description provided for @disputeSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir le litige'**
  String get disputeSubmit;

  /// No description provided for @disputeBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get disputeBack;

  /// No description provided for @errorDeliveryNotOpen.
  ///
  /// In fr, this message translates to:
  /// **'Cette livraison n\'accepte plus de fichiers.'**
  String get errorDeliveryNotOpen;

  /// No description provided for @errorBookingNotActive.
  ///
  /// In fr, this message translates to:
  /// **'Cette réservation n\'est plus active.'**
  String get errorBookingNotActive;

  /// No description provided for @errorNothingToReview.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez au moins un fichier Brouillon ou Final.'**
  String get errorNothingToReview;

  /// No description provided for @errorRevisionLimit.
  ///
  /// In fr, this message translates to:
  /// **'Le nombre de révisions incluses est atteint.'**
  String get errorRevisionLimit;

  /// No description provided for @errorFileAlreadySubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier a déjà été envoyé.'**
  String get errorFileAlreadySubmitted;

  /// No description provided for @errorDisputeAlreadyOpen.
  ///
  /// In fr, this message translates to:
  /// **'Un litige est déjà ouvert sur cette réservation.'**
  String get errorDisputeAlreadyOpen;

  /// No description provided for @errorBookingNotCompleted.
  ///
  /// In fr, this message translates to:
  /// **'Les avis ouvrent quand la réservation est terminée.'**
  String get errorBookingNotCompleted;

  /// No description provided for @errorReviewAlreadyPosted.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà donné votre avis.'**
  String get errorReviewAlreadyPosted;

  /// No description provided for @ugcObjectiveAwareness.
  ///
  /// In fr, this message translates to:
  /// **'Notoriété'**
  String get ugcObjectiveAwareness;

  /// No description provided for @ugcObjectiveAwarenessHint.
  ///
  /// In fr, this message translates to:
  /// **'Faire connaître la marque au plus grand nombre.'**
  String get ugcObjectiveAwarenessHint;

  /// No description provided for @ugcObjectiveUgcCreation.
  ///
  /// In fr, this message translates to:
  /// **'Création de contenu'**
  String get ugcObjectiveUgcCreation;

  /// No description provided for @ugcObjectiveUgcCreationHint.
  ///
  /// In fr, this message translates to:
  /// **'Obtenir des vidéos authentiques à réutiliser dans vos publicités.'**
  String get ugcObjectiveUgcCreationHint;

  /// No description provided for @ugcObjectiveConversions.
  ///
  /// In fr, this message translates to:
  /// **'Ventes'**
  String get ugcObjectiveConversions;

  /// No description provided for @ugcObjectiveConversionsHint.
  ///
  /// In fr, this message translates to:
  /// **'Générer des visites et des achats.'**
  String get ugcObjectiveConversionsHint;

  /// No description provided for @ugcObjectiveEvent.
  ///
  /// In fr, this message translates to:
  /// **'Événement'**
  String get ugcObjectiveEvent;

  /// No description provided for @ugcObjectiveEventHint.
  ///
  /// In fr, this message translates to:
  /// **'Annoncer ou couvrir un lancement, une ouverture, un évènement.'**
  String get ugcObjectiveEventHint;

  /// No description provided for @ugcObjectiveSeeding.
  ///
  /// In fr, this message translates to:
  /// **'Envoi de produits'**
  String get ugcObjectiveSeeding;

  /// No description provided for @ugcObjectiveSeedingHint.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer vos produits à des créateurs qui en parlent.'**
  String get ugcObjectiveSeedingHint;

  /// No description provided for @ugcObjectiveUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Objectif inconnu'**
  String get ugcObjectiveUnknown;

  /// No description provided for @ugcStatusSetup.
  ///
  /// In fr, this message translates to:
  /// **'Préparation'**
  String get ugcStatusSetup;

  /// No description provided for @ugcStatusMatching.
  ///
  /// In fr, this message translates to:
  /// **'Sélection des créateurs'**
  String get ugcStatusMatching;

  /// No description provided for @ugcStatusActive.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get ugcStatusActive;

  /// No description provided for @ugcStatusReviewing.
  ///
  /// In fr, this message translates to:
  /// **'Validation des contenus'**
  String get ugcStatusReviewing;

  /// No description provided for @ugcStatusCompleted.
  ///
  /// In fr, this message translates to:
  /// **'Terminée'**
  String get ugcStatusCompleted;

  /// No description provided for @ugcStatusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get ugcStatusCancelled;

  /// No description provided for @ugcStatusUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Statut inconnu'**
  String get ugcStatusUnknown;

  /// No description provided for @ugcCreatorPending.
  ///
  /// In fr, this message translates to:
  /// **'Offre envoyée'**
  String get ugcCreatorPending;

  /// No description provided for @ugcCreatorAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Accepté'**
  String get ugcCreatorAccepted;

  /// No description provided for @ugcCreatorDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Refusé'**
  String get ugcCreatorDeclined;

  /// No description provided for @ugcCreatorReplaced.
  ///
  /// In fr, this message translates to:
  /// **'Remplacé'**
  String get ugcCreatorReplaced;

  /// No description provided for @ugcCreatorDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Contenus livrés'**
  String get ugcCreatorDelivered;

  /// No description provided for @ugcCreatorPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payé'**
  String get ugcCreatorPaid;

  /// No description provided for @ugcCreatorRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Retiré'**
  String get ugcCreatorRemoved;

  /// No description provided for @ugcCreatorUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Statut inconnu'**
  String get ugcCreatorUnknown;

  /// No description provided for @ugcDeliverablePending.
  ///
  /// In fr, this message translates to:
  /// **'À valider'**
  String get ugcDeliverablePending;

  /// No description provided for @ugcDeliverableRevision.
  ///
  /// In fr, this message translates to:
  /// **'Révision demandée'**
  String get ugcDeliverableRevision;

  /// No description provided for @ugcDeliverableApproved.
  ///
  /// In fr, this message translates to:
  /// **'Approuvé'**
  String get ugcDeliverableApproved;

  /// No description provided for @ugcWizardTitleNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle campagne UGC'**
  String get ugcWizardTitleNew;

  /// No description provided for @ugcWizardTitleEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la campagne'**
  String get ugcWizardTitleEdit;

  /// No description provided for @ugcWizardExit.
  ///
  /// In fr, this message translates to:
  /// **'Quitter l\'assistant'**
  String get ugcWizardExit;

  /// No description provided for @ugcWizardProgress.
  ///
  /// In fr, this message translates to:
  /// **'Étape {step} sur {total}'**
  String ugcWizardProgress(int step, int total);

  /// No description provided for @ugcWizardBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get ugcWizardBack;

  /// No description provided for @ugcWizardContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get ugcWizardContinue;

  /// No description provided for @ugcCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer la campagne'**
  String get ugcCreate;

  /// No description provided for @ugcSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get ugcSave;

  /// No description provided for @ugcAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get ugcAdd;

  /// No description provided for @ugcStepObjectiveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quel est votre objectif ?'**
  String get ugcStepObjectiveTitle;

  /// No description provided for @ugcStepObjectiveHint.
  ///
  /// In fr, this message translates to:
  /// **'Donnez un nom à la campagne et choisissez ce que vous voulez obtenir.'**
  String get ugcStepObjectiveHint;

  /// No description provided for @ugcFieldName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la campagne'**
  String get ugcFieldName;

  /// No description provided for @ugcStepProductTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quel produit mettez-vous en avant ?'**
  String get ugcStepProductTitle;

  /// No description provided for @ugcStepProductHint.
  ///
  /// In fr, this message translates to:
  /// **'Les créateurs liront cette description.'**
  String get ugcStepProductHint;

  /// No description provided for @ugcFieldProductType.
  ///
  /// In fr, this message translates to:
  /// **'Type de produit'**
  String get ugcFieldProductType;

  /// No description provided for @ugcFieldProductDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description (facultatif)'**
  String get ugcFieldProductDescription;

  /// No description provided for @ugcFieldShips.
  ///
  /// In fr, this message translates to:
  /// **'J\'envoie le produit aux créateurs'**
  String get ugcFieldShips;

  /// No description provided for @ugcFieldShipsHint.
  ///
  /// In fr, this message translates to:
  /// **'Active le suivi de l\'expédition et de la réception.'**
  String get ugcFieldShipsHint;

  /// No description provided for @ugcStepPlatformsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Où publier ?'**
  String get ugcStepPlatformsTitle;

  /// No description provided for @ugcStepPlatformsHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez au moins un réseau.'**
  String get ugcStepPlatformsHint;

  /// No description provided for @ugcFieldFormats.
  ///
  /// In fr, this message translates to:
  /// **'Formats'**
  String get ugcFieldFormats;

  /// No description provided for @ugcFormatAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un format'**
  String get ugcFormatAdd;

  /// No description provided for @ugcStepToneTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton et pays ciblés'**
  String get ugcStepToneTitle;

  /// No description provided for @ugcStepToneHint.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif : aide à trouver les bons créateurs.'**
  String get ugcStepToneHint;

  /// No description provided for @ugcFieldTone.
  ///
  /// In fr, this message translates to:
  /// **'Ton'**
  String get ugcFieldTone;

  /// No description provided for @ugcFieldCountries.
  ///
  /// In fr, this message translates to:
  /// **'Pays ciblés'**
  String get ugcFieldCountries;

  /// No description provided for @ugcStepDatesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dates'**
  String get ugcStepDatesTitle;

  /// No description provided for @ugcStepDatesHint.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif : la période de publication souhaitée.'**
  String get ugcStepDatesHint;

  /// No description provided for @ugcDatesRange.
  ///
  /// In fr, this message translates to:
  /// **'Du {start} au {end}'**
  String ugcDatesRange(String start, String end);

  /// No description provided for @ugcDatesNone.
  ///
  /// In fr, this message translates to:
  /// **'Pas de dates'**
  String get ugcDatesNone;

  /// No description provided for @ugcDatesPick.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la période'**
  String get ugcDatesPick;

  /// No description provided for @ugcDatesClear.
  ///
  /// In fr, this message translates to:
  /// **'Retirer les dates'**
  String get ugcDatesClear;

  /// No description provided for @ugcStepSizeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quelle taille de campagne ?'**
  String get ugcStepSizeTitle;

  /// No description provided for @ugcStepSizeHint.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez une seule grandeur : le serveur calcule les deux autres.'**
  String get ugcStepSizeHint;

  /// No description provided for @ugcSizeCreators.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de créateurs'**
  String get ugcSizeCreators;

  /// No description provided for @ugcSizeBudget.
  ///
  /// In fr, this message translates to:
  /// **'Budget total'**
  String get ugcSizeBudget;

  /// No description provided for @ugcSizeReach.
  ///
  /// In fr, this message translates to:
  /// **'Portée visée'**
  String get ugcSizeReach;

  /// No description provided for @ugcEstimate.
  ///
  /// In fr, this message translates to:
  /// **'Estimer'**
  String get ugcEstimate;

  /// No description provided for @ugcPlanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Plan estimé'**
  String get ugcPlanTitle;

  /// No description provided for @ugcPlanCreators.
  ///
  /// In fr, this message translates to:
  /// **'Créateurs'**
  String get ugcPlanCreators;

  /// No description provided for @ugcPlanBudget.
  ///
  /// In fr, this message translates to:
  /// **'Budget'**
  String get ugcPlanBudget;

  /// No description provided for @ugcPlanReach.
  ///
  /// In fr, this message translates to:
  /// **'Portée estimée'**
  String get ugcPlanReach;

  /// No description provided for @ugcPlanAvgPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix moyen par vidéo'**
  String get ugcPlanAvgPrice;

  /// No description provided for @ugcPlanAvgViews.
  ///
  /// In fr, this message translates to:
  /// **'Vues moyennes par vidéo'**
  String get ugcPlanAvgViews;

  /// No description provided for @ugcPlanPool.
  ///
  /// In fr, this message translates to:
  /// **'Estimation fondée sur les créateurs de la plateforme.'**
  String get ugcPlanPool;

  /// No description provided for @ugcPlanDefault.
  ///
  /// In fr, this message translates to:
  /// **'Estimation indicative : peu de créateurs correspondent encore.'**
  String get ugcPlanDefault;

  /// No description provided for @ugcStepRecapTitle.
  ///
  /// In fr, this message translates to:
  /// **'Récapitulatif'**
  String get ugcStepRecapTitle;

  /// No description provided for @ugcStepRecapHint.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez avant de créer. Vous pourrez encore modifier tant que la campagne n\'est pas lancée.'**
  String get ugcStepRecapHint;

  /// No description provided for @ugcRecapObjective.
  ///
  /// In fr, this message translates to:
  /// **'Objectif'**
  String get ugcRecapObjective;

  /// No description provided for @ugcCampaignsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes campagnes UGC'**
  String get ugcCampaignsTitle;

  /// No description provided for @ugcCampaignNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle campagne UGC'**
  String get ugcCampaignNew;

  /// No description provided for @ugcCampaignsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune campagne'**
  String get ugcCampaignsEmpty;

  /// No description provided for @ugcCampaignsEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Lancez une campagne pour recevoir des vidéos de créateurs.'**
  String get ugcCampaignsEmptyHint;

  /// No description provided for @ugcCampaignUnnamed.
  ///
  /// In fr, this message translates to:
  /// **'Campagne sans nom'**
  String get ugcCampaignUnnamed;

  /// No description provided for @ugcCampaignTitle.
  ///
  /// In fr, this message translates to:
  /// **'Campagne'**
  String get ugcCampaignTitle;

  /// No description provided for @ugcCampaignOpen.
  ///
  /// In fr, this message translates to:
  /// **'Voir la campagne'**
  String get ugcCampaignOpen;

  /// No description provided for @ugcCreatorsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 créateur} other{{count} créateurs}}'**
  String ugcCreatorsCount(int count);

  /// No description provided for @ugcStepEditAnswers.
  ///
  /// In fr, this message translates to:
  /// **'Modifier mes réponses'**
  String get ugcStepEditAnswers;

  /// No description provided for @ugcStatCommitted.
  ///
  /// In fr, this message translates to:
  /// **'Montant engagé'**
  String get ugcStatCommitted;

  /// No description provided for @ugcStatEscrowed.
  ///
  /// In fr, this message translates to:
  /// **'Fonds en séquestre'**
  String get ugcStatEscrowed;

  /// No description provided for @ugcStatReleased.
  ///
  /// In fr, this message translates to:
  /// **'Libéré aux créateurs'**
  String get ugcStatReleased;

  /// No description provided for @ugcStatTargetReach.
  ///
  /// In fr, this message translates to:
  /// **'Portée visée'**
  String get ugcStatTargetReach;

  /// No description provided for @ugcStatOffersQueued.
  ///
  /// In fr, this message translates to:
  /// **'Offres en attente d\'envoi'**
  String get ugcStatOffersQueued;

  /// No description provided for @ugcStatOffersSent.
  ///
  /// In fr, this message translates to:
  /// **'Offres envoyées'**
  String get ugcStatOffersSent;

  /// No description provided for @ugcStatToReview.
  ///
  /// In fr, this message translates to:
  /// **'Contenus à valider'**
  String get ugcStatToReview;

  /// No description provided for @ugcStatProgress.
  ///
  /// In fr, this message translates to:
  /// **'{percent} %'**
  String ugcStatProgress(int percent);

  /// No description provided for @ugcCreatorsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créateurs'**
  String get ugcCreatorsTitle;

  /// No description provided for @ugcCreatorsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun créateur pour le moment.'**
  String get ugcCreatorsEmpty;

  /// No description provided for @ugcDeadline.
  ///
  /// In fr, this message translates to:
  /// **'Échéance : {date}'**
  String ugcDeadline(String date);

  /// No description provided for @ugcHistoryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get ugcHistoryTitle;

  /// No description provided for @ugcHistoryChange.
  ///
  /// In fr, this message translates to:
  /// **'{from} → {to}'**
  String ugcHistoryChange(String from, String to);

  /// No description provided for @ugcCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la campagne'**
  String get ugcCancel;

  /// No description provided for @ugcCancelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler cette campagne ?'**
  String get ugcCancelTitle;

  /// No description provided for @ugcCancelBody.
  ///
  /// In fr, this message translates to:
  /// **'Les offres en cours sont retirées. Le dépôt éventuel est remboursé par le serveur, moins les frais de traitement.'**
  String get ugcCancelBody;

  /// No description provided for @ugcCancelReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif (facultatif)'**
  String get ugcCancelReason;

  /// No description provided for @ugcCancelConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la campagne'**
  String get ugcCancelConfirm;

  /// No description provided for @ugcOffersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer les offres'**
  String get ugcOffersTitle;

  /// No description provided for @ugcOffersBody.
  ///
  /// In fr, this message translates to:
  /// **'Les créateurs choisis reçoivent leur offre ; elles partent par vagues pour ne pas surcharger les créateurs.'**
  String get ugcOffersBody;

  /// No description provided for @ugcOffersQueued.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 offre en attente d\'envoi} other{{count} offres en attente d\'envoi}}'**
  String ugcOffersQueued(int count);

  /// No description provided for @ugcOffersSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer les offres'**
  String get ugcOffersSend;

  /// No description provided for @ugcPayWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement sera possible dès qu\'au moins un créateur aura accepté son offre.'**
  String get ugcPayWaiting;

  /// No description provided for @ugcBriefTitle.
  ///
  /// In fr, this message translates to:
  /// **'Brief de campagne'**
  String get ugcBriefTitle;

  /// No description provided for @ugcBriefIntro.
  ///
  /// In fr, this message translates to:
  /// **'Le brief est ce que les créateurs lisent avant d\'accepter. Laissez l\'IA le rédiger à partir de vos réponses, puis ajustez-le.'**
  String get ugcBriefIntro;

  /// No description provided for @ugcBriefGenerate.
  ///
  /// In fr, this message translates to:
  /// **'Générer avec l\'IA'**
  String get ugcBriefGenerate;

  /// No description provided for @ugcBriefWrite.
  ///
  /// In fr, this message translates to:
  /// **'Écrire moi-même'**
  String get ugcBriefWrite;

  /// No description provided for @ugcBriefRegenerate.
  ///
  /// In fr, this message translates to:
  /// **'Régénérer avec l\'IA'**
  String get ugcBriefRegenerate;

  /// No description provided for @ugcBriefRegenerateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Régénérer le brief ?'**
  String get ugcBriefRegenerateTitle;

  /// No description provided for @ugcBriefRegenerateBody.
  ///
  /// In fr, this message translates to:
  /// **'Le brief actuel sera remplacé par une nouvelle version.'**
  String get ugcBriefRegenerateBody;

  /// No description provided for @ugcBriefByAi.
  ///
  /// In fr, this message translates to:
  /// **'Rédigé par l\'IA, modifiable.'**
  String get ugcBriefByAi;

  /// No description provided for @ugcBriefManual.
  ///
  /// In fr, this message translates to:
  /// **'Rédigé par vous.'**
  String get ugcBriefManual;

  /// No description provided for @ugcBriefLocked.
  ///
  /// In fr, this message translates to:
  /// **'Les offres sont parties : le brief n\'est plus modifiable.'**
  String get ugcBriefLocked;

  /// No description provided for @ugcBriefText.
  ///
  /// In fr, this message translates to:
  /// **'Texte du brief'**
  String get ugcBriefText;

  /// No description provided for @ugcBriefGuidelines.
  ///
  /// In fr, this message translates to:
  /// **'Consignes'**
  String get ugcBriefGuidelines;

  /// No description provided for @ugcBriefDeliverables.
  ///
  /// In fr, this message translates to:
  /// **'Contenus attendus'**
  String get ugcBriefDeliverables;

  /// No description provided for @ugcBriefAddDeliverable.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un contenu'**
  String get ugcBriefAddDeliverable;

  /// No description provided for @ugcBriefRemoveDeliverable.
  ///
  /// In fr, this message translates to:
  /// **'Retirer ce contenu'**
  String get ugcBriefRemoveDeliverable;

  /// No description provided for @ugcBriefFormat.
  ///
  /// In fr, this message translates to:
  /// **'Format (ex. vidéo verticale)'**
  String get ugcBriefFormat;

  /// No description provided for @ugcBriefCount.
  ///
  /// In fr, this message translates to:
  /// **'Nombre'**
  String get ugcBriefCount;

  /// No description provided for @ugcBriefDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée (secondes)'**
  String get ugcBriefDuration;

  /// No description provided for @ugcBriefSaved.
  ///
  /// In fr, this message translates to:
  /// **'Brief enregistré.'**
  String get ugcBriefSaved;

  /// No description provided for @ugcBriefContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer vers la sélection'**
  String get ugcBriefContinue;

  /// No description provided for @ugcShortlistTitle.
  ///
  /// In fr, this message translates to:
  /// **'Sélection des créateurs'**
  String get ugcShortlistTitle;

  /// No description provided for @ugcShortlistTarget.
  ///
  /// In fr, this message translates to:
  /// **'Objectif : {count, plural, =1{1 créateur} other{{count} créateurs}}'**
  String ugcShortlistTarget(int count);

  /// No description provided for @ugcShortlistByAi.
  ///
  /// In fr, this message translates to:
  /// **'Classement par l\'IA selon l\'adéquation avec votre marque.'**
  String get ugcShortlistByAi;

  /// No description provided for @ugcShortlistByRules.
  ///
  /// In fr, this message translates to:
  /// **'Classement selon l\'adéquation avec votre marque.'**
  String get ugcShortlistByRules;

  /// No description provided for @ugcShortlistDone.
  ///
  /// In fr, this message translates to:
  /// **'La sélection est déjà confirmée.'**
  String get ugcShortlistDone;

  /// No description provided for @ugcShortlistEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun créateur disponible'**
  String get ugcShortlistEmpty;

  /// No description provided for @ugcShortlistEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Modifiez vos critères (réseaux, pays) pour élargir la recherche.'**
  String get ugcShortlistEmptyHint;

  /// No description provided for @ugcShortlistConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer ma sélection ({count})'**
  String ugcShortlistConfirm(int count);

  /// No description provided for @ugcShortlistAuto.
  ///
  /// In fr, this message translates to:
  /// **'Choisir automatiquement les meilleurs'**
  String get ugcShortlistAuto;

  /// No description provided for @ugcAvgViews.
  ///
  /// In fr, this message translates to:
  /// **'{views} vues en moyenne'**
  String ugcAvgViews(String views);

  /// No description provided for @ugcEngagement.
  ///
  /// In fr, this message translates to:
  /// **'{rate} d\'engagement'**
  String ugcEngagement(String rate);

  /// No description provided for @ugcPricePerVideo.
  ///
  /// In fr, this message translates to:
  /// **'{price} par vidéo'**
  String ugcPricePerVideo(String price);

  /// No description provided for @ugcBrandFit.
  ///
  /// In fr, this message translates to:
  /// **'Adéquation avec la marque : {score}'**
  String ugcBrandFit(String score);

  /// No description provided for @ugcContentsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contenus'**
  String get ugcContentsTitle;

  /// No description provided for @ugcContentsNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun contenu déposé pour le moment.'**
  String get ugcContentsNone;

  /// No description provided for @ugcContentsNoneYet.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez encore rien déposé.'**
  String get ugcContentsNoneYet;

  /// No description provided for @ugcApproveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Approuver ce contenu ?'**
  String get ugcApproveTitle;

  /// No description provided for @ugcApproveDraftBody.
  ///
  /// In fr, this message translates to:
  /// **'Le créateur pourra déposer la version finale. Rien n\'est payé à cette étape.'**
  String get ugcApproveDraftBody;

  /// No description provided for @ugcUploadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Déposer un contenu'**
  String get ugcUploadTitle;

  /// No description provided for @ugcUploadHint.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon pour validation, puis version finale. Les fichiers bruts restent cachés à la marque jusqu\'à la libération de votre part.'**
  String get ugcUploadHint;

  /// No description provided for @ugcUploadPick.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un fichier'**
  String get ugcUploadPick;

  /// No description provided for @ugcUploading.
  ///
  /// In fr, this message translates to:
  /// **'Envoi en cours'**
  String get ugcUploading;

  /// No description provided for @ugcUploadDone.
  ///
  /// In fr, this message translates to:
  /// **'Contenu déposé.'**
  String get ugcUploadDone;

  /// No description provided for @ugcInsightsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Résultats'**
  String get ugcInsightsTitle;

  /// No description provided for @ugcInsightsOverview.
  ///
  /// In fr, this message translates to:
  /// **'Vue d\'ensemble'**
  String get ugcInsightsOverview;

  /// No description provided for @ugcInsightsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune statistique saisie pour le moment.'**
  String get ugcInsightsEmpty;

  /// No description provided for @ugcInsightsEstimated.
  ///
  /// In fr, this message translates to:
  /// **'CPM, valeur média et ROI sont des estimations du serveur.'**
  String get ugcInsightsEstimated;

  /// No description provided for @ugcInsightsRanking.
  ///
  /// In fr, this message translates to:
  /// **'Classement des créateurs'**
  String get ugcInsightsRanking;

  /// No description provided for @ugcInsightReporting.
  ///
  /// In fr, this message translates to:
  /// **'Créateurs ayant saisi leurs résultats'**
  String get ugcInsightReporting;

  /// No description provided for @ugcInsightReportingValue.
  ///
  /// In fr, this message translates to:
  /// **'{reporting} sur {total}'**
  String ugcInsightReportingValue(int reporting, int total);

  /// No description provided for @ugcInsightViews.
  ///
  /// In fr, this message translates to:
  /// **'Vues'**
  String get ugcInsightViews;

  /// No description provided for @ugcInsightLikes.
  ///
  /// In fr, this message translates to:
  /// **'J\'aime'**
  String get ugcInsightLikes;

  /// No description provided for @ugcInsightComments.
  ///
  /// In fr, this message translates to:
  /// **'Commentaires'**
  String get ugcInsightComments;

  /// No description provided for @ugcInsightShares.
  ///
  /// In fr, this message translates to:
  /// **'Partages'**
  String get ugcInsightShares;

  /// No description provided for @ugcInsightSaves.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrements'**
  String get ugcInsightSaves;

  /// No description provided for @ugcInsightEngagement.
  ///
  /// In fr, this message translates to:
  /// **'Engagement'**
  String get ugcInsightEngagement;

  /// No description provided for @ugcInsightSpend.
  ///
  /// In fr, this message translates to:
  /// **'Dépense déclarée'**
  String get ugcInsightSpend;

  /// No description provided for @ugcInsightCpm.
  ///
  /// In fr, this message translates to:
  /// **'CPM'**
  String get ugcInsightCpm;

  /// No description provided for @ugcInsightBenchmarkCpm.
  ///
  /// In fr, this message translates to:
  /// **'CPM de référence'**
  String get ugcInsightBenchmarkCpm;

  /// No description provided for @ugcInsightMediaValue.
  ///
  /// In fr, this message translates to:
  /// **'Valeur média estimée'**
  String get ugcInsightMediaValue;

  /// No description provided for @ugcInsightRoi.
  ///
  /// In fr, this message translates to:
  /// **'ROI estimé'**
  String get ugcInsightRoi;

  /// No description provided for @ugcInsightReachAchieved.
  ///
  /// In fr, this message translates to:
  /// **'Portée atteinte'**
  String get ugcInsightReachAchieved;

  /// No description provided for @ugcInsightViewsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} vues'**
  String ugcInsightViewsCount(String count);

  /// No description provided for @ugcInsightCpmValue.
  ///
  /// In fr, this message translates to:
  /// **'CPM {value}'**
  String ugcInsightCpmValue(String value);

  /// No description provided for @ugcInsightRecord.
  ///
  /// In fr, this message translates to:
  /// **'Saisir les statistiques'**
  String get ugcInsightRecord;

  /// No description provided for @ugcInsightHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique des statistiques'**
  String get ugcInsightHistory;

  /// No description provided for @ugcInsightFormTitle.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques du contenu publié'**
  String get ugcInsightFormTitle;

  /// No description provided for @ugcInsightFormHint.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez le lien de la publication et ses chiffres actuels.'**
  String get ugcInsightFormHint;

  /// No description provided for @ugcInsightPostUrl.
  ///
  /// In fr, this message translates to:
  /// **'Lien de la publication'**
  String get ugcInsightPostUrl;

  /// No description provided for @ugcInsightSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get ugcInsightSave;

  /// No description provided for @ugcReportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rapport de campagne'**
  String get ugcReportTitle;

  /// No description provided for @ugcReportPdf.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger le PDF'**
  String get ugcReportPdf;

  /// No description provided for @ugcReportCsv.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger le CSV'**
  String get ugcReportCsv;

  /// No description provided for @ugcReportSaved.
  ///
  /// In fr, this message translates to:
  /// **'Rapport enregistré.'**
  String get ugcReportSaved;

  /// No description provided for @ugcOffersMineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes offres de campagne'**
  String get ugcOffersMineTitle;

  /// No description provided for @ugcOffersEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune offre'**
  String get ugcOffersEmpty;

  /// No description provided for @ugcOffersEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Complétez votre profil UGC pour recevoir des offres de marques.'**
  String get ugcOffersEmptyHint;

  /// No description provided for @ugcOfferTitle.
  ///
  /// In fr, this message translates to:
  /// **'Offre de campagne'**
  String get ugcOfferTitle;

  /// No description provided for @ugcOfferNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Cette offre est introuvable.'**
  String get ugcOfferNotFound;

  /// No description provided for @ugcOfferBrand.
  ///
  /// In fr, this message translates to:
  /// **'Marque'**
  String get ugcOfferBrand;

  /// No description provided for @ugcOfferPrice.
  ///
  /// In fr, this message translates to:
  /// **'Votre rémunération'**
  String get ugcOfferPrice;

  /// No description provided for @ugcOfferDeadline.
  ///
  /// In fr, this message translates to:
  /// **'Livraison avant le'**
  String get ugcOfferDeadline;

  /// No description provided for @ugcOfferExpires.
  ///
  /// In fr, this message translates to:
  /// **'Offre valable jusqu\'au'**
  String get ugcOfferExpires;

  /// No description provided for @ugcOfferExpiresOn.
  ///
  /// In fr, this message translates to:
  /// **'Valable jusqu\'au {date}'**
  String ugcOfferExpiresOn(String date);

  /// No description provided for @ugcOfferShips.
  ///
  /// In fr, this message translates to:
  /// **'Le produit vous sera envoyé par la marque.'**
  String get ugcOfferShips;

  /// No description provided for @ugcOfferAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter l\'offre'**
  String get ugcOfferAccept;

  /// No description provided for @ugcOfferDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get ugcOfferDecline;

  /// No description provided for @ugcOfferDeclineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refuser cette offre ?'**
  String get ugcOfferDeclineTitle;

  /// No description provided for @ugcOfferDeclineBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette décision est définitive : la marque proposera la place à un autre créateur.'**
  String get ugcOfferDeclineBody;

  /// No description provided for @ugcProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil UGC'**
  String get ugcProfileTitle;

  /// No description provided for @ugcProfileLinkHint.
  ///
  /// In fr, this message translates to:
  /// **'Réseau, audience et tarif par vidéo'**
  String get ugcProfileLinkHint;

  /// No description provided for @ugcProfileIntro.
  ///
  /// In fr, this message translates to:
  /// **'Ces informations servent à vous proposer les bonnes campagnes. Votre palier et vos scores sont calculés par la plateforme.'**
  String get ugcProfileIntro;

  /// No description provided for @ugcProfileHandle.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant du compte'**
  String get ugcProfileHandle;

  /// No description provided for @ugcProfileAvgViews.
  ///
  /// In fr, this message translates to:
  /// **'Vues moyennes par vidéo'**
  String get ugcProfileAvgViews;

  /// No description provided for @ugcProfileEngagement.
  ///
  /// In fr, this message translates to:
  /// **'Taux d\'engagement (%)'**
  String get ugcProfileEngagement;

  /// No description provided for @ugcProfileEngagementHint.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple 4,5'**
  String get ugcProfileEngagementHint;

  /// No description provided for @ugcProfileFrequency.
  ///
  /// In fr, this message translates to:
  /// **'Publications par semaine (facultatif)'**
  String get ugcProfileFrequency;

  /// No description provided for @ugcProfilePrice.
  ///
  /// In fr, this message translates to:
  /// **'Tarif par vidéo'**
  String get ugcProfilePrice;

  /// No description provided for @ugcProfileAcceptsPaid.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte les missions rémunérées'**
  String get ugcProfileAcceptsPaid;

  /// No description provided for @ugcProfileAcceptsGifted.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte les produits offerts'**
  String get ugcProfileAcceptsGifted;

  /// No description provided for @ugcProfileAcceptsGiftedHint.
  ///
  /// In fr, this message translates to:
  /// **'Envoi de produit en échange d\'un contenu.'**
  String get ugcProfileAcceptsGiftedHint;

  /// No description provided for @ugcProfileCategories.
  ///
  /// In fr, this message translates to:
  /// **'Catégories (5 au plus)'**
  String get ugcProfileCategories;

  /// No description provided for @ugcProfileTags.
  ///
  /// In fr, this message translates to:
  /// **'Styles et formats (15 au plus)'**
  String get ugcProfileTags;

  /// No description provided for @ugcProfileSaved.
  ///
  /// In fr, this message translates to:
  /// **'Profil UGC enregistré.'**
  String get ugcProfileSaved;

  /// No description provided for @ugcProfileTier.
  ///
  /// In fr, this message translates to:
  /// **'Palier : {tier}'**
  String ugcProfileTier(String tier);

  /// No description provided for @ugcProfileScore.
  ///
  /// In fr, this message translates to:
  /// **'Score de performance : {score}'**
  String ugcProfileScore(String score);

  /// No description provided for @ugcProfileReliability.
  ///
  /// In fr, this message translates to:
  /// **'Fiabilité : {score}'**
  String ugcProfileReliability(String score);

  /// No description provided for @ugcProfileDeliveryDays.
  ///
  /// In fr, this message translates to:
  /// **'Délai moyen de livraison : {days, plural, =1{1 jour} other{{days} jours}}'**
  String ugcProfileDeliveryDays(int days);

  /// No description provided for @errorCampaignNotEditable.
  ///
  /// In fr, this message translates to:
  /// **'La campagne n\'est plus modifiable.'**
  String get errorCampaignNotEditable;

  /// No description provided for @errorCampaignNotMatching.
  ///
  /// In fr, this message translates to:
  /// **'La campagne n\'est pas à l\'étape de sélection des créateurs.'**
  String get errorCampaignNotMatching;

  /// No description provided for @errorCampaignNotActive.
  ///
  /// In fr, this message translates to:
  /// **'La campagne n\'est pas active.'**
  String get errorCampaignNotActive;

  /// No description provided for @errorCampaignNotReadyForPayment.
  ///
  /// In fr, this message translates to:
  /// **'Aucun créateur n\'a encore accepté : le paiement n\'est pas possible.'**
  String get errorCampaignNotReadyForPayment;

  /// No description provided for @errorCreatorsOutOfRange.
  ///
  /// In fr, this message translates to:
  /// **'Le nombre de créateurs est hors des limites autorisées.'**
  String get errorCreatorsOutOfRange;

  /// No description provided for @errorUgcBudgetExceeded.
  ///
  /// In fr, this message translates to:
  /// **'Le budget serait dépassé.'**
  String get errorUgcBudgetExceeded;

  /// No description provided for @errorBriefRequired.
  ///
  /// In fr, this message translates to:
  /// **'Écrivez ou générez le brief avant de continuer.'**
  String get errorBriefRequired;

  /// No description provided for @errorShortlistInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Cette sélection n\'est plus valable : un créateur n\'est plus disponible.'**
  String get errorShortlistInvalid;

  /// No description provided for @errorShortlistAlreadyComplete.
  ///
  /// In fr, this message translates to:
  /// **'La sélection est déjà confirmée.'**
  String get errorShortlistAlreadyComplete;

  /// No description provided for @errorNotEnoughCreators.
  ///
  /// In fr, this message translates to:
  /// **'Pas assez de créateurs disponibles pour cette campagne.'**
  String get errorNotEnoughCreators;

  /// No description provided for @errorOfferNotOpen.
  ///
  /// In fr, this message translates to:
  /// **'Cette offre n\'est plus ouverte.'**
  String get errorOfferNotOpen;

  /// No description provided for @errorOfferExpired.
  ///
  /// In fr, this message translates to:
  /// **'Cette offre a expiré.'**
  String get errorOfferExpired;

  /// No description provided for @errorNotDeliverable.
  ///
  /// In fr, this message translates to:
  /// **'Cette offre n\'accepte pas de contenu pour le moment.'**
  String get errorNotDeliverable;

  /// No description provided for @errorDraftAfterFinal.
  ///
  /// In fr, this message translates to:
  /// **'Un brouillon ne peut plus être déposé après la version finale.'**
  String get errorDraftAfterFinal;

  /// No description provided for @errorDraftNotApproved.
  ///
  /// In fr, this message translates to:
  /// **'Le brouillon doit être approuvé avant la version finale.'**
  String get errorDraftNotApproved;

  /// No description provided for @errorDeliverableNotOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ce contenu n\'attend pas de nouvelle version.'**
  String get errorDeliverableNotOpen;

  /// No description provided for @errorRawNotReviewed.
  ///
  /// In fr, this message translates to:
  /// **'Les fichiers bruts ne se valident pas.'**
  String get errorRawNotReviewed;

  /// No description provided for @errorProductNotReceived.
  ///
  /// In fr, this message translates to:
  /// **'Vous pourrez livrer après réception du produit.'**
  String get errorProductNotReceived;

  /// No description provided for @errorInconsistentMetrics.
  ///
  /// In fr, this message translates to:
  /// **'Ces chiffres sont incohérents : vérifiez-les.'**
  String get errorInconsistentMetrics;

  /// No description provided for @errorContentNotPublished.
  ///
  /// In fr, this message translates to:
  /// **'Le contenu n\'est pas encore publié.'**
  String get errorContentNotPublished;

  /// No description provided for @errorUgcProfileInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Profil invalide : catégorie, style ou audience inconnus.'**
  String get errorUgcProfileInvalid;

  /// No description provided for @shippingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Envoi du produit'**
  String get shippingTitle;

  /// No description provided for @shippingStatusToShip.
  ///
  /// In fr, this message translates to:
  /// **'À expédier'**
  String get shippingStatusToShip;

  /// No description provided for @shippingStatusShipped.
  ///
  /// In fr, this message translates to:
  /// **'Expédié'**
  String get shippingStatusShipped;

  /// No description provided for @shippingStatusDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livré'**
  String get shippingStatusDelivered;

  /// No description provided for @shippingStatusReceived.
  ///
  /// In fr, this message translates to:
  /// **'Reçu'**
  String get shippingStatusReceived;

  /// No description provided for @shippingStatusLost.
  ///
  /// In fr, this message translates to:
  /// **'Perdu'**
  String get shippingStatusLost;

  /// No description provided for @shippingAddressLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse de livraison'**
  String get shippingAddressLabel;

  /// No description provided for @shippingAddressHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom, rue, code postal, ville, pays'**
  String get shippingAddressHint;

  /// No description provided for @shippingAddressPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Votre adresse n\'est visible que de la marque.'**
  String get shippingAddressPrivacy;

  /// No description provided for @shippingAddressSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer mon adresse'**
  String get shippingAddressSave;

  /// No description provided for @shippingAddressSaved.
  ///
  /// In fr, this message translates to:
  /// **'Adresse enregistrée.'**
  String get shippingAddressSaved;

  /// No description provided for @shippingAddressRequired.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez votre adresse.'**
  String get shippingAddressRequired;

  /// No description provided for @shippingWaitingAddress.
  ///
  /// In fr, this message translates to:
  /// **'Le créateur n\'a pas encore indiqué son adresse.'**
  String get shippingWaitingAddress;

  /// No description provided for @shippingWaitingProduct.
  ///
  /// In fr, this message translates to:
  /// **'La marque va vous envoyer le produit.'**
  String get shippingWaitingProduct;

  /// No description provided for @shippingCarrier.
  ///
  /// In fr, this message translates to:
  /// **'Transporteur'**
  String get shippingCarrier;

  /// No description provided for @shippingTracking.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de suivi'**
  String get shippingTracking;

  /// No description provided for @shippingFieldsRequired.
  ///
  /// In fr, this message translates to:
  /// **'Renseignez le transporteur et le numéro de suivi.'**
  String get shippingFieldsRequired;

  /// No description provided for @shippingShipAction.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme expédié'**
  String get shippingShipAction;

  /// No description provided for @shippingMarkDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme livré'**
  String get shippingMarkDelivered;

  /// No description provided for @shippingMarkLost.
  ///
  /// In fr, this message translates to:
  /// **'Signaler comme perdu'**
  String get shippingMarkLost;

  /// No description provided for @shippingLostTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signaler le colis perdu ?'**
  String get shippingLostTitle;

  /// No description provided for @shippingLostBody.
  ///
  /// In fr, this message translates to:
  /// **'Le colis sera marqué comme perdu pour ce créateur.'**
  String get shippingLostBody;

  /// No description provided for @shippingReceivedAction.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai reçu le produit'**
  String get shippingReceivedAction;

  /// No description provided for @shippingReceivedHint.
  ///
  /// In fr, this message translates to:
  /// **'Le délai de livraison démarre à la confirmation de réception.'**
  String get shippingReceivedHint;

  /// No description provided for @shippingLostCreator.
  ///
  /// In fr, this message translates to:
  /// **'Le colis est signalé perdu. Écrivez à la marque par la messagerie.'**
  String get shippingLostCreator;

  /// No description provided for @shippingTrackingLine.
  ///
  /// In fr, this message translates to:
  /// **'{carrier} · suivi {tracking}'**
  String shippingTrackingLine(String carrier, String tracking);

  /// No description provided for @shippingShippedOn.
  ///
  /// In fr, this message translates to:
  /// **'Expédié le {date}'**
  String shippingShippedOn(String date);

  /// No description provided for @shippingReceivedOn.
  ///
  /// In fr, this message translates to:
  /// **'Reçu le {date}'**
  String shippingReceivedOn(String date);

  /// No description provided for @shippingUploadLocked.
  ///
  /// In fr, this message translates to:
  /// **'Le dépôt de contenu s\'ouvre après réception du produit.'**
  String get shippingUploadLocked;

  /// No description provided for @errorAddressMissing.
  ///
  /// In fr, this message translates to:
  /// **'Le créateur n\'a pas encore indiqué son adresse.'**
  String get errorAddressMissing;

  /// No description provided for @errorShippingClosed.
  ///
  /// In fr, this message translates to:
  /// **'L\'envoi est clôturé : il ne peut plus être modifié.'**
  String get errorShippingClosed;

  /// No description provided for @errorShippingNotAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Cette étape d\'envoi n\'est pas possible pour le moment.'**
  String get errorShippingNotAvailable;

  /// No description provided for @errorNoShippingRequired.
  ///
  /// In fr, this message translates to:
  /// **'Cette campagne n\'implique pas d\'envoi de produit.'**
  String get errorNoShippingRequired;

  /// No description provided for @navAdminPayments.
  ///
  /// In fr, this message translates to:
  /// **'Paiements'**
  String get navAdminPayments;

  /// No description provided for @navAdminDisputes.
  ///
  /// In fr, this message translates to:
  /// **'Litiges'**
  String get navAdminDisputes;

  /// No description provided for @navAdminMore.
  ///
  /// In fr, this message translates to:
  /// **'Plus'**
  String get navAdminMore;

  /// No description provided for @adminFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get adminFilterAll;

  /// No description provided for @adminReasonRequired.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez un motif.'**
  String get adminReasonRequired;

  /// No description provided for @adminDashboardUsers.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateurs'**
  String get adminDashboardUsers;

  /// No description provided for @adminDashboardPendingCreators.
  ///
  /// In fr, this message translates to:
  /// **'Créateurs à valider'**
  String get adminDashboardPendingCreators;

  /// No description provided for @adminDashboardOpenDisputes.
  ///
  /// In fr, this message translates to:
  /// **'Litiges ouverts'**
  String get adminDashboardOpenDisputes;

  /// No description provided for @adminDashboardEscrowed.
  ///
  /// In fr, this message translates to:
  /// **'Fonds en séquestre'**
  String get adminDashboardEscrowed;

  /// No description provided for @adminDashboardReleased.
  ///
  /// In fr, this message translates to:
  /// **'Fonds versés'**
  String get adminDashboardReleased;

  /// No description provided for @adminDashboardRevenue.
  ///
  /// In fr, this message translates to:
  /// **'Revenus de la plateforme'**
  String get adminDashboardRevenue;

  /// No description provided for @adminDashboardRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Montants remboursés'**
  String get adminDashboardRefunded;

  /// No description provided for @adminDashboardBookings.
  ///
  /// In fr, this message translates to:
  /// **'Réservations par statut'**
  String get adminDashboardBookings;

  /// No description provided for @adminDashboardPayments.
  ///
  /// In fr, this message translates to:
  /// **'Paiements par statut'**
  String get adminDashboardPayments;

  /// No description provided for @adminCount.
  ///
  /// In fr, this message translates to:
  /// **'{label} : {count}'**
  String adminCount(String label, int count);

  /// No description provided for @adminCreatorsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun créateur dans cet état.'**
  String get adminCreatorsEmpty;

  /// No description provided for @adminCreatorApprove.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get adminCreatorApprove;

  /// No description provided for @adminCreatorReject.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get adminCreatorReject;

  /// No description provided for @adminCreatorApproveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Valider ce créateur ?'**
  String get adminCreatorApproveTitle;

  /// No description provided for @adminCreatorApproveBody.
  ///
  /// In fr, this message translates to:
  /// **'Il pourra recevoir des invitations et des offres.'**
  String get adminCreatorApproveBody;

  /// No description provided for @adminCreatorRejectTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refuser ce créateur ?'**
  String get adminCreatorRejectTitle;

  /// No description provided for @adminCreatorRejectReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif du refus'**
  String get adminCreatorRejectReason;

  /// No description provided for @adminCreatorSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'@{username} · {role}'**
  String adminCreatorSubtitle(String username, String role);

  /// No description provided for @adminPaymentsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun paiement.'**
  String get adminPaymentsEmpty;

  /// No description provided for @adminPaymentBooking.
  ///
  /// In fr, this message translates to:
  /// **'Réservation {id}'**
  String adminPaymentBooking(String id);

  /// No description provided for @adminPaymentAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant'**
  String get adminPaymentAmount;

  /// No description provided for @adminPaymentFee.
  ///
  /// In fr, this message translates to:
  /// **'Frais de plateforme'**
  String get adminPaymentFee;

  /// No description provided for @adminPaymentBalance.
  ///
  /// In fr, this message translates to:
  /// **'Reste en séquestre'**
  String get adminPaymentBalance;

  /// No description provided for @adminPaymentPaidOn.
  ///
  /// In fr, this message translates to:
  /// **'Payé le {date}'**
  String adminPaymentPaidOn(String date);

  /// No description provided for @adminRefundAction.
  ///
  /// In fr, this message translates to:
  /// **'Rembourser'**
  String get adminRefundAction;

  /// No description provided for @adminRefundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rembourser la marque'**
  String get adminRefundTitle;

  /// No description provided for @adminRefundBody.
  ///
  /// In fr, this message translates to:
  /// **'Sans montant, tout ce qui reste en séquestre est remboursé. Le serveur vérifie le solde.'**
  String get adminRefundBody;

  /// No description provided for @adminRefundAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant (facultatif)'**
  String get adminRefundAmount;

  /// No description provided for @adminRefundAmountInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Montant invalide.'**
  String get adminRefundAmountInvalid;

  /// No description provided for @adminRefundReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif (facultatif)'**
  String get adminRefundReason;

  /// No description provided for @adminRefundConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le remboursement'**
  String get adminRefundConfirm;

  /// No description provided for @adminRefundResult.
  ///
  /// In fr, this message translates to:
  /// **'Remboursement {status} : {amount}'**
  String adminRefundResult(String status, String amount);

  /// No description provided for @adminDisputesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun litige.'**
  String get adminDisputesEmpty;

  /// No description provided for @adminDisputeFilterOpen.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get adminDisputeFilterOpen;

  /// No description provided for @adminDisputeFilterResolved.
  ///
  /// In fr, this message translates to:
  /// **'Tranchés'**
  String get adminDisputeFilterResolved;

  /// No description provided for @adminDisputeStatusOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvert'**
  String get adminDisputeStatusOpen;

  /// No description provided for @adminDisputeStatusReview.
  ///
  /// In fr, this message translates to:
  /// **'En examen'**
  String get adminDisputeStatusReview;

  /// No description provided for @adminDisputeStatusBrand.
  ///
  /// In fr, this message translates to:
  /// **'Tranché : marque'**
  String get adminDisputeStatusBrand;

  /// No description provided for @adminDisputeStatusCreator.
  ///
  /// In fr, this message translates to:
  /// **'Tranché : créateur'**
  String get adminDisputeStatusCreator;

  /// No description provided for @adminDisputeStatusSplit.
  ///
  /// In fr, this message translates to:
  /// **'Partagé'**
  String get adminDisputeStatusSplit;

  /// No description provided for @adminDisputeTake.
  ///
  /// In fr, this message translates to:
  /// **'Prendre en charge'**
  String get adminDisputeTake;

  /// No description provided for @adminDisputeResolve.
  ///
  /// In fr, this message translates to:
  /// **'Trancher'**
  String get adminDisputeResolve;

  /// No description provided for @adminDisputeResolveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Trancher le litige'**
  String get adminDisputeResolveTitle;

  /// No description provided for @adminDisputeDecisionBrand.
  ///
  /// In fr, this message translates to:
  /// **'Rembourser la marque'**
  String get adminDisputeDecisionBrand;

  /// No description provided for @adminDisputeDecisionCreator.
  ///
  /// In fr, this message translates to:
  /// **'Libérer au créateur'**
  String get adminDisputeDecisionCreator;

  /// No description provided for @adminDisputeDecisionSplit.
  ///
  /// In fr, this message translates to:
  /// **'Partager entre les deux'**
  String get adminDisputeDecisionSplit;

  /// No description provided for @adminDisputeShare.
  ///
  /// In fr, this message translates to:
  /// **'Part de la marque (%)'**
  String get adminDisputeShare;

  /// No description provided for @adminDisputeShareHint.
  ///
  /// In fr, this message translates to:
  /// **'Entre 0,01 et 99,99 ; le reste va au créateur.'**
  String get adminDisputeShareHint;

  /// No description provided for @adminDisputeShareInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Part invalide (de 0,01 à 99,99).'**
  String get adminDisputeShareInvalid;

  /// No description provided for @adminDisputeResolution.
  ///
  /// In fr, this message translates to:
  /// **'Décision motivée'**
  String get adminDisputeResolution;

  /// No description provided for @adminDisputeWarning.
  ///
  /// In fr, this message translates to:
  /// **'Décision définitive : le serveur rembourse ou libère les fonds.'**
  String get adminDisputeWarning;

  /// No description provided for @adminDisputeConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la décision'**
  String get adminDisputeConfirm;

  /// No description provided for @adminDisputeReasonLine.
  ///
  /// In fr, this message translates to:
  /// **'Motif : {reason}'**
  String adminDisputeReasonLine(String reason);

  /// No description provided for @adminDisputeResolutionLine.
  ///
  /// In fr, this message translates to:
  /// **'Décision : {text}'**
  String adminDisputeResolutionLine(String text);

  /// No description provided for @adminDisputeTargetCampaign.
  ///
  /// In fr, this message translates to:
  /// **'Campagne UGC'**
  String get adminDisputeTargetCampaign;

  /// No description provided for @adminRemoveCreator.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le créateur et rembourser'**
  String get adminRemoveCreator;

  /// No description provided for @adminRemoveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer ce créateur de la campagne ?'**
  String get adminRemoveTitle;

  /// No description provided for @adminRemoveBody.
  ///
  /// In fr, this message translates to:
  /// **'Sa part est remboursée en totalité à la marque, sans frais. Action définitive.'**
  String get adminRemoveBody;

  /// No description provided for @adminRemoveReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif du retrait'**
  String get adminRemoveReason;

  /// No description provided for @adminRemoveConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Retirer et rembourser'**
  String get adminRemoveConfirm;

  /// No description provided for @adminRemoveResult.
  ///
  /// In fr, this message translates to:
  /// **'Créateur retiré. Remboursement {status} : {amount}'**
  String adminRemoveResult(String status, String amount);

  /// No description provided for @adminMoreTitle.
  ///
  /// In fr, this message translates to:
  /// **'Plus'**
  String get adminMoreTitle;

  /// No description provided for @adminMoreCurated.
  ///
  /// In fr, this message translates to:
  /// **'Briefs sur mesure'**
  String get adminMoreCurated;

  /// No description provided for @adminMoreCuratedHint.
  ///
  /// In fr, this message translates to:
  /// **'Composer une équipe pour un brief en mode sur mesure.'**
  String get adminMoreCuratedHint;

  /// No description provided for @adminMoreCatalog.
  ///
  /// In fr, this message translates to:
  /// **'Fourchettes de tarifs'**
  String get adminMoreCatalog;

  /// No description provided for @adminMoreCatalogHint.
  ///
  /// In fr, this message translates to:
  /// **'Tarifs par rôle et par palier de budget.'**
  String get adminMoreCatalogHint;

  /// No description provided for @adminMoreSettings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres métier'**
  String get adminMoreSettings;

  /// No description provided for @adminMoreSettingsHint.
  ///
  /// In fr, this message translates to:
  /// **'Commission, délais, plafonds…'**
  String get adminMoreSettingsHint;

  /// No description provided for @adminMoreReports.
  ///
  /// In fr, this message translates to:
  /// **'Signalements'**
  String get adminMoreReports;

  /// No description provided for @adminMoreReportsHint.
  ///
  /// In fr, this message translates to:
  /// **'Messages et portfolios signalés.'**
  String get adminMoreReportsHint;

  /// No description provided for @adminMoreFiles.
  ///
  /// In fr, this message translates to:
  /// **'Fichiers'**
  String get adminMoreFiles;

  /// No description provided for @adminMoreFilesHint.
  ///
  /// In fr, this message translates to:
  /// **'Statut de l\'analyse antivirus.'**
  String get adminMoreFilesHint;

  /// No description provided for @adminMoreAudit.
  ///
  /// In fr, this message translates to:
  /// **'Journal d\'audit'**
  String get adminMoreAudit;

  /// No description provided for @adminMoreAuditHint.
  ///
  /// In fr, this message translates to:
  /// **'Actions sensibles, en lecture seule.'**
  String get adminMoreAuditHint;

  /// No description provided for @adminCuratedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Briefs sur mesure'**
  String get adminCuratedTitle;

  /// No description provided for @adminCuratedEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun brief à traiter.'**
  String get adminCuratedEmpty;

  /// No description provided for @adminCuratedCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer une équipe'**
  String get adminCuratedCreate;

  /// No description provided for @adminTeamTitle.
  ///
  /// In fr, this message translates to:
  /// **'Équipe sur mesure'**
  String get adminTeamTitle;

  /// No description provided for @adminTeamName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de l\'équipe'**
  String get adminTeamName;

  /// No description provided for @adminTeamNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Donnez un nom à l\'équipe.'**
  String get adminTeamNameRequired;

  /// No description provided for @adminTeamDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get adminTeamDescription;

  /// No description provided for @adminTeamMoodboard.
  ///
  /// In fr, this message translates to:
  /// **'Lien du moodboard'**
  String get adminTeamMoodboard;

  /// No description provided for @adminTeamMembers.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get adminTeamMembers;

  /// No description provided for @adminTeamNoMembers.
  ///
  /// In fr, this message translates to:
  /// **'Aucun membre pour le moment.'**
  String get adminTeamNoMembers;

  /// No description provided for @adminTeamNeedMembers.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez au moins un créateur.'**
  String get adminTeamNeedMembers;

  /// No description provided for @adminTeamAddMember.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un créateur'**
  String get adminTeamAddMember;

  /// No description provided for @adminTeamPickTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un créateur'**
  String get adminTeamPickTitle;

  /// No description provided for @adminTeamPickEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun créateur validé.'**
  String get adminTeamPickEmpty;

  /// No description provided for @adminTeamRemoveMember.
  ///
  /// In fr, this message translates to:
  /// **'Retirer ce membre'**
  String get adminTeamRemoveMember;

  /// No description provided for @adminTeamSave.
  ///
  /// In fr, this message translates to:
  /// **'Créer l\'équipe'**
  String get adminTeamSave;

  /// No description provided for @adminTeamCreated.
  ///
  /// In fr, this message translates to:
  /// **'Équipe créée.'**
  String get adminTeamCreated;

  /// No description provided for @adminCatalogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fourchettes de tarifs'**
  String get adminCatalogTitle;

  /// No description provided for @adminCatalogHint.
  ///
  /// In fr, this message translates to:
  /// **'Une fourchette par rôle et par palier de budget.'**
  String get adminCatalogHint;

  /// No description provided for @adminCatalogMin.
  ///
  /// In fr, this message translates to:
  /// **'Minimum'**
  String get adminCatalogMin;

  /// No description provided for @adminCatalogMax.
  ///
  /// In fr, this message translates to:
  /// **'Maximum'**
  String get adminCatalogMax;

  /// No description provided for @adminCatalogSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer ce rôle'**
  String get adminCatalogSave;

  /// No description provided for @adminCatalogSaved.
  ///
  /// In fr, this message translates to:
  /// **'Fourchettes enregistrées.'**
  String get adminCatalogSaved;

  /// No description provided for @adminCatalogInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez les montants : le minimum ne dépasse pas le maximum.'**
  String get adminCatalogInvalid;

  /// No description provided for @adminSettingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres métier'**
  String get adminSettingsTitle;

  /// No description provided for @adminSettingsHint.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur n\'expose pas les valeurs actuelles : saisissez la nouvelle valeur. Chaque modification est auditée.'**
  String get adminSettingsHint;

  /// No description provided for @adminSettingKey.
  ///
  /// In fr, this message translates to:
  /// **'Paramètre'**
  String get adminSettingKey;

  /// No description provided for @adminSettingOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre paramètre (clé exacte)'**
  String get adminSettingOther;

  /// No description provided for @adminSettingOtherKey.
  ///
  /// In fr, this message translates to:
  /// **'Clé du paramètre'**
  String get adminSettingOtherKey;

  /// No description provided for @adminSettingValue.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle valeur'**
  String get adminSettingValue;

  /// No description provided for @adminSettingValueRequired.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez une valeur.'**
  String get adminSettingValueRequired;

  /// No description provided for @adminSettingKeyRequired.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez la clé du paramètre.'**
  String get adminSettingKeyRequired;

  /// No description provided for @adminSettingSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer le paramètre'**
  String get adminSettingSave;

  /// No description provided for @adminSettingSaved.
  ///
  /// In fr, this message translates to:
  /// **'Paramètre « {key} » enregistré : {value}.'**
  String adminSettingSaved(String key, String value);

  /// No description provided for @adminSettingInviteExpiry.
  ///
  /// In fr, this message translates to:
  /// **'Validité d\'une invitation (heures)'**
  String get adminSettingInviteExpiry;

  /// No description provided for @adminSettingMaxRevisions.
  ///
  /// In fr, this message translates to:
  /// **'Révisions maximum par livrable'**
  String get adminSettingMaxRevisions;

  /// No description provided for @adminSettingAutoApprove.
  ///
  /// In fr, this message translates to:
  /// **'Approbation automatique (jours)'**
  String get adminSettingAutoApprove;

  /// No description provided for @adminSettingPlatformFee.
  ///
  /// In fr, this message translates to:
  /// **'Commission de la plateforme (%)'**
  String get adminSettingPlatformFee;

  /// No description provided for @adminSettingCancellationFee.
  ///
  /// In fr, this message translates to:
  /// **'Frais de traitement d\'une annulation (%)'**
  String get adminSettingCancellationFee;

  /// No description provided for @adminSettingDeadlineReminder.
  ///
  /// In fr, this message translates to:
  /// **'Rappel avant échéance (heures)'**
  String get adminSettingDeadlineReminder;

  /// No description provided for @adminSettingLoginAttempts.
  ///
  /// In fr, this message translates to:
  /// **'Tentatives de connexion avant blocage'**
  String get adminSettingLoginAttempts;

  /// No description provided for @adminSettingLoginLock.
  ///
  /// In fr, this message translates to:
  /// **'Durée du blocage (minutes)'**
  String get adminSettingLoginLock;

  /// No description provided for @adminSettingBulkOffers.
  ///
  /// In fr, this message translates to:
  /// **'Offres envoyées par minute'**
  String get adminSettingBulkOffers;

  /// No description provided for @adminSettingAiEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Assistant IA activé (true ou false)'**
  String get adminSettingAiEnabled;

  /// No description provided for @adminReportsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signalements'**
  String get adminReportsTitle;

  /// No description provided for @adminReportsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun signalement.'**
  String get adminReportsEmpty;

  /// No description provided for @adminReportStatusOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvert'**
  String get adminReportStatusOpen;

  /// No description provided for @adminReportStatusActioned.
  ///
  /// In fr, this message translates to:
  /// **'Traité'**
  String get adminReportStatusActioned;

  /// No description provided for @adminReportStatusDismissed.
  ///
  /// In fr, this message translates to:
  /// **'Rejeté'**
  String get adminReportStatusDismissed;

  /// No description provided for @adminReportTargetMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get adminReportTargetMessage;

  /// No description provided for @adminReportTargetPortfolio.
  ///
  /// In fr, this message translates to:
  /// **'Élément de portfolio'**
  String get adminReportTargetPortfolio;

  /// No description provided for @adminReportDismiss.
  ///
  /// In fr, this message translates to:
  /// **'Rejeter'**
  String get adminReportDismiss;

  /// No description provided for @adminReportRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le contenu'**
  String get adminReportRemove;

  /// No description provided for @adminReportDismissTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rejeter ce signalement ?'**
  String get adminReportDismissTitle;

  /// No description provided for @adminReportRemoveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le contenu signalé ?'**
  String get adminReportRemoveTitle;

  /// No description provided for @adminReportNote.
  ///
  /// In fr, this message translates to:
  /// **'Note'**
  String get adminReportNote;

  /// No description provided for @adminReportNoteRequired.
  ///
  /// In fr, this message translates to:
  /// **'Un motif est obligatoire pour retirer un contenu.'**
  String get adminReportNoteRequired;

  /// No description provided for @adminReportNoteLine.
  ///
  /// In fr, this message translates to:
  /// **'Note : {note}'**
  String adminReportNoteLine(String note);

  /// No description provided for @adminFilesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fichiers'**
  String get adminFilesTitle;

  /// No description provided for @adminFilesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun fichier.'**
  String get adminFilesEmpty;

  /// No description provided for @adminFileScanPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get adminFileScanPending;

  /// No description provided for @adminFileScanClean.
  ///
  /// In fr, this message translates to:
  /// **'Sain'**
  String get adminFileScanClean;

  /// No description provided for @adminFileScanInfected.
  ///
  /// In fr, this message translates to:
  /// **'Infecté'**
  String get adminFileScanInfected;

  /// No description provided for @adminFileScanError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur d\'analyse'**
  String get adminFileScanError;

  /// No description provided for @adminFileRescan.
  ///
  /// In fr, this message translates to:
  /// **'Relancer l\'analyse'**
  String get adminFileRescan;

  /// No description provided for @adminFilePurposePortfolio.
  ///
  /// In fr, this message translates to:
  /// **'Portfolio'**
  String get adminFilePurposePortfolio;

  /// No description provided for @adminFilePurposeDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Livraison'**
  String get adminFilePurposeDelivery;

  /// No description provided for @adminFilePurposeUgc.
  ///
  /// In fr, this message translates to:
  /// **'Contenu UGC'**
  String get adminFilePurposeUgc;

  /// No description provided for @adminFilePurposeChat.
  ///
  /// In fr, this message translates to:
  /// **'Messagerie'**
  String get adminFilePurposeChat;

  /// No description provided for @adminFileSizeKb.
  ///
  /// In fr, this message translates to:
  /// **'{value} Ko'**
  String adminFileSizeKb(String value);

  /// No description provided for @adminFileSizeMb.
  ///
  /// In fr, this message translates to:
  /// **'{value} Mo'**
  String adminFileSizeMb(String value);

  /// No description provided for @adminFileAttempts.
  ///
  /// In fr, this message translates to:
  /// **'Analyses tentées : {count}'**
  String adminFileAttempts(int count);

  /// No description provided for @adminAuditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Journal d\'audit'**
  String get adminAuditTitle;

  /// No description provided for @adminAuditEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune entrée.'**
  String get adminAuditEmpty;

  /// No description provided for @adminAuditEntityType.
  ///
  /// In fr, this message translates to:
  /// **'Type d\'entité'**
  String get adminAuditEntityType;

  /// No description provided for @adminAuditEntityId.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant de l\'entité'**
  String get adminAuditEntityId;

  /// No description provided for @adminAuditFilter.
  ///
  /// In fr, this message translates to:
  /// **'Filtrer'**
  String get adminAuditFilter;

  /// No description provided for @adminAuditClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer le filtre'**
  String get adminAuditClear;

  /// No description provided for @adminAuditBefore.
  ///
  /// In fr, this message translates to:
  /// **'Avant'**
  String get adminAuditBefore;

  /// No description provided for @adminAuditAfter.
  ///
  /// In fr, this message translates to:
  /// **'Après'**
  String get adminAuditAfter;

  /// No description provided for @adminAuditActor.
  ///
  /// In fr, this message translates to:
  /// **'Acteur {id}'**
  String adminAuditActor(String id);

  /// No description provided for @errorNothingInEscrow.
  ///
  /// In fr, this message translates to:
  /// **'Il ne reste rien en séquestre à rembourser.'**
  String get errorNothingInEscrow;

  /// No description provided for @errorRefundExceedsBalance.
  ///
  /// In fr, this message translates to:
  /// **'Le montant dépasse ce qui reste en séquestre.'**
  String get errorRefundExceedsBalance;

  /// No description provided for @errorRefundFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le remboursement a échoué auprès du prestataire de paiement.'**
  String get errorRefundFailed;

  /// No description provided for @errorPaymentNotRefundable.
  ///
  /// In fr, this message translates to:
  /// **'Ce paiement ne peut pas être remboursé.'**
  String get errorPaymentNotRefundable;

  /// No description provided for @errorPaymentRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Ce paiement est déjà remboursé.'**
  String get errorPaymentRefunded;

  /// No description provided for @errorDisputeResolved.
  ///
  /// In fr, this message translates to:
  /// **'Ce litige est déjà tranché.'**
  String get errorDisputeResolved;

  /// No description provided for @errorDisputeUnderReview.
  ///
  /// In fr, this message translates to:
  /// **'Ce litige est déjà pris en charge.'**
  String get errorDisputeUnderReview;

  /// No description provided for @errorReportAlreadyResolved.
  ///
  /// In fr, this message translates to:
  /// **'Ce signalement est déjà traité.'**
  String get errorReportAlreadyResolved;

  /// No description provided for @errorContentRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Ce contenu a déjà été retiré.'**
  String get errorContentRemoved;

  /// No description provided for @errorUgcCreatorRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Ce créateur a déjà été remboursé.'**
  String get errorUgcCreatorRefunded;

  /// No description provided for @errorAlreadyRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Ce créateur est déjà retiré de la campagne.'**
  String get errorAlreadyRemoved;

  /// No description provided for @errorInvalidArgument.
  ///
  /// In fr, this message translates to:
  /// **'La demande est invalide.'**
  String get errorInvalidArgument;

  /// No description provided for @settingsPreferences.
  ///
  /// In fr, this message translates to:
  /// **'Affichage'**
  String get settingsPreferences;

  /// No description provided for @settingsLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In fr, this message translates to:
  /// **'Langue du système'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageFr.
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get settingsLanguageFr;

  /// No description provided for @settingsLanguageEn.
  ///
  /// In fr, this message translates to:
  /// **'English'**
  String get settingsLanguageEn;

  /// No description provided for @settingsTheme.
  ///
  /// In fr, this message translates to:
  /// **'Thème'**
  String get settingsTheme;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get settingsThemeDark;

  /// No description provided for @settingsMyAccount.
  ///
  /// In fr, this message translates to:
  /// **'Mes informations'**
  String get settingsMyAccount;

  /// No description provided for @settingsMyAccountHint.
  ///
  /// In fr, this message translates to:
  /// **'Prénom, nom et téléphone.'**
  String get settingsMyAccountHint;

  /// No description provided for @settingsData.
  ///
  /// In fr, this message translates to:
  /// **'Mes données'**
  String get settingsData;

  /// No description provided for @settingsExport.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger mes données'**
  String get settingsExport;

  /// No description provided for @settingsExportHint.
  ///
  /// In fr, this message translates to:
  /// **'Un fichier JSON avec toutes vos données personnelles.'**
  String get settingsExportHint;

  /// No description provided for @settingsExportDone.
  ///
  /// In fr, this message translates to:
  /// **'Fichier enregistré.'**
  String get settingsExportDone;

  /// No description provided for @settingsDanger.
  ///
  /// In fr, this message translates to:
  /// **'Zone sensible'**
  String get settingsDanger;

  /// No description provided for @settingsDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get settingsDelete;

  /// No description provided for @settingsDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer votre compte ?'**
  String get settingsDeleteTitle;

  /// No description provided for @settingsDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte sera anonymisé : action définitive. Elle est refusée tant que des réservations, des campagnes ou des fonds sont en cours.'**
  String get settingsDeleteBody;

  /// No description provided for @settingsDeletePassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe pour confirmer'**
  String get settingsDeletePassword;

  /// No description provided for @settingsDeleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement'**
  String get settingsDeleteConfirm;

  /// No description provided for @settingsDeleteBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Suppression impossible pour le moment :'**
  String get settingsDeleteBlocked;

  /// No description provided for @accountObligationBookings.
  ///
  /// In fr, this message translates to:
  /// **'Des réservations sont en cours.'**
  String get accountObligationBookings;

  /// No description provided for @accountObligationCampaigns.
  ///
  /// In fr, this message translates to:
  /// **'Des campagnes sont en cours.'**
  String get accountObligationCampaigns;

  /// No description provided for @accountObligationFunds.
  ///
  /// In fr, this message translates to:
  /// **'Des fonds sont encore en séquestre.'**
  String get accountObligationFunds;

  /// No description provided for @accountObligationUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Un engagement est en cours.'**
  String get accountObligationUnknown;

  /// No description provided for @accountTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes informations'**
  String get accountTitle;

  /// No description provided for @accountFirstName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get accountFirstName;

  /// No description provided for @accountLastName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get accountLastName;

  /// No description provided for @accountPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get accountPhone;

  /// No description provided for @accountSaved.
  ///
  /// In fr, this message translates to:
  /// **'Informations enregistrées.'**
  String get accountSaved;

  /// No description provided for @errorInvalidPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe incorrect.'**
  String get errorInvalidPassword;

  /// No description provided for @notifPrefsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifPrefsTitle;

  /// No description provided for @notifPrefsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez comment être prévenu pour chaque type d’événement. Les e-mails et les notifications push arrivent même quand l’app est fermée.'**
  String get notifPrefsIntro;

  /// No description provided for @notifGroupMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get notifGroupMessages;

  /// No description provided for @notifGroupMessagesHint.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau message dans une conversation.'**
  String get notifGroupMessagesHint;

  /// No description provided for @notifGroupBookings.
  ///
  /// In fr, this message translates to:
  /// **'Réservations'**
  String get notifGroupBookings;

  /// No description provided for @notifGroupBookingsHint.
  ///
  /// In fr, this message translates to:
  /// **'Invitations, réponses de l’équipe, confirmation, annulation et rappels d’échéance.'**
  String get notifGroupBookingsHint;

  /// No description provided for @notifGroupDeliveries.
  ///
  /// In fr, this message translates to:
  /// **'Livraisons'**
  String get notifGroupDeliveries;

  /// No description provided for @notifGroupDeliveriesHint.
  ///
  /// In fr, this message translates to:
  /// **'Fichiers à relire, approuvés ou à reprendre.'**
  String get notifGroupDeliveriesHint;

  /// No description provided for @notifGroupPayments.
  ///
  /// In fr, this message translates to:
  /// **'Paiements'**
  String get notifGroupPayments;

  /// No description provided for @notifGroupPaymentsHint.
  ///
  /// In fr, this message translates to:
  /// **'Fonds libérés ou remboursés.'**
  String get notifGroupPaymentsHint;

  /// No description provided for @notifGroupCampaigns.
  ///
  /// In fr, this message translates to:
  /// **'Campagnes UGC'**
  String get notifGroupCampaigns;

  /// No description provided for @notifGroupCampaignsHint.
  ///
  /// In fr, this message translates to:
  /// **'Offres, activation, envoi du produit et contenus à relire.'**
  String get notifGroupCampaignsHint;

  /// No description provided for @notifGroupDisputes.
  ///
  /// In fr, this message translates to:
  /// **'Litiges et avis'**
  String get notifGroupDisputes;

  /// No description provided for @notifGroupDisputesHint.
  ///
  /// In fr, this message translates to:
  /// **'Ouverture et décision d’un litige, avis reçus.'**
  String get notifGroupDisputesHint;

  /// No description provided for @notifGroupAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte et modération'**
  String get notifGroupAccount;

  /// No description provided for @notifGroupAccountHint.
  ///
  /// In fr, this message translates to:
  /// **'Vérification du profil, fichiers refusés, signalements traités, réseau social à reconnecter.'**
  String get notifGroupAccountHint;

  /// No description provided for @notifChannelInApp.
  ///
  /// In fr, this message translates to:
  /// **'Dans l’app'**
  String get notifChannelInApp;

  /// No description provided for @notifChannelEmail.
  ///
  /// In fr, this message translates to:
  /// **'Par e-mail'**
  String get notifChannelEmail;

  /// No description provided for @notifChannelPush.
  ///
  /// In fr, this message translates to:
  /// **'Notification push'**
  String get notifChannelPush;

  /// No description provided for @settingsNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisir quoi recevoir, dans l’app, par e-mail ou en push.'**
  String get settingsNotificationsHint;

  /// No description provided for @disputeCampaignBody.
  ///
  /// In fr, this message translates to:
  /// **'Un litige gèle la part de ce créateur jusqu’à la décision de l’équipe YouGC. Les autres créateurs de la campagne continuent. Essayez d’abord d’en parler dans la discussion.'**
  String get disputeCampaignBody;

  /// No description provided for @disputeOpened.
  ///
  /// In fr, this message translates to:
  /// **'Litige ouvert. L’équipe YouGC va l’examiner.'**
  String get disputeOpened;

  /// No description provided for @myReportsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes signalements'**
  String get myReportsTitle;

  /// No description provided for @myReportsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Les contenus que vous avez signalés. L’équipe de modération les examine et décide.'**
  String get myReportsIntro;

  /// No description provided for @myReportsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Vous n’avez rien signalé.'**
  String get myReportsEmpty;

  /// No description provided for @myReportsSentOn.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé le {date}'**
  String myReportsSentOn(String date);

  /// No description provided for @myReportsStatusOpen.
  ///
  /// In fr, this message translates to:
  /// **'En cours d’examen'**
  String get myReportsStatusOpen;

  /// No description provided for @myReportsStatusActioned.
  ///
  /// In fr, this message translates to:
  /// **'Suite donnée'**
  String get myReportsStatusActioned;

  /// No description provided for @myReportsStatusDismissed.
  ///
  /// In fr, this message translates to:
  /// **'Sans suite'**
  String get myReportsStatusDismissed;

  /// No description provided for @settingsMyReports.
  ///
  /// In fr, this message translates to:
  /// **'Mes signalements'**
  String get settingsMyReports;

  /// No description provided for @settingsMyReportsHint.
  ///
  /// In fr, this message translates to:
  /// **'Voir où en sont les contenus que vous avez signalés.'**
  String get settingsMyReportsHint;

  /// No description provided for @earningsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes gains'**
  String get earningsTitle;

  /// No description provided for @earningsLinkHint.
  ///
  /// In fr, this message translates to:
  /// **'Montant reçu, en séquestre et commission, mission par mission.'**
  String get earningsLinkHint;

  /// No description provided for @earningsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Une part est bloquée dès que la marque a payé, puis versée quand son contenu est approuvé. Les montants viennent du serveur.'**
  String get earningsIntro;

  /// No description provided for @earningsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun gain pour l’instant : une part apparaît dès qu’une marque a payé une mission.'**
  String get earningsEmpty;

  /// No description provided for @earningsTotalReleased.
  ///
  /// In fr, this message translates to:
  /// **'Déjà reçu (net)'**
  String get earningsTotalReleased;

  /// No description provided for @earningsTotalInEscrow.
  ///
  /// In fr, this message translates to:
  /// **'Bloqué, à venir'**
  String get earningsTotalInEscrow;

  /// No description provided for @earningsTotalFees.
  ///
  /// In fr, this message translates to:
  /// **'Commission retenue'**
  String get earningsTotalFees;

  /// No description provided for @earningsTotalRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Rendu à la marque'**
  String get earningsTotalRefunded;

  /// No description provided for @earningsShares.
  ///
  /// In fr, this message translates to:
  /// **'Mes parts'**
  String get earningsShares;

  /// No description provided for @earningsMission.
  ///
  /// In fr, this message translates to:
  /// **'Mission'**
  String get earningsMission;

  /// No description provided for @earningsCampaign.
  ///
  /// In fr, this message translates to:
  /// **'Campagne : {name}'**
  String earningsCampaign(String name);

  /// No description provided for @earningsShareAmount.
  ///
  /// In fr, this message translates to:
  /// **'Part : {amount}'**
  String earningsShareAmount(String amount);

  /// No description provided for @earningsShareFee.
  ///
  /// In fr, this message translates to:
  /// **'Commission : {amount}'**
  String earningsShareFee(String amount);

  /// No description provided for @earningsShareNet.
  ///
  /// In fr, this message translates to:
  /// **'Net reçu : {amount}'**
  String earningsShareNet(String amount);

  /// No description provided for @earningsReleasedOn.
  ///
  /// In fr, this message translates to:
  /// **'Versée le {date}'**
  String earningsReleasedOn(String date);

  /// No description provided for @disputeHistoryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Litiges'**
  String get disputeHistoryTitle;

  /// No description provided for @disputeInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Un litige est en cours : les fonds restent gelés jusqu’à la décision de l’équipe YouGC.'**
  String get disputeInProgress;

  /// No description provided for @disputeOpenedOn.
  ///
  /// In fr, this message translates to:
  /// **'Litige ouvert le {date}'**
  String disputeOpenedOn(String date);

  /// No description provided for @disputeDecision.
  ///
  /// In fr, this message translates to:
  /// **'Décision : {text}'**
  String disputeDecision(String text);

  /// No description provided for @reviewsGivenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avis que vous avez donnés'**
  String get reviewsGivenTitle;

  /// No description provided for @reviewsReceivedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avis reçus'**
  String get reviewsReceivedTitle;

  /// No description provided for @reviewsRating.
  ///
  /// In fr, this message translates to:
  /// **'{rating}/5'**
  String reviewsRating(int rating);

  /// No description provided for @brandHeroSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Briefs, équipes de créateurs et campagnes UGC : lancez votre prochain contenu en quelques minutes.'**
  String get brandHeroSubtitle;

  /// No description provided for @brandHomeUgcHint.
  ///
  /// In fr, this message translates to:
  /// **'Faites créer des contenus par 10 à 120 créateurs'**
  String get brandHomeUgcHint;

  /// No description provided for @brandHomeCatalogHint.
  ///
  /// In fr, this message translates to:
  /// **'Découvrez les types de production et leurs tarifs'**
  String get brandHomeCatalogHint;

  /// No description provided for @creatorHeroSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos invitations, vos missions et vos gains, au même endroit.'**
  String get creatorHeroSubtitle;

  /// No description provided for @creatorHomeEarningsHint.
  ///
  /// In fr, this message translates to:
  /// **'Suivez ce qui est payé, en attente et libéré'**
  String get creatorHomeEarningsHint;

  /// No description provided for @creatorHomeMissionsHint.
  ///
  /// In fr, this message translates to:
  /// **'Vos réservations en cours et passées'**
  String get creatorHomeMissionsHint;

  /// No description provided for @creatorHomeOffersHint.
  ///
  /// In fr, this message translates to:
  /// **'Les campagnes qui vous ont choisi'**
  String get creatorHomeOffersHint;

  /// No description provided for @settingsLanguageAr.
  ///
  /// In fr, this message translates to:
  /// **'العربية'**
  String get settingsLanguageAr;

  /// No description provided for @adminHeroSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vue d’ensemble : créateurs à valider, litiges et flux d’argent de la plateforme.'**
  String get adminHeroSubtitle;

  /// No description provided for @marketUnknownStatus.
  ///
  /// In fr, this message translates to:
  /// **'Inconnu'**
  String get marketUnknownStatus;

  /// No description provided for @marketFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get marketFilterAll;

  /// No description provided for @marketAnyRole.
  ///
  /// In fr, this message translates to:
  /// **'Tous les métiers'**
  String get marketAnyRole;

  /// No description provided for @marketSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher par mot-clé'**
  String get marketSearchHint;

  /// No description provided for @marketSearchAction.
  ///
  /// In fr, this message translates to:
  /// **'Lancer la recherche'**
  String get marketSearchAction;

  /// No description provided for @marketDateClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer la date'**
  String get marketDateClear;

  /// No description provided for @marketOpenBooking.
  ///
  /// In fr, this message translates to:
  /// **'Voir la réservation'**
  String get marketOpenBooking;

  /// No description provided for @marketFromPrice.
  ///
  /// In fr, this message translates to:
  /// **'À partir de {price}'**
  String marketFromPrice(String price);

  /// No description provided for @marketDeliveryDays.
  ///
  /// In fr, this message translates to:
  /// **'{days, plural, =1{Livraison en 1 jour} other{Livraison en {days} jours}}'**
  String marketDeliveryDays(int days);

  /// No description provided for @marketRevisions.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Sans révision} =1{1 révision} other{{count} révisions}}'**
  String marketRevisions(int count);

  /// No description provided for @jobStatusOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouverte'**
  String get jobStatusOpen;

  /// No description provided for @jobStatusClosed.
  ///
  /// In fr, this message translates to:
  /// **'Fermée aux candidatures'**
  String get jobStatusClosed;

  /// No description provided for @jobStatusFilled.
  ///
  /// In fr, this message translates to:
  /// **'Pourvue'**
  String get jobStatusFilled;

  /// No description provided for @jobStatusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get jobStatusCancelled;

  /// No description provided for @brandJobsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes missions'**
  String get brandJobsTitle;

  /// No description provided for @brandHomeJobsHint.
  ///
  /// In fr, this message translates to:
  /// **'Publiez une mission et choisissez parmi les candidatures.'**
  String get brandHomeJobsHint;

  /// No description provided for @brandJobsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune mission publiée'**
  String get brandJobsEmpty;

  /// No description provided for @brandJobsEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez votre besoin : les créateurs vous proposent leur prix et leur délai.'**
  String get brandJobsEmptyHint;

  /// No description provided for @jobNew.
  ///
  /// In fr, this message translates to:
  /// **'Publier une mission'**
  String get jobNew;

  /// No description provided for @jobFormNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle mission'**
  String get jobFormNewTitle;

  /// No description provided for @jobFormEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la mission'**
  String get jobFormEditTitle;

  /// No description provided for @jobFieldTitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre de la mission'**
  String get jobFieldTitle;

  /// No description provided for @jobFieldDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description du besoin'**
  String get jobFieldDescription;

  /// No description provided for @jobFieldDescriptionHint.
  ///
  /// In fr, this message translates to:
  /// **'Livrables attendus, ton, références, contraintes…'**
  String get jobFieldDescriptionHint;

  /// No description provided for @jobFieldRole.
  ///
  /// In fr, this message translates to:
  /// **'Métier recherché'**
  String get jobFieldRole;

  /// No description provided for @jobFieldCategory.
  ///
  /// In fr, this message translates to:
  /// **'Type de production'**
  String get jobFieldCategory;

  /// No description provided for @jobFieldBudgetMin.
  ///
  /// In fr, this message translates to:
  /// **'Budget minimum'**
  String get jobFieldBudgetMin;

  /// No description provided for @jobFieldBudgetMax.
  ///
  /// In fr, this message translates to:
  /// **'Budget maximum'**
  String get jobFieldBudgetMax;

  /// No description provided for @jobFieldLocation.
  ///
  /// In fr, this message translates to:
  /// **'Lieu'**
  String get jobFieldLocation;

  /// No description provided for @jobFieldRemote.
  ///
  /// In fr, this message translates to:
  /// **'Possible à distance'**
  String get jobFieldRemote;

  /// No description provided for @jobFieldApplyUntil.
  ///
  /// In fr, this message translates to:
  /// **'Candidatures jusqu\'au'**
  String get jobFieldApplyUntil;

  /// No description provided for @jobFieldDueDate.
  ///
  /// In fr, this message translates to:
  /// **'Livraison souhaitée le'**
  String get jobFieldDueDate;

  /// No description provided for @jobPublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get jobPublish;

  /// No description provided for @jobSaved.
  ///
  /// In fr, this message translates to:
  /// **'Mission enregistrée.'**
  String get jobSaved;

  /// No description provided for @jobDetailTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mission'**
  String get jobDetailTitle;

  /// No description provided for @jobNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Cette mission est introuvable.'**
  String get jobNotFound;

  /// No description provided for @jobNotOpen.
  ///
  /// In fr, this message translates to:
  /// **'Cette mission n\'accepte plus de candidatures.'**
  String get jobNotOpen;

  /// No description provided for @jobBudgetLine.
  ///
  /// In fr, this message translates to:
  /// **'Budget : {range}'**
  String jobBudgetLine(String range);

  /// No description provided for @jobApplyUntilLine.
  ///
  /// In fr, this message translates to:
  /// **'Candidatures jusqu\'au {date}'**
  String jobApplyUntilLine(String date);

  /// No description provided for @jobRemote.
  ///
  /// In fr, this message translates to:
  /// **'À distance possible'**
  String get jobRemote;

  /// No description provided for @jobApplicationCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune candidature} =1{1 candidature} other{{count} candidatures}}'**
  String jobApplicationCount(int count);

  /// No description provided for @jobApplicationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Candidatures ({count})'**
  String jobApplicationsTitle(int count);

  /// No description provided for @jobApplicationsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune candidature pour l\'instant.'**
  String get jobApplicationsEmpty;

  /// No description provided for @jobEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get jobEdit;

  /// No description provided for @jobClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer aux candidatures'**
  String get jobClose;

  /// No description provided for @jobReopen.
  ///
  /// In fr, this message translates to:
  /// **'Rouvrir'**
  String get jobReopen;

  /// No description provided for @jobCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la mission'**
  String get jobCancel;

  /// No description provided for @jobCloseConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fermer aux candidatures ?'**
  String get jobCloseConfirmTitle;

  /// No description provided for @jobCloseConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Plus aucun créateur ne pourra postuler. Vous pourrez la rouvrir.'**
  String get jobCloseConfirmBody;

  /// No description provided for @jobCancelConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la mission ?'**
  String get jobCancelConfirmTitle;

  /// No description provided for @jobCancelConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'La mission disparaît des recherches et les candidats en sont informés. Cette action est définitive.'**
  String get jobCancelConfirmBody;

  /// No description provided for @jobBoardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Missions à pourvoir'**
  String get jobBoardTitle;

  /// No description provided for @creatorHomeJobsHint.
  ///
  /// In fr, this message translates to:
  /// **'Postulez aux missions publiées par les marques.'**
  String get creatorHomeJobsHint;

  /// No description provided for @jobBoardEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune mission ne correspond'**
  String get jobBoardEmpty;

  /// No description provided for @jobBoardEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Changez de métier ou de mot-clé, ou revenez plus tard.'**
  String get jobBoardEmptyHint;

  /// No description provided for @applicationStatusSubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Envoyée'**
  String get applicationStatusSubmitted;

  /// No description provided for @applicationStatusShortlisted.
  ///
  /// In fr, this message translates to:
  /// **'Présélectionnée'**
  String get applicationStatusShortlisted;

  /// No description provided for @applicationStatusAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Retenue'**
  String get applicationStatusAccepted;

  /// No description provided for @applicationStatusRejected.
  ///
  /// In fr, this message translates to:
  /// **'Non retenue'**
  String get applicationStatusRejected;

  /// No description provided for @applicationStatusWithdrawn.
  ///
  /// In fr, this message translates to:
  /// **'Retirée'**
  String get applicationStatusWithdrawn;

  /// No description provided for @applicationSortReceived.
  ///
  /// In fr, this message translates to:
  /// **'Plus récentes'**
  String get applicationSortReceived;

  /// No description provided for @applicationSortPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix croissant'**
  String get applicationSortPrice;

  /// No description provided for @applicationSortDelay.
  ///
  /// In fr, this message translates to:
  /// **'Délai le plus court'**
  String get applicationSortDelay;

  /// No description provided for @applicationShortlist.
  ///
  /// In fr, this message translates to:
  /// **'Présélectionner'**
  String get applicationShortlist;

  /// No description provided for @applicationReject.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get applicationReject;

  /// No description provided for @applicationHire.
  ///
  /// In fr, this message translates to:
  /// **'Retenir'**
  String get applicationHire;

  /// No description provided for @applicationHireConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retenir ce créateur ?'**
  String get applicationHireConfirmTitle;

  /// No description provided for @applicationHireConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Une réservation est créée au prix proposé, que vous réglez ensuite en séquestre. La mission est fermée et les autres candidats sont refusés.'**
  String get applicationHireConfirmBody;

  /// No description provided for @applicationRejectConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refuser cette candidature ?'**
  String get applicationRejectConfirmTitle;

  /// No description provided for @applicationRejectConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Le créateur en est informé. Cette action est définitive.'**
  String get applicationRejectConfirmBody;

  /// No description provided for @applicationMine.
  ///
  /// In fr, this message translates to:
  /// **'Ma candidature'**
  String get applicationMine;

  /// No description provided for @applicationWithdraw.
  ///
  /// In fr, this message translates to:
  /// **'Retirer ma candidature'**
  String get applicationWithdraw;

  /// No description provided for @applicationWithdrawConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer votre candidature ?'**
  String get applicationWithdrawConfirmTitle;

  /// No description provided for @applicationWithdrawConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'La marque ne la verra plus. Vous ne pourrez pas postuler de nouveau à cette mission.'**
  String get applicationWithdrawConfirmBody;

  /// No description provided for @applyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Postuler'**
  String get applyTitle;

  /// No description provided for @applyHint.
  ///
  /// In fr, this message translates to:
  /// **'Proposez votre prix, votre délai et dites pourquoi vous êtes la bonne personne.'**
  String get applyHint;

  /// No description provided for @applyFieldPrice.
  ///
  /// In fr, this message translates to:
  /// **'Votre prix'**
  String get applyFieldPrice;

  /// No description provided for @applyFieldDays.
  ///
  /// In fr, this message translates to:
  /// **'Délai (jours)'**
  String get applyFieldDays;

  /// No description provided for @applyFieldMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message à la marque'**
  String get applyFieldMessage;

  /// No description provided for @applySubmit.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer ma candidature'**
  String get applySubmit;

  /// No description provided for @applySent.
  ///
  /// In fr, this message translates to:
  /// **'Candidature envoyée.'**
  String get applySent;

  /// No description provided for @myApplicationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes candidatures'**
  String get myApplicationsTitle;

  /// No description provided for @myApplicationsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune candidature'**
  String get myApplicationsEmpty;

  /// No description provided for @myApplicationsEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Les missions auxquelles vous postulez apparaissent ici.'**
  String get myApplicationsEmptyHint;

  /// No description provided for @gigStatusDraft.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon'**
  String get gigStatusDraft;

  /// No description provided for @gigStatusActive.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get gigStatusActive;

  /// No description provided for @gigStatusPaused.
  ///
  /// In fr, this message translates to:
  /// **'En pause'**
  String get gigStatusPaused;

  /// No description provided for @gigStatusArchived.
  ///
  /// In fr, this message translates to:
  /// **'Archivé'**
  String get gigStatusArchived;

  /// No description provided for @gigTierBasic.
  ///
  /// In fr, this message translates to:
  /// **'Basique'**
  String get gigTierBasic;

  /// No description provided for @gigTierStandard.
  ///
  /// In fr, this message translates to:
  /// **'Standard'**
  String get gigTierStandard;

  /// No description provided for @gigTierPremium.
  ///
  /// In fr, this message translates to:
  /// **'Premium'**
  String get gigTierPremium;

  /// No description provided for @gigsBrowseTitle.
  ///
  /// In fr, this message translates to:
  /// **'Services au forfait'**
  String get gigsBrowseTitle;

  /// No description provided for @brandHomeGigsHint.
  ///
  /// In fr, this message translates to:
  /// **'Commandez en un clic une prestation à prix fixe.'**
  String get brandHomeGigsHint;

  /// No description provided for @gigsBrowseEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun service pour l\'instant'**
  String get gigsBrowseEmpty;

  /// No description provided for @gigsBrowseEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Changez de métier ou de mot-clé, ou revenez plus tard.'**
  String get gigsBrowseEmptyHint;

  /// No description provided for @gigsMineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes services'**
  String get gigsMineTitle;

  /// No description provided for @creatorHomeGigsHint.
  ///
  /// In fr, this message translates to:
  /// **'Proposez des prestations à prix fixe, avec leurs formules.'**
  String get creatorHomeGigsHint;

  /// No description provided for @gigsMineEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun service'**
  String get gigsMineEmpty;

  /// No description provided for @gigsMineEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Créez un service : les marques le commandent sans négocier.'**
  String get gigsMineEmptyHint;

  /// No description provided for @gigNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau service'**
  String get gigNew;

  /// No description provided for @gigDetailTitle.
  ///
  /// In fr, this message translates to:
  /// **'Service'**
  String get gigDetailTitle;

  /// No description provided for @gigNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Ce service est introuvable.'**
  String get gigNotFound;

  /// No description provided for @gigOrdersCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 commande} other{{count} commandes}}'**
  String gigOrdersCount(int count);

  /// No description provided for @gigFormNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau service'**
  String get gigFormNewTitle;

  /// No description provided for @gigFormEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le service'**
  String get gigFormEditTitle;

  /// No description provided for @gigFieldTitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre du service'**
  String get gigFieldTitle;

  /// No description provided for @gigFieldDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get gigFieldDescription;

  /// No description provided for @gigFieldDescriptionHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous livrez, votre méthode, ce qui est inclus.'**
  String get gigFieldDescriptionHint;

  /// No description provided for @gigFieldRole.
  ///
  /// In fr, this message translates to:
  /// **'Métier'**
  String get gigFieldRole;

  /// No description provided for @gigFieldCategory.
  ///
  /// In fr, this message translates to:
  /// **'Type de production'**
  String get gigFieldCategory;

  /// No description provided for @gigPackagesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Formules'**
  String get gigPackagesTitle;

  /// No description provided for @gigPackagesHint.
  ///
  /// In fr, this message translates to:
  /// **'Proposez de une à trois formules. Chacune a son prix, son délai et son nombre de révisions.'**
  String get gigPackagesHint;

  /// No description provided for @gigPackagesRequired.
  ///
  /// In fr, this message translates to:
  /// **'Activez au moins une formule.'**
  String get gigPackagesRequired;

  /// No description provided for @gigPackageName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la formule'**
  String get gigPackageName;

  /// No description provided for @gigPackageDescription.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui est inclus'**
  String get gigPackageDescription;

  /// No description provided for @gigPackagePrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix'**
  String get gigPackagePrice;

  /// No description provided for @gigPackageDays.
  ///
  /// In fr, this message translates to:
  /// **'Délai (jours)'**
  String get gigPackageDays;

  /// No description provided for @gigPackageRevisions.
  ///
  /// In fr, this message translates to:
  /// **'Révisions'**
  String get gigPackageRevisions;

  /// No description provided for @gigSaved.
  ///
  /// In fr, this message translates to:
  /// **'Service enregistré.'**
  String get gigSaved;

  /// No description provided for @gigEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get gigEdit;

  /// No description provided for @gigPublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get gigPublish;

  /// No description provided for @gigPause.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en pause'**
  String get gigPause;

  /// No description provided for @gigArchive.
  ///
  /// In fr, this message translates to:
  /// **'Archiver'**
  String get gigArchive;

  /// No description provided for @gigArchiveConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Archiver ce service ?'**
  String get gigArchiveConfirmTitle;

  /// No description provided for @gigArchiveConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Il n\'est plus proposé et ne peut plus être modifié. Les commandes en cours ne changent pas.'**
  String get gigArchiveConfirmBody;

  /// No description provided for @gigNotOrderable.
  ///
  /// In fr, this message translates to:
  /// **'Ce service n\'est pas disponible à la commande.'**
  String get gigNotOrderable;

  /// No description provided for @gigChoosePackage.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez une formule pour commander.'**
  String get gigChoosePackage;

  /// No description provided for @gigOrder.
  ///
  /// In fr, this message translates to:
  /// **'Commander'**
  String get gigOrder;

  /// No description provided for @gigOrderRequirements.
  ///
  /// In fr, this message translates to:
  /// **'Vos consignes'**
  String get gigOrderRequirements;

  /// No description provided for @gigOrderRequirementsHint.
  ///
  /// In fr, this message translates to:
  /// **'Produit, ton, références, délais particuliers…'**
  String get gigOrderRequirementsHint;

  /// No description provided for @gigOrderConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commander cette formule ?'**
  String get gigOrderConfirmTitle;

  /// No description provided for @gigOrderConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'La formule « {name} » est commandée pour {price}. Une réservation est créée : vous la réglez ensuite en séquestre.'**
  String gigOrderConfirmBody(String name, String price);

  /// No description provided for @creatorPublicGigs.
  ///
  /// In fr, this message translates to:
  /// **'Services au forfait'**
  String get creatorPublicGigs;

  /// No description provided for @quoteStatusRequested.
  ///
  /// In fr, this message translates to:
  /// **'Demandé'**
  String get quoteStatusRequested;

  /// No description provided for @quoteStatusOffered.
  ///
  /// In fr, this message translates to:
  /// **'Offre reçue'**
  String get quoteStatusOffered;

  /// No description provided for @quoteStatusAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Accepté'**
  String get quoteStatusAccepted;

  /// No description provided for @quoteStatusDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Refusé'**
  String get quoteStatusDeclined;

  /// No description provided for @quoteStatusWithdrawn.
  ///
  /// In fr, this message translates to:
  /// **'Retiré'**
  String get quoteStatusWithdrawn;

  /// No description provided for @quoteStatusExpired.
  ///
  /// In fr, this message translates to:
  /// **'Offre expirée'**
  String get quoteStatusExpired;

  /// No description provided for @quotesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Devis'**
  String get quotesTitle;

  /// No description provided for @brandHomeQuotesHint.
  ///
  /// In fr, this message translates to:
  /// **'Demandez une offre sur mesure à un créateur et négociez dans le chat.'**
  String get brandHomeQuotesHint;

  /// No description provided for @creatorHomeQuotesHint.
  ///
  /// In fr, this message translates to:
  /// **'Répondez aux demandes de devis des marques.'**
  String get creatorHomeQuotesHint;

  /// No description provided for @quotesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun devis'**
  String get quotesEmpty;

  /// No description provided for @quotesEmptyHintBrand.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrez le profil d\'un créateur et demandez-lui un devis.'**
  String get quotesEmptyHintBrand;

  /// No description provided for @quotesEmptyHintCreator.
  ///
  /// In fr, this message translates to:
  /// **'Les demandes de devis des marques apparaissent ici.'**
  String get quotesEmptyHintCreator;

  /// No description provided for @quoteValidUntil.
  ///
  /// In fr, this message translates to:
  /// **'Offre valable jusqu\'au {date}'**
  String quoteValidUntil(String date);

  /// No description provided for @quoteDetailTitle.
  ///
  /// In fr, this message translates to:
  /// **'Devis'**
  String get quoteDetailTitle;

  /// No description provided for @quoteNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Ce devis est introuvable.'**
  String get quoteNotFound;

  /// No description provided for @quoteRequestAction.
  ///
  /// In fr, this message translates to:
  /// **'Demander un devis'**
  String get quoteRequestAction;

  /// No description provided for @quoteRequestTitle.
  ///
  /// In fr, this message translates to:
  /// **'Demande de devis'**
  String get quoteRequestTitle;

  /// No description provided for @quoteRequestFor.
  ///
  /// In fr, this message translates to:
  /// **'Demande de devis à {name}'**
  String quoteRequestFor(String name);

  /// No description provided for @quoteRequestHint.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez votre besoin. Le créateur répond par une offre ; vous pouvez en discuter dans le chat.'**
  String get quoteRequestHint;

  /// No description provided for @quoteFieldTitle.
  ///
  /// In fr, this message translates to:
  /// **'Objet'**
  String get quoteFieldTitle;

  /// No description provided for @quoteFieldDescription.
  ///
  /// In fr, this message translates to:
  /// **'Votre besoin'**
  String get quoteFieldDescription;

  /// No description provided for @quoteFieldBudget.
  ///
  /// In fr, this message translates to:
  /// **'Budget indicatif'**
  String get quoteFieldBudget;

  /// No description provided for @quoteFieldBudgetHint.
  ///
  /// In fr, this message translates to:
  /// **'Aide le créateur à calibrer son offre.'**
  String get quoteFieldBudgetHint;

  /// No description provided for @quoteRequestSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande'**
  String get quoteRequestSend;

  /// No description provided for @quoteRequestSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée.'**
  String get quoteRequestSent;

  /// No description provided for @quoteBudgetHintLine.
  ///
  /// In fr, this message translates to:
  /// **'Budget indicatif : {budget}'**
  String quoteBudgetHintLine(String budget);

  /// No description provided for @quoteOfferTitle.
  ///
  /// In fr, this message translates to:
  /// **'Offre du créateur'**
  String get quoteOfferTitle;

  /// No description provided for @quoteExpiredNote.
  ///
  /// In fr, this message translates to:
  /// **'Cette offre a expiré : demandez une nouvelle offre.'**
  String get quoteExpiredNote;

  /// No description provided for @quoteWaitingForOffer.
  ///
  /// In fr, this message translates to:
  /// **'En attente de l\'offre du créateur. Vous serez prévenu dès qu\'elle arrive.'**
  String get quoteWaitingForOffer;

  /// No description provided for @quoteOpenChat.
  ///
  /// In fr, this message translates to:
  /// **'Discuter'**
  String get quoteOpenChat;

  /// No description provided for @quoteAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter l\'offre'**
  String get quoteAccept;

  /// No description provided for @quoteAcceptConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Accepter cette offre ?'**
  String get quoteAcceptConfirmTitle;

  /// No description provided for @quoteAcceptConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Une réservation est créée au prix de {price}. Vous la réglez ensuite en séquestre.'**
  String quoteAcceptConfirmBody(String price);

  /// No description provided for @quoteDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get quoteDecline;

  /// No description provided for @quoteDeclineConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refuser ce devis ?'**
  String get quoteDeclineConfirmTitle;

  /// No description provided for @quoteDeclineConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'autre partie en est informée. Cette action est définitive.'**
  String get quoteDeclineConfirmBody;

  /// No description provided for @quoteDeclineCreatorConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'La marque en est informée. Cette action est définitive.'**
  String get quoteDeclineCreatorConfirmBody;

  /// No description provided for @quoteWithdraw.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la demande'**
  String get quoteWithdraw;

  /// No description provided for @quoteWithdrawConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer cette demande ?'**
  String get quoteWithdrawConfirmTitle;

  /// No description provided for @quoteWithdrawConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Le créateur en est informé. Cette action est définitive.'**
  String get quoteWithdrawConfirmBody;

  /// No description provided for @quoteOfferFormTitle.
  ///
  /// In fr, this message translates to:
  /// **'Votre offre'**
  String get quoteOfferFormTitle;

  /// No description provided for @quoteOfferEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier votre offre'**
  String get quoteOfferEditTitle;

  /// No description provided for @quoteOfferMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get quoteOfferMessage;

  /// No description provided for @quoteOfferValidDays.
  ///
  /// In fr, this message translates to:
  /// **'Validité de l\'offre (jours)'**
  String get quoteOfferValidDays;

  /// No description provided for @quoteOfferValidDaysHint.
  ///
  /// In fr, this message translates to:
  /// **'De 1 à 30 jours.'**
  String get quoteOfferValidDaysHint;

  /// No description provided for @quoteOfferSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer l\'offre'**
  String get quoteOfferSend;

  /// No description provided for @quoteOfferResend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la nouvelle offre'**
  String get quoteOfferResend;

  /// No description provided for @quoteOfferSent.
  ///
  /// In fr, this message translates to:
  /// **'Offre envoyée.'**
  String get quoteOfferSent;

  /// No description provided for @chatTitleQuote.
  ///
  /// In fr, this message translates to:
  /// **'Devis'**
  String get chatTitleQuote;

  /// No description provided for @notifGroupMarketplace.
  ///
  /// In fr, this message translates to:
  /// **'Missions, services et devis'**
  String get notifGroupMarketplace;

  /// No description provided for @notifGroupMarketplaceHint.
  ///
  /// In fr, this message translates to:
  /// **'Candidatures, commandes de services et échanges de devis.'**
  String get notifGroupMarketplaceHint;

  /// No description provided for @errorJobNotOpen.
  ///
  /// In fr, this message translates to:
  /// **'Cette mission n\'accepte plus de candidatures.'**
  String get errorJobNotOpen;

  /// No description provided for @errorJobNotEditable.
  ///
  /// In fr, this message translates to:
  /// **'Cette mission ne peut plus être modifiée.'**
  String get errorJobNotEditable;

  /// No description provided for @errorJobNotHiring.
  ///
  /// In fr, this message translates to:
  /// **'Cette mission est déjà pourvue ou annulée.'**
  String get errorJobNotHiring;

  /// No description provided for @errorAlreadyApplied.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà postulé à cette mission.'**
  String get errorAlreadyApplied;

  /// No description provided for @errorApplicationNotOpen.
  ///
  /// In fr, this message translates to:
  /// **'Cette candidature n\'est plus en cours.'**
  String get errorApplicationNotOpen;

  /// No description provided for @errorRoleMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Votre profil ne comprend pas le métier demandé par cette mission.'**
  String get errorRoleMismatch;

  /// No description provided for @errorGigNotAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Ce service n\'est plus disponible à la commande.'**
  String get errorGigNotAvailable;

  /// No description provided for @errorGigArchived.
  ///
  /// In fr, this message translates to:
  /// **'Un service archivé ne peut plus être modifié.'**
  String get errorGigArchived;

  /// No description provided for @errorQuoteExpired.
  ///
  /// In fr, this message translates to:
  /// **'Cette offre a expiré : demandez-en une nouvelle au créateur.'**
  String get errorQuoteExpired;

  /// No description provided for @errorQuoteNotOffered.
  ///
  /// In fr, this message translates to:
  /// **'Il n\'y a pas d\'offre à accepter pour ce devis.'**
  String get errorQuoteNotOffered;

  /// No description provided for @agencyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon agence'**
  String get agencyTitle;

  /// No description provided for @creatorHomeAgencyHint.
  ///
  /// In fr, this message translates to:
  /// **'Équipe, parts de revenus, invitations'**
  String get creatorHomeAgencyHint;

  /// No description provided for @agencyNoneTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez pas d\'agence'**
  String get agencyNoneTitle;

  /// No description provided for @agencyNoneBody.
  ///
  /// In fr, this message translates to:
  /// **'Créez une agence pour réunir d\'autres créateurs. Vous restez réservé sous votre nom ; chaque membre est payé séparément, selon la part que vous fixez.'**
  String get agencyNoneBody;

  /// No description provided for @agencyFieldName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de l\'agence'**
  String get agencyFieldName;

  /// No description provided for @agencyFieldDescription.
  ///
  /// In fr, this message translates to:
  /// **'Présentation'**
  String get agencyFieldDescription;

  /// No description provided for @agencyCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon agence'**
  String get agencyCreate;

  /// No description provided for @agencyCreated.
  ///
  /// In fr, this message translates to:
  /// **'Agence créée'**
  String get agencyCreated;

  /// No description provided for @agencyInvitationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Invitations reçues'**
  String get agencyInvitationsTitle;

  /// No description provided for @agencyInvitationBy.
  ///
  /// In fr, this message translates to:
  /// **'Agence de {name}'**
  String agencyInvitationBy(String name);

  /// No description provided for @agencyAccept.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre'**
  String get agencyAccept;

  /// No description provided for @agencyDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get agencyDecline;

  /// No description provided for @agencyJoined.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez rejoint l\'agence'**
  String get agencyJoined;

  /// No description provided for @agencyYourShare.
  ///
  /// In fr, this message translates to:
  /// **'Votre part des revenus : {share}'**
  String agencyYourShare(String share);

  /// No description provided for @agencyOwnerBadge.
  ///
  /// In fr, this message translates to:
  /// **'Propriétaire'**
  String get agencyOwnerBadge;

  /// No description provided for @agencyManagerBadge.
  ///
  /// In fr, this message translates to:
  /// **'Responsable de compte'**
  String get agencyManagerBadge;

  /// No description provided for @agencyInvitedBadge.
  ///
  /// In fr, this message translates to:
  /// **'Invité'**
  String get agencyInvitedBadge;

  /// No description provided for @agencyMembersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get agencyMembersTitle;

  /// No description provided for @agencyMemberShare.
  ///
  /// In fr, this message translates to:
  /// **'{share} des revenus'**
  String agencyMemberShare(String share);

  /// No description provided for @agencyInviteMember.
  ///
  /// In fr, this message translates to:
  /// **'Inviter un créateur'**
  String get agencyInviteMember;

  /// No description provided for @agencyInviteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Inviter dans l\'agence'**
  String get agencyInviteTitle;

  /// No description provided for @agencyInviteAction.
  ///
  /// In fr, this message translates to:
  /// **'Inviter'**
  String get agencyInviteAction;

  /// No description provided for @agencyInviteSent.
  ///
  /// In fr, this message translates to:
  /// **'Invitation envoyée'**
  String get agencyInviteSent;

  /// No description provided for @agencyEditProfile.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get agencyEditProfile;

  /// No description provided for @agencyEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil de l\'agence'**
  String get agencyEditTitle;

  /// No description provided for @agencyFieldManager.
  ///
  /// In fr, this message translates to:
  /// **'Responsable de compte'**
  String get agencyFieldManager;

  /// No description provided for @agencyNoManager.
  ///
  /// In fr, this message translates to:
  /// **'Aucun'**
  String get agencyNoManager;

  /// No description provided for @agencySaved.
  ///
  /// In fr, this message translates to:
  /// **'Agence enregistrée'**
  String get agencySaved;

  /// No description provided for @agencySharesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Répartition des revenus'**
  String get agencySharesTitle;

  /// No description provided for @agencySharesEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la répartition'**
  String get agencySharesEdit;

  /// No description provided for @agencySharesHint.
  ///
  /// In fr, this message translates to:
  /// **'Chaque membre est payé séparément sur son compte de paiement, avec la commission calculée sur sa propre part. Un changement ne concerne que les réservations futures : celles déjà faites gardent leurs pourcentages.'**
  String get agencySharesHint;

  /// No description provided for @agencyShareField.
  ///
  /// In fr, this message translates to:
  /// **'Part de {name} (%)'**
  String agencyShareField(String name);

  /// No description provided for @agencySharesTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total : {total}'**
  String agencySharesTotal(String total);

  /// No description provided for @agencySharesNeedFull.
  ///
  /// In fr, this message translates to:
  /// **'Le total doit faire exactement 100 %.'**
  String get agencySharesNeedFull;

  /// No description provided for @agencySharesInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez un pourcentage valide (deux décimales au plus).'**
  String get agencySharesInvalid;

  /// No description provided for @agencySharesSaved.
  ///
  /// In fr, this message translates to:
  /// **'Répartition enregistrée'**
  String get agencySharesSaved;

  /// No description provided for @agencyRemoveMember.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get agencyRemoveMember;

  /// No description provided for @agencyRemoveConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer ce membre ?'**
  String get agencyRemoveConfirmTitle;

  /// No description provided for @agencyRemoveConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Sa part revient au propriétaire. Les réservations déjà faites gardent ses pourcentages.'**
  String get agencyRemoveConfirmBody;

  /// No description provided for @agencyCancelInvite.
  ///
  /// In fr, this message translates to:
  /// **'Annuler l\'invitation'**
  String get agencyCancelInvite;

  /// No description provided for @agencyLeave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter l\'agence'**
  String get agencyLeave;

  /// No description provided for @agencyLeaveConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter l\'agence ?'**
  String get agencyLeaveConfirmTitle;

  /// No description provided for @agencyLeaveConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Votre part revient au propriétaire. Les réservations déjà faites vous paieront quand même votre part d\'origine.'**
  String get agencyLeaveConfirmBody;

  /// No description provided for @agencyLeft.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez quitté l\'agence'**
  String get agencyLeft;

  /// No description provided for @agencyPayoutsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Versements d\'agence'**
  String get agencyPayoutsTitle;

  /// No description provided for @agencyPayoutsLink.
  ///
  /// In fr, this message translates to:
  /// **'Voir mes versements d\'agence'**
  String get agencyPayoutsLink;

  /// No description provided for @agencyPayoutsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun versement pour l\'instant'**
  String get agencyPayoutsEmpty;

  /// No description provided for @agencyPayoutsEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Vous verrez ici ce que vous recevez quand une réservation de l\'agence est libérée.'**
  String get agencyPayoutsEmptyHint;

  /// No description provided for @agencyPayoutNet.
  ///
  /// In fr, this message translates to:
  /// **'Reçu : {amount}'**
  String agencyPayoutNet(String amount);

  /// No description provided for @agencyPayoutGross.
  ///
  /// In fr, this message translates to:
  /// **'Part brute : {amount}'**
  String agencyPayoutGross(String amount);

  /// No description provided for @agencyPayoutFee.
  ///
  /// In fr, this message translates to:
  /// **'Commission : {amount}'**
  String agencyPayoutFee(String amount);

  /// No description provided for @agencyPublicTitle.
  ///
  /// In fr, this message translates to:
  /// **'Agence'**
  String get agencyPublicTitle;

  /// No description provided for @agencyManagerLabel.
  ///
  /// In fr, this message translates to:
  /// **'Responsable de compte : {name}'**
  String agencyManagerLabel(String name);

  /// No description provided for @agencyOwnerOnlyHint.
  ///
  /// In fr, this message translates to:
  /// **'Seul le propriétaire modifie l\'agence.'**
  String get agencyOwnerOnlyHint;

  /// No description provided for @errorAlreadyInAgency.
  ///
  /// In fr, this message translates to:
  /// **'Ce créateur appartient déjà à une agence (ou vous en avez déjà une).'**
  String get errorAlreadyInAgency;

  /// No description provided for @errorAlreadyInvited.
  ///
  /// In fr, this message translates to:
  /// **'Ce créateur est déjà invité.'**
  String get errorAlreadyInvited;

  /// No description provided for @errorAgencySharesInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La répartition doit couvrir tous les membres actifs et faire 100 %.'**
  String get errorAgencySharesInvalid;

  /// No description provided for @errorAgencyMemberNotPayable.
  ///
  /// In fr, this message translates to:
  /// **'Un membre qui a une part n\'a pas terminé son compte de paiement.'**
  String get errorAgencyMemberNotPayable;

  /// No description provided for @errorAgencyOwnerCannotLeave.
  ///
  /// In fr, this message translates to:
  /// **'Le propriétaire ne peut pas quitter l\'agence.'**
  String get errorAgencyOwnerCannotLeave;

  /// No description provided for @errorCurrencyNotSupported.
  ///
  /// In fr, this message translates to:
  /// **'Cette devise n\'est pas prise en charge (dinar tunisien ou euro).'**
  String get errorCurrencyNotSupported;

  /// No description provided for @errorAmountPrecisionInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Ce montant a trop de décimales pour sa devise (3 pour le dinar, 2 pour l\'euro).'**
  String get errorAmountPrecisionInvalid;

  /// No description provided for @errorAccountManagerNotMember.
  ///
  /// In fr, this message translates to:
  /// **'Le responsable de compte doit être un membre actif de l\'agence.'**
  String get errorAccountManagerNotMember;

  /// No description provided for @agencyInvitationsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune invitation pour l\'instant'**
  String get agencyInvitationsEmpty;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
