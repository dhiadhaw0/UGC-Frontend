// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'YouGC';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonLoading => 'Chargement en cours';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonShowPassword => 'Afficher le mot de passe';

  @override
  String get commonHidePassword => 'Masquer le mot de passe';

  @override
  String get errorTitle => 'Une erreur est survenue';

  @override
  String get errorGenericMessage =>
      'Impossible de charger les données. Vérifiez votre connexion puis réessayez.';

  @override
  String get errorNetwork =>
      'Pas de connexion au serveur. Vérifiez votre réseau puis réessayez.';

  @override
  String get errorTimeout =>
      'Le serveur met trop de temps à répondre. Réessayez dans un instant.';

  @override
  String get errorServer =>
      'Le service est momentanément indisponible. Réessayez plus tard.';

  @override
  String get errorUnexpected =>
      'Une erreur inattendue est survenue. Réessayez.';

  @override
  String get errorRateLimited =>
      'Trop de tentatives. Patientez un instant avant de réessayer.';

  @override
  String get errorForbidden =>
      'Vous n\'avez pas le droit d\'effectuer cette action.';

  @override
  String get errorNotFound => 'Élément introuvable.';

  @override
  String get errorConflict =>
      'Cette action n\'est plus possible dans l\'état actuel. Actualisez puis réessayez.';

  @override
  String get errorValidation =>
      'Certains champs sont invalides. Corrigez-les puis réessayez.';

  @override
  String get errorSessionExpired => 'Votre session a expiré. Reconnectez-vous.';

  @override
  String get authInvalidCredentials =>
      'Adresse e-mail ou mot de passe incorrect.';

  @override
  String get authEmailNotVerified =>
      'Votre adresse e-mail n\'est pas encore vérifiée.';

  @override
  String get authAccountLocked =>
      'Compte verrouillé après trop d\'échecs. Réessayez dans quelques minutes.';

  @override
  String get authAccountInactive => 'Ce compte est désactivé.';

  @override
  String get authAccountErased => 'Ce compte a été supprimé.';

  @override
  String get authEmailTaken =>
      'Un compte existe déjà avec cette adresse e-mail.';

  @override
  String get authInvalidToken =>
      'Ce lien n\'est plus valable. Demandez-en un nouveau.';

  @override
  String get authRoleUnsupported =>
      'Ce type de compte n\'est pas pris en charge par l\'application.';

  @override
  String get fieldRequired => 'Ce champ est obligatoire.';

  @override
  String get fieldInvalid => 'Valeur invalide.';

  @override
  String get fieldTooLong => 'Texte trop long.';

  @override
  String get fieldEmailInvalid => 'Adresse e-mail invalide.';

  @override
  String get fieldPasswordRule =>
      '8 à 72 caractères, avec au moins une lettre et un chiffre.';

  @override
  String get fieldPasswordMismatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get fieldPhoneInvalid => 'Numéro de téléphone invalide.';

  @override
  String get fieldEmail => 'Adresse e-mail';

  @override
  String get fieldPassword => 'Mot de passe';

  @override
  String get fieldNewPassword => 'Nouveau mot de passe';

  @override
  String get fieldConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get fieldFirstName => 'Prénom';

  @override
  String get fieldLastName => 'Nom';

  @override
  String get fieldPhone => 'Téléphone';

  @override
  String get fieldCompanyName => 'Nom de l\'entreprise';

  @override
  String get fieldDisplayName => 'Nom d\'affichage';

  @override
  String get fieldPrimaryRole => 'Métier principal';

  @override
  String get fieldVerifyToken => 'Code de vérification';

  @override
  String fieldOptional(String label) {
    return '$label (facultatif)';
  }

  @override
  String get splashRestoring => 'Ouverture de votre session';

  @override
  String get loginTitle => 'Connexion';

  @override
  String get loginSubtitle => 'Retrouvez vos productions et vos campagnes.';

  @override
  String get loginSubmit => 'Se connecter';

  @override
  String get loginForgot => 'Mot de passe oublié ?';

  @override
  String get loginNoAccount => 'Pas encore de compte ?';

  @override
  String get loginCreateAccount => 'Créer un compte';

  @override
  String get loginVerifyCta => 'Vérifier mon adresse e-mail';

  @override
  String get registerTitle => 'Créer un compte';

  @override
  String get registerRoleQuestion => 'Vous êtes…';

  @override
  String get registerSubmit => 'Créer mon compte';

  @override
  String get registerHaveAccount => 'Déjà un compte ?';

  @override
  String get registerSignIn => 'Se connecter';

  @override
  String get registerBrand => 'Une marque';

  @override
  String get registerBrandHint =>
      'Je commande des productions et des campagnes.';

  @override
  String get registerCreator => 'Un créateur';

  @override
  String get registerCreatorHint =>
      'Je propose mes services et je livre des contenus.';

  @override
  String get creativeRolePhotographer => 'Photographe';

  @override
  String get creativeRoleVideographer => 'Vidéaste';

  @override
  String get creativeRoleModel => 'Modèle';

  @override
  String get creativeRoleMua => 'Maquilleur·se';

  @override
  String get creativeRoleStylist => 'Styliste';

  @override
  String get creativeRoleDa => 'Directeur·rice artistique';

  @override
  String get creativeRoleAudio => 'Ingénieur·e du son';

  @override
  String get creativeRoleEditor => 'Monteur·se';

  @override
  String get creativeRoleProducer => 'Producteur·rice';

  @override
  String get creativeRoleUgcCreator => 'Créateur·rice UGC';

  @override
  String get creativeRoleStudio => 'Studio';

  @override
  String get creativeRoleMarketingStrategist => 'Stratège marketing';

  @override
  String get creativeRoleCommunityManager => 'Community manager';

  @override
  String get creativeRoleCopywriter => 'Rédacteur·rice / copywriter';

  @override
  String get creativeRoleGraphicDesigner => 'Graphiste';

  @override
  String get creativeRoleMotionDesigner => 'Motion designer';

  @override
  String get creativeRoleSeoSpecialist => 'Spécialiste SEO';

  @override
  String get creativeRolePaidAds => 'Spécialiste publicité payante';

  @override
  String get creativeRolePrInfluence => 'Relations presse et influence';

  @override
  String get creativeRoleUnknown => 'Autre';

  @override
  String get verifyTitle => 'Vérifiez votre adresse e-mail';

  @override
  String verifySentTo(String email) {
    return 'Nous avons envoyé un lien de confirmation à $email.';
  }

  @override
  String get verifySentGeneric =>
      'Ouvrez le lien reçu par e-mail ou collez le code ci-dessous.';

  @override
  String get verifySubmit => 'Confirmer';

  @override
  String get verifyChecking => 'Vérification en cours';

  @override
  String get verifyResend => 'Renvoyer l\'e-mail';

  @override
  String get verifyResent =>
      'Si un compte correspond, un nouvel e-mail vient d\'être envoyé.';

  @override
  String get verifyDone =>
      'Adresse e-mail confirmée. Vous pouvez vous connecter.';

  @override
  String get verifyGoLogin => 'Aller à la connexion';

  @override
  String get forgotTitle => 'Mot de passe oublié';

  @override
  String get forgotBody =>
      'Saisissez votre adresse e-mail : si un compte existe, vous recevrez un lien de réinitialisation.';

  @override
  String get forgotSubmit => 'Envoyer le lien';

  @override
  String get forgotSent =>
      'Si un compte existe pour cette adresse, un e-mail vient d\'être envoyé.';

  @override
  String get resetTitle => 'Nouveau mot de passe';

  @override
  String get resetSubmit => 'Enregistrer';

  @override
  String get resetDone =>
      'Mot de passe modifié. Reconnectez-vous avec le nouveau.';

  @override
  String get resetMissingToken =>
      'Lien invalide ou incomplet. Demandez un nouveau lien.';

  @override
  String get navHome => 'Accueil';

  @override
  String get navSettings => 'Réglages';

  @override
  String get homeBrandTitle => 'Espace marque';

  @override
  String get homeBrandBody =>
      'Vos briefs, réservations et campagnes apparaîtront ici.';

  @override
  String get homeCreatorTitle => 'Espace créateur';

  @override
  String get homeCreatorBody =>
      'Vos invitations, missions et paiements apparaîtront ici.';

  @override
  String get homeAdminTitle => 'Administration';

  @override
  String get creatorPendingTitle => 'Profil en cours de validation';

  @override
  String get creatorPendingBody =>
      'Notre équipe vérifie votre profil. Vous serez prévenu dès qu\'il est validé.';

  @override
  String get creatorRejectedTitle => 'Profil refusé';

  @override
  String get creatorRejectedBody =>
      'Votre profil n\'a pas été validé. Mettez-le à jour ou contactez le support.';

  @override
  String get creatorRefresh => 'Actualiser';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsAccount => 'Compte';

  @override
  String get settingsSignOut => 'Se déconnecter';

  @override
  String get userTypeBrand => 'Marque';

  @override
  String get userTypeCreator => 'Créateur';

  @override
  String get userTypeAdmin => 'Administrateur';

  @override
  String get emptyTitle => 'Rien à afficher pour le moment';

  @override
  String get offlineTitle => 'Vous êtes hors ligne';

  @override
  String get offlineMessage =>
      'Les dernières données connues sont affichées en lecture seule. Reconnectez-vous pour continuer.';

  @override
  String get homePlaceholderTitle => 'Bienvenue sur YouGC';

  @override
  String get homePlaceholderBody =>
      'Le socle de l\'application est en place. Les écrans arrivent dans les prochaines phases.';

  @override
  String homePlaceholderEnvironment(String environment) {
    return 'Environnement : $environment';
  }

  @override
  String statusIconLabel(String label) {
    return 'Statut : $label';
  }

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonSaved => 'Modifications enregistrées.';

  @override
  String get commonAnyOption => 'Tous';

  @override
  String get commonNone => 'Aucun';

  @override
  String get commonOpen => 'Ouvrir';

  @override
  String get navCreators => 'Créateurs';

  @override
  String get navCatalog => 'Catalogue';

  @override
  String get navProfile => 'Profil';

  @override
  String get fieldIndustry => 'Secteur d\'activité';

  @override
  String get fieldWebsite => 'Site web';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldLogoUrl => 'Adresse du logo (URL)';

  @override
  String get fieldLocation => 'Localisation';

  @override
  String get fieldDefaultBudget => 'Budget par défaut';

  @override
  String get fieldCurrency => 'Devise (TND ou EUR)';

  @override
  String get fieldUsername => 'Nom d\'utilisateur';

  @override
  String get fieldUsernameHelp =>
      '3 à 30 caractères : lettres, chiffres, _ ou .';

  @override
  String get fieldBio => 'Présentation';

  @override
  String get fieldSecondaryRoles => 'Autres métiers';

  @override
  String get fieldCountry => 'Pays (code à 2 lettres)';

  @override
  String get fieldBudgetTier => 'Palier de tarifs';

  @override
  String get fieldRateMin => 'Tarif minimum';

  @override
  String get fieldRateMax => 'Tarif maximum';

  @override
  String get fieldAvailable => 'Disponible pour de nouvelles missions';

  @override
  String get fieldPortfolioUrl => 'Site ou portfolio externe';

  @override
  String get fieldExperienceYears => 'Années d\'expérience';

  @override
  String get fieldNumberInvalid => 'Nombre invalide (3 décimales maximum).';

  @override
  String get fieldRateOrder => 'Le minimum dépasse le maximum.';

  @override
  String get fieldUrlInvalid => 'Adresse web invalide (http ou https).';

  @override
  String get fieldCountryInvalid => 'Code pays à 2 lettres.';

  @override
  String get fieldCurrencyInvalid => 'Devises acceptées : TND ou EUR.';

  @override
  String get fieldUsernameInvalid =>
      '3 à 30 caractères : lettres, chiffres, _ ou .';

  @override
  String get fieldExperienceInvalid => 'Un nombre entre 0 et 80.';

  @override
  String get profileUsernameTaken => 'Ce nom d\'utilisateur est déjà pris.';

  @override
  String get budgetTierBudgetFriendly => 'Économique';

  @override
  String get budgetTierStandard => 'Standard';

  @override
  String get budgetTierPremium => 'Premium';

  @override
  String get budgetTierUnknown => 'Autre';

  @override
  String get creatorTierNano => 'Nano';

  @override
  String get creatorTierMicro => 'Micro';

  @override
  String get creatorTierMid => 'Moyen';

  @override
  String get creatorTierMacro => 'Macro';

  @override
  String get creatorTierCeleb => 'Célébrité';

  @override
  String get creatorTierUnknown => 'Autre';

  @override
  String get verificationVerified => 'Profil validé';

  @override
  String get verificationPending => 'En attente de validation';

  @override
  String get verificationRejected => 'Profil refusé';

  @override
  String get verificationUnknown => 'Statut inconnu';

  @override
  String get availabilityKindAvailable => 'Disponible';

  @override
  String get availabilityKindBlocked => 'Indisponible';

  @override
  String get availabilityKindUnknown => 'Autre';

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonHarassment => 'Harcèlement';

  @override
  String get reportReasonInappropriate => 'Contenu inapproprié';

  @override
  String get reportReasonIllegal => 'Contenu illégal';

  @override
  String get reportReasonOther => 'Autre';

  @override
  String get reportReasonUnknown => 'Autre';

  @override
  String get brandProfileTitle => 'Profil de la marque';

  @override
  String get brandProfileCompanyHint =>
      'Ces informations aident les créateurs à vous connaître.';

  @override
  String get creatorProfileTitle => 'Mon profil';

  @override
  String get creatorProfileEditTitle => 'Modifier mon profil';

  @override
  String get creatorProfileRates => 'Tarifs';

  @override
  String get creatorProfileNoRates => 'Tarifs non renseignés';

  @override
  String get creatorProfileLinksPortfolio => 'Portfolio';

  @override
  String get creatorProfileLinksPortfolioHint =>
      'Photos et vidéos visibles par les marques';

  @override
  String get creatorProfileLinksAvailability => 'Disponibilités';

  @override
  String get creatorProfileLinksAvailabilityHint =>
      'Périodes libres ou indisponibles';

  @override
  String get creatorProfileIncomplete =>
      'Complétez votre profil et votre portfolio pour être validé.';

  @override
  String get portfolioTitle => 'Portfolio';

  @override
  String get portfolioAdd => 'Ajouter des photos ou vidéos';

  @override
  String get portfolioEmpty => 'Votre portfolio est vide';

  @override
  String get portfolioEmptyHint =>
      'Ajoutez des photos et des vidéos : les marques les voient sur votre profil.';

  @override
  String portfolioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
      zero: 'Aucun élément',
    );
    return '$_temp0';
  }

  @override
  String portfolioUploadingName(String name) {
    return 'Envoi de $name';
  }

  @override
  String get portfolioQueued => 'En attente';

  @override
  String get portfolioCancelUpload => 'Annuler l\'envoi';

  @override
  String get portfolioRetryUpload => 'Réessayer l\'envoi';

  @override
  String get portfolioDismiss => 'Fermer';

  @override
  String get portfolioDeleteTitle => 'Supprimer cet élément ?';

  @override
  String get portfolioDeleteBody => 'Il disparaîtra de votre profil public.';

  @override
  String portfolioDeleteItem(String title) {
    return 'Supprimer $title';
  }

  @override
  String get portfolioUntitled => 'Sans titre';

  @override
  String get uploadErrorUnsupported =>
      'Format non accepté. Utilisez JPEG, PNG, WebP, GIF, MP4, MOV ou WebM.';

  @override
  String get uploadErrorTooLarge =>
      'Fichier trop volumineux : 15 Mo maximum pour une image, 500 Mo pour une vidéo.';

  @override
  String get uploadErrorEmpty => 'Le fichier est vide.';

  @override
  String get uploadErrorRejected =>
      'Le stockage a refusé l\'envoi (lien expiré ?). Réessayez.';

  @override
  String get uploadErrorFailed => 'L\'envoi a échoué. Réessayez.';

  @override
  String get errorPortfolioFull =>
      'Votre portfolio est plein : supprimez un élément pour en ajouter.';

  @override
  String get errorFileTooLarge => 'Fichier trop volumineux.';

  @override
  String get errorUnsupportedMedia => 'Format de fichier non accepté.';

  @override
  String get errorUploadNotFound =>
      'Le fichier n\'est pas arrivé jusqu\'au stockage. Réessayez.';

  @override
  String get errorPortfolioItemExists =>
      'Ce fichier est déjà dans votre portfolio.';

  @override
  String get availabilityTitle => 'Disponibilités';

  @override
  String get availabilityHelp =>
      'Indiquez vos périodes libres ou indisponibles : les marques peuvent filtrer sur ces dates.';

  @override
  String get availabilityAddPeriod => 'Ajouter une période';

  @override
  String get availabilityEmpty => 'Aucune période renseignée';

  @override
  String availabilityRange(String start, String end) {
    return '$start → $end';
  }

  @override
  String availabilityRemove(String range) {
    return 'Retirer la période $range';
  }

  @override
  String get availabilityLimit => '100 périodes au maximum.';

  @override
  String get availabilityPickKind => 'Type de période';

  @override
  String get catalogTitle => 'Catalogue';

  @override
  String get catalogTabProductions => 'Productions';

  @override
  String get catalogTabRates => 'Tarifs';

  @override
  String get catalogEmpty => 'Le catalogue est vide.';

  @override
  String get catalogCampaignBadge => 'Campagne';

  @override
  String get catalogComplexity => 'Complexité';

  @override
  String get catalogModes => 'Modes de réservation';

  @override
  String get catalogTeam => 'Équipe type';

  @override
  String catalogRoleRequired(String role, int count) {
    return '$role × $count (obligatoire)';
  }

  @override
  String catalogRoleOptional(String role, int count) {
    return '$role × $count';
  }

  @override
  String get catalogCampaignSizes => 'Tailles de campagne';

  @override
  String catalogSizeBudget(String range) {
    return 'Budget : $range';
  }

  @override
  String catalogSizePhotos(int min, int max) {
    return '$min à $max photos';
  }

  @override
  String catalogSizeVideos(int min, int max) {
    return '$min à $max vidéos';
  }

  @override
  String get catalogRateRanges => 'Fourchettes de tarifs par métier';

  @override
  String get catalogRateHint => 'Tarifs indicatifs selon le palier choisi.';

  @override
  String get productionCategoryPhoto => 'Photo';

  @override
  String get productionCategoryVideo => 'Vidéo';

  @override
  String get productionCategoryPodcast => 'Podcast et interview';

  @override
  String get productionCategoryUgc => 'Contenu UGC';

  @override
  String get productionCategoryEvent => 'Événement';

  @override
  String get productionCategoryCampaign => 'Campagne';

  @override
  String get productionCategoryUnknown => 'Autre';

  @override
  String get complexitySimple => 'Simple';

  @override
  String get complexityStandard => 'Standard';

  @override
  String get complexityAdvanced => 'Avancée';

  @override
  String get complexityUnknown => 'Autre';

  @override
  String get bookingModeBuild => 'Construire mon équipe';

  @override
  String get bookingModeSuggest => 'Équipes suggérées';

  @override
  String get bookingModeCurated => 'Sur mesure';

  @override
  String get bookingModeUnknown => 'Autre';

  @override
  String get campaignSizeS => 'Petite (S)';

  @override
  String get campaignSizeM => 'Moyenne (M)';

  @override
  String get campaignSizeL => 'Grande (L)';

  @override
  String get campaignSizeUnknown => 'Autre';

  @override
  String get creatorsTitle => 'Créateurs';

  @override
  String get creatorsSearchHint => 'Rechercher un nom, une ville…';

  @override
  String get creatorsFilters => 'Filtres';

  @override
  String creatorsFiltersActive(int count) {
    return 'Filtres ($count)';
  }

  @override
  String get creatorsFiltersTitle => 'Filtrer les créateurs';

  @override
  String get creatorsFiltersApply => 'Appliquer';

  @override
  String get creatorsFiltersReset => 'Réinitialiser';

  @override
  String get creatorsFilterRole => 'Métier';

  @override
  String get creatorsFilterTier => 'Palier de tarifs';

  @override
  String get creatorsFilterCountry => 'Pays (code ISO, ex. FR)';

  @override
  String get creatorsFilterRateMin => 'Tarif min.';

  @override
  String get creatorsFilterRateMax => 'Tarif max.';

  @override
  String get creatorsFilterAvailableOnly => 'Disponibles uniquement';

  @override
  String get creatorsFilterDates => 'Disponible sur une période';

  @override
  String get creatorsFilterDatesPick => 'Choisir des dates';

  @override
  String get creatorsFilterDatesClear => 'Effacer les dates';

  @override
  String get creatorsSort => 'Trier par';

  @override
  String get creatorsSortBestRated => 'Meilleure note';

  @override
  String get creatorsSortRateAscending => 'Tarif croissant';

  @override
  String get creatorsSortRateDescending => 'Tarif décroissant';

  @override
  String get creatorsSortExperience => 'Expérience';

  @override
  String creatorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créateurs',
      one: '1 créateur',
      zero: 'Aucun créateur',
    );
    return '$_temp0';
  }

  @override
  String get creatorsEmptyTitle => 'Aucun créateur ne correspond';

  @override
  String get creatorsEmptyHint =>
      'Élargissez vos critères ou réinitialisez les filtres.';

  @override
  String get creatorsLoadMoreError => 'Impossible de charger la suite.';

  @override
  String get creatorsAvailable => 'Disponible';

  @override
  String get creatorsUnavailable => 'Indisponible';

  @override
  String get creatorsNoRating => 'Pas encore d\'avis';

  @override
  String creatorsRatingValue(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '1 avis',
    );
    return '$rating ($_temp0)';
  }

  @override
  String creatorsRatingSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '1 avis',
    );
    return 'Note $rating sur 5, $_temp0';
  }

  @override
  String get creatorPublicTitle => 'Profil du créateur';

  @override
  String get creatorPublicAbout => 'À propos';

  @override
  String creatorPublicExperience(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years ans d\'expérience',
      one: '1 an d\'expérience',
      zero: 'Moins d\'un an d\'expérience',
    );
    return '$_temp0';
  }

  @override
  String get creatorPublicSecondaryRoles => 'Autres métiers';

  @override
  String get creatorPublicPortfolio => 'Portfolio';

  @override
  String get creatorPublicPortfolioEmpty => 'Aucun média pour le moment.';

  @override
  String get creatorPublicWebsite => 'Site externe';

  @override
  String get creatorPublicNotFound =>
      'Ce profil est introuvable ou n\'est pas encore validé.';

  @override
  String get mediaPlayVideo => 'Lire la vidéo';

  @override
  String mediaOpenImage(String title) {
    return 'Agrandir l\'image $title';
  }

  @override
  String get mediaClose => 'Fermer le média';

  @override
  String get mediaVideoError => 'Impossible de lire cette vidéo.';

  @override
  String get reportAction => 'Signaler';

  @override
  String get reportTitle => 'Signaler ce contenu';

  @override
  String get reportReason => 'Motif';

  @override
  String get reportDetails => 'Précisions (facultatif)';

  @override
  String get reportSend => 'Envoyer le signalement';

  @override
  String get reportSent =>
      'Merci, votre signalement a été transmis à la modération.';

  @override
  String get errorAlreadyReported => 'Vous avez déjà signalé ce contenu.';

  @override
  String get errorOwnContent =>
      'Vous ne pouvez pas signaler votre propre contenu.';

  @override
  String get settingsMyProfile => 'Mon profil';

  @override
  String get commonContinue => 'Continuer';

  @override
  String get briefNewTitle => 'Nouvelle production';

  @override
  String get briefEditTitle => 'Mon brief';

  @override
  String get briefExit => 'Quitter';

  @override
  String get briefDraftSaved =>
      'Brouillon enregistré : vous pourrez le reprendre depuis l\'accueil.';

  @override
  String briefStepProgress(int current, int total) {
    return 'Question $current sur $total';
  }

  @override
  String get briefSuggestions => 'Idées de réponse';

  @override
  String get briefTypeTitle => 'Quel type de production ?';

  @override
  String get briefTypeHint =>
      'Choisissez dans le catalogue. Ce choix ne pourra plus être modifié pour ce brief.';

  @override
  String get briefTypeEmpty => 'Aucun type de production n\'est disponible.';

  @override
  String get briefObjectiveTitle => 'Quel est l\'objectif ?';

  @override
  String get briefObjectiveHint =>
      'Dites ce que cette production doit accomplir.';

  @override
  String get fieldBriefObjective => 'Objectif';

  @override
  String get briefObjective1 => 'Lancer un nouveau produit';

  @override
  String get briefObjective2 => 'Alimenter nos réseaux sociaux';

  @override
  String get briefObjective3 => 'Illustrer une campagne saisonnière';

  @override
  String get briefObjective4 => 'Enrichir notre catalogue e-commerce';

  @override
  String get briefObjective5 => 'Gagner en notoriété';

  @override
  String get briefStyleTitle => 'Quel style visuel ?';

  @override
  String get briefStyleHint => 'Ambiance, références, ton souhaité.';

  @override
  String get fieldBriefStyle => 'Style';

  @override
  String get briefStyle1 => 'Minimaliste et épuré';

  @override
  String get briefStyle2 => 'Lifestyle et naturel';

  @override
  String get briefStyle3 => 'Luxe et élégant';

  @override
  String get briefStyle4 => 'Brut et authentique';

  @override
  String get briefStyle5 => 'Coloré et ludique';

  @override
  String get briefLocationTitle => 'Où se déroule la production ?';

  @override
  String get briefLocationHint =>
      'Ville, studio, extérieur… Nous proposons votre localisation habituelle.';

  @override
  String get fieldBriefLocation => 'Lieu';

  @override
  String get briefDatesTitle => 'Quand ?';

  @override
  String get briefDatesHint =>
      'La période souhaitée pour la production. Nous proposons dans deux semaines.';

  @override
  String briefDatesRange(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String get briefDatesPick => 'Modifier la période';

  @override
  String get briefBudgetTitle => 'Quel budget ?';

  @override
  String get briefBudgetHint =>
      'Le budget total pour toute l\'équipe. Le palier guide le choix des créateurs.';

  @override
  String get briefCampaignSize => 'Taille de la campagne';

  @override
  String get briefBudgetTier => 'Palier de tarifs';

  @override
  String get fieldBudgetAmount => 'Budget total';

  @override
  String get briefRecapTitle => 'Récapitulatif';

  @override
  String get briefRecapType => 'Production';

  @override
  String get briefRecapObjective => 'Objectif';

  @override
  String get briefRecapStyle => 'Style';

  @override
  String get briefRecapLocation => 'Lieu';

  @override
  String get briefRecapDates => 'Dates';

  @override
  String get briefRecapTier => 'Palier';

  @override
  String get briefRecapSize => 'Taille';

  @override
  String get briefRecapBudget => 'Budget';

  @override
  String get briefRecapEdit => 'Modifier';

  @override
  String get briefModeTitle => 'Comment composer l\'équipe ?';

  @override
  String get briefModeBuildHint => 'Vous choisissez chaque créateur.';

  @override
  String get briefModeSuggestHint =>
      'Nous proposons des équipes, une par palier.';

  @override
  String get briefModeCuratedHint =>
      'Notre équipe prépare une proposition sur mesure.';

  @override
  String get briefSubmitSuggest => 'Voir les propositions';

  @override
  String get briefSubmitBuild => 'Construire mon équipe';

  @override
  String get briefSubmitCurated => 'Envoyer le brief';

  @override
  String get briefFixTitle => 'À corriger avant de continuer';

  @override
  String get briefFixAction => 'Corriger';

  @override
  String get briefViolationDatesInconsistent =>
      'La date de fin doit suivre la date de début.';

  @override
  String get briefViolationDateInPast =>
      'La date de début ne peut pas être dans le passé.';

  @override
  String get briefViolationBudgetTooLow =>
      'Budget trop bas pour ce type de production et ce palier. Augmentez-le ou choisissez un palier plus économique.';

  @override
  String get briefViolationBudgetTooHigh =>
      'Budget trop élevé pour cette taille de campagne : choisissez une taille supérieure.';

  @override
  String get briefViolationModeNotAllowed =>
      'Ce mode de réservation n\'est pas disponible pour ce type de production.';

  @override
  String get briefViolationSizeNotApplicable =>
      'La taille de campagne ne s\'applique pas à ce type de production.';

  @override
  String get briefViolationTypeUnavailable =>
      'Ce type de production n\'est plus disponible.';

  @override
  String get briefStatusDraft => 'Brouillon';

  @override
  String get briefStatusSubmitted => 'Envoyé';

  @override
  String get briefStatusMatched => 'Propositions prêtes';

  @override
  String get briefStatusBooked => 'Réservé';

  @override
  String get briefStatusCancelled => 'Annulé';

  @override
  String get briefStatusUnknown => 'Statut inconnu';

  @override
  String get errorBriefInvalid => 'Le brief contient des réponses à corriger.';

  @override
  String get errorBriefNotEditable => 'Ce brief n\'est plus modifiable.';

  @override
  String get errorBriefNotReady =>
      'Ce brief n\'est pas prêt pour cette action.';

  @override
  String get errorBookingModeMismatch =>
      'Ce brief utilise un autre mode de réservation.';

  @override
  String get errorProposalAlreadySelected =>
      'Une proposition a déjà été choisie pour ce brief.';

  @override
  String get errorProposalNotSelected =>
      'Choisissez d\'abord cette proposition.';

  @override
  String get errorCreatorNotPayable =>
      'Un créateur de cette équipe n\'a pas terminé la configuration de ses paiements : il ne peut pas être invité.';

  @override
  String get errorCampaignTeamUnavailable =>
      'Impossible de composer l\'équipe de cette campagne pour le moment.';

  @override
  String get errorTeamSize => 'Une équipe compte de 1 à 8 créateurs.';

  @override
  String get errorDuplicateMember =>
      'Ce créateur est déjà dans l\'équipe pour ce rôle.';

  @override
  String get errorRoleNotOffered => 'Ce créateur ne propose pas ce rôle.';

  @override
  String get errorCreatorUnavailable =>
      'Ce créateur n\'est pas disponible ou pas encore validé.';

  @override
  String get errorTeamInvalid =>
      'Cette équipe ne peut pas être enregistrée telle quelle.';

  @override
  String get errorOperationInProgress =>
      'Cette opération est déjà en cours : patientez un instant puis réessayez.';

  @override
  String get proposalsTitle => 'Propositions';

  @override
  String proposalsBudget(String budget) {
    return 'Votre budget : $budget';
  }

  @override
  String get proposalsAlreadyBooked =>
      'Une proposition a été choisie : la réservation est créée.';

  @override
  String get proposalsEmptyTitle =>
      'Aucune équipe ne tient dans votre budget et vos dates';

  @override
  String get proposalsEmptyHint =>
      'Pas assez de créateurs validés, disponibles et prêts à être payés pour ce brief. Créez un brief avec un budget ou des dates plus larges.';

  @override
  String get proposalsEmptyCurated =>
      'Votre proposition sur mesure est en préparation';

  @override
  String get proposalsEmptyCuratedHint =>
      'Notre équipe sélectionne les créateurs de votre brief. Revenez ici pour la découvrir.';

  @override
  String get proposalsRefresh => 'Actualiser';

  @override
  String get proposalChosen => 'Choisie';

  @override
  String get proposalRejected => 'Non retenue';

  @override
  String get proposalTier => 'Palier';

  @override
  String get proposalTotal => 'Prix total';

  @override
  String get proposalDescription => 'Description';

  @override
  String get proposalTeam => 'Équipe';

  @override
  String get proposalDeliverables => 'Livrables';

  @override
  String get proposalChoose => 'Choisir cette équipe';

  @override
  String get proposalChooseCampaign => 'Choisir cette proposition';

  @override
  String get proposalConfirmTitle => 'Confirmer ce choix ?';

  @override
  String get proposalConfirmBody =>
      'Les créateurs seront invités et pourront accepter ou refuser. Aucun paiement n\'est demandé maintenant : il s\'ouvre quand tous ont accepté.';

  @override
  String proposalConfirmTotal(String total) {
    return 'Prix total : $total';
  }

  @override
  String get proposalConfirm => 'Confirmer';

  @override
  String get buildTitle => 'Construire mon équipe';

  @override
  String get buildBasket => 'Mon équipe';

  @override
  String get buildBasketEmpty => 'Ajoutez des créateurs depuis la liste.';

  @override
  String get buildBudget => 'Budget';

  @override
  String get buildTotal => 'Total';

  @override
  String get buildRemaining => 'Reste du budget';

  @override
  String get buildWithin => 'Dans le budget';

  @override
  String get buildOver => 'Budget dépassé';

  @override
  String get buildSyncing => 'Mise à jour du total…';

  @override
  String get buildAdded => 'Dans l\'équipe';

  @override
  String buildAddNamed(String name) {
    return 'Ajouter $name';
  }

  @override
  String buildRemove(String name) {
    return 'Retirer $name';
  }

  @override
  String get buildRolePick => 'Pour quel rôle ?';

  @override
  String get buildFull => 'Équipe complète : 8 créateurs au maximum.';

  @override
  String get buildValidate => 'Valider mon équipe';

  @override
  String buildBasketSummary(int count, String total) {
    return 'Équipe ($count) · $total';
  }

  @override
  String get buildOpenBasket => 'Voir l\'équipe';

  @override
  String get bookingTitle => 'Réservation';

  @override
  String get bookingTotal => 'Total';

  @override
  String get bookingTeam => 'Équipe';

  @override
  String bookingAnswerBefore(String date) {
    return 'Réponse avant le $date';
  }

  @override
  String get bookingStatusPending => 'En attente des créatifs';

  @override
  String get bookingStatusConfirmed => 'Confirmé';

  @override
  String get bookingStatusInProgress => 'En production';

  @override
  String get bookingStatusDelivered => 'Livré';

  @override
  String get bookingStatusCompleted => 'Terminé';

  @override
  String get bookingStatusDisputed => 'En litige';

  @override
  String get bookingStatusCancelled => 'Annulé';

  @override
  String get bookingStatusUnknown => 'Statut inconnu';

  @override
  String get inviteStatusInvited => 'Invité';

  @override
  String get inviteStatusAccepted => 'A accepté';

  @override
  String get inviteStatusDeclined => 'A refusé';

  @override
  String get inviteStatusExpired => 'Expirée';

  @override
  String get inviteStatusUnknown => 'Inconnu';

  @override
  String get brandHomeTitle => 'Mes productions';

  @override
  String get brandHomeNewProduction => 'Nouvelle production';

  @override
  String get brandHomeEmpty => 'Aucune production pour le moment';

  @override
  String get brandHomeEmptyHint =>
      'Créez votre premier brief : cinq questions, moins de deux minutes.';

  @override
  String get brandHomeUntitledProduction => 'Production';

  @override
  String get brandHomeResume => 'Reprendre';

  @override
  String get brandHomeSeeProposals => 'Voir les propositions';

  @override
  String get brandHomeOpen => 'Ouvrir';

  @override
  String get brandHomeLoadMore => 'Voir plus';

  @override
  String get catalogStartBrief => 'Créer un brief avec ce type';

  @override
  String get navBookings => 'Réservations';

  @override
  String get navMessages => 'Messages';

  @override
  String get navMissions => 'Missions';

  @override
  String get bookingsTitle => 'Mes réservations';

  @override
  String get missionsTitle => 'Mes missions';

  @override
  String get bookingsFilterAll => 'Toutes';

  @override
  String get bookingsEmpty => 'Aucune réservation';

  @override
  String get bookingsEmptyBrand =>
      'Vos réservations apparaîtront ici dès que vous aurez choisi une équipe.';

  @override
  String get bookingsEmptyCreator =>
      'Vos missions apparaîtront ici quand une marque vous invitera.';

  @override
  String get bookingsEmptyFiltered => 'Aucune réservation avec ce statut.';

  @override
  String get brandHomeBrowseCatalog => 'Parcourir le catalogue';

  @override
  String bookingCreatedOn(String date) {
    return 'Créée le $date';
  }

  @override
  String bookingShootOn(String date) {
    return 'Prestation le $date';
  }

  @override
  String bookingMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créateurs',
      one: '1 créateur',
    );
    return '$_temp0';
  }

  @override
  String bookingPlatformFee(String amount) {
    return 'Frais de plateforme : $amount';
  }

  @override
  String bookingMemberYou(String name) {
    return '$name (vous)';
  }

  @override
  String get bookingMemberReplaced => 'remplacé';

  @override
  String get bookingOpenChat => 'Ouvrir la discussion';

  @override
  String get bookingHistory => 'Historique';

  @override
  String get bookingHistoryEmpty =>
      'Aucun changement de statut pour l\'instant.';

  @override
  String bookingHistoryChange(String from, String to) {
    return '$from → $to';
  }

  @override
  String get bookingCancel => 'Annuler la réservation';

  @override
  String get bookingCancelTitle => 'Annuler cette réservation ?';

  @override
  String get bookingCancelBody =>
      'Les invitations en attente seront annulées. Cette action est définitive.';

  @override
  String get bookingCancelReason => 'Motif (facultatif)';

  @override
  String get bookingCancelKeep => 'Conserver';

  @override
  String get bookingCancelConfirm => 'Oui, annuler';

  @override
  String get bookingNotePendingBrand =>
      'Certains rôles ne sont pas encore pourvus : un remplaçant est recherché.';

  @override
  String get bookingNoteWaiting =>
      'En attente de la réponse des créateurs invités.';

  @override
  String get bookingNoteAllAccepted =>
      'Tous les créateurs ont accepté. Vous pouvez maintenant payer : les fonds restent en séquestre jusqu\'à la validation de la livraison.';

  @override
  String get bookingNotePendingCreator =>
      'Vous avez déjà répondu à cette invitation.';

  @override
  String get bookingNoteConfirmed =>
      'Réservation confirmée : la discussion est ouverte.';

  @override
  String get bookingNoteCancelled => 'Cette réservation a été annulée.';

  @override
  String get bookingNoteDisputed =>
      'Un litige est en cours sur cette réservation.';

  @override
  String get invitationsTitle => 'Invitations';

  @override
  String get invitationsEmpty => 'Aucune invitation en attente';

  @override
  String get invitationsEmptyHint =>
      'Vous serez prévenu quand une marque vous invitera.';

  @override
  String invitationsPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations en attente',
      one: '1 invitation en attente',
    );
    return '$_temp0';
  }

  @override
  String get invitationsSeeAll => 'Voir mes invitations';

  @override
  String get invitationReceived => 'Invitation reçue';

  @override
  String get invitationAccept => 'Accepter';

  @override
  String get invitationDecline => 'Refuser';

  @override
  String get invitationAcceptTitle => 'Accepter l\'invitation ?';

  @override
  String invitationAcceptBody(String role) {
    return 'Vous vous engagez à intervenir comme $role. La marque en sera informée.';
  }

  @override
  String get invitationDeclineTitle => 'Refuser l\'invitation ?';

  @override
  String invitationDeclineBody(String role) {
    return 'Vous renoncez à intervenir comme $role. Un autre créateur sera recherché pour cette place.';
  }

  @override
  String get chatListTitle => 'Messages';

  @override
  String get chatListEmpty => 'Aucune conversation';

  @override
  String get chatListEmptyHint =>
      'La discussion s\'ouvre quand une réservation est confirmée.';

  @override
  String get chatTitle => 'Discussion';

  @override
  String get chatTitleBooking => 'Réservation';

  @override
  String get chatTitleCampaign => 'Campagne';

  @override
  String get chatNoMessageYet => 'Aucun message pour l\'instant';

  @override
  String chatUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages non lus',
      one: '1 message non lu',
    );
    return '$_temp0';
  }

  @override
  String get chatEmpty => 'Aucun message';

  @override
  String get chatEmptyHint => 'Écrivez le premier message.';

  @override
  String get chatMessageHint => 'Votre message';

  @override
  String get chatSend => 'Envoyer';

  @override
  String get chatSending => 'Envoi en cours…';

  @override
  String get chatAttach => 'Joindre un fichier';

  @override
  String get chatAttachment => 'Pièce jointe';

  @override
  String get chatAttachmentOpen => 'Ouvrir la pièce jointe';

  @override
  String get chatAttachmentScanning => 'Analyse du fichier en cours…';

  @override
  String get chatAttachmentBlocked =>
      'Fichier bloqué par l\'analyse de sécurité';

  @override
  String get chatMessageRemoved => 'Message retiré par la modération';

  @override
  String get chatRead => 'Lu';

  @override
  String get chatReportMessage => 'Signaler ce message';

  @override
  String get chatDiscard => 'Supprimer';

  @override
  String get chatLoadOlder => 'Voir les messages précédents';

  @override
  String get chatConnecting => 'Connexion en cours…';

  @override
  String get chatOffline =>
      'Hors connexion : reconnexion en cours. Les messages manqués seront rechargés.';

  @override
  String get chatNotAvailable =>
      'La discussion n\'est pas encore ouverte pour cette réservation.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'Aucune notification';

  @override
  String get notificationsEmptyHint =>
      'Les invitations, messages et mises à jour de vos réservations apparaissent ici.';

  @override
  String get notificationsMarkAllRead => 'Tout marquer comme lu';

  @override
  String notificationsBellUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count non lues',
      one: 'Notifications, 1 non lue',
    );
    return '$_temp0';
  }

  @override
  String get notificationUnread => 'Non lue';

  @override
  String get notificationUntitled => 'Notification';

  @override
  String get errorInviteExpired => 'Cette invitation a expiré.';

  @override
  String get errorBookingNotPending =>
      'Cette réservation n\'attend plus de réponse.';

  @override
  String get errorFileNotScanned =>
      'Ce fichier est en cours d\'analyse ; réessayez dans un instant.';

  @override
  String get errorFileRejected =>
      'Ce fichier a été refusé par l\'analyse de sécurité.';

  @override
  String get payTitle => 'Paiement sécurisé';

  @override
  String get payEscrowExplain =>
      'Votre paiement est placé en séquestre : les créateurs ne sont payés qu\'après validation de la livraison.';

  @override
  String payAction(String total) {
    return 'Payer $total';
  }

  @override
  String get payActionNoAmount => 'Payer en séquestre';

  @override
  String get payResume => 'Reprendre le paiement';

  @override
  String get payRecheck => 'Vérifier le paiement';

  @override
  String get payConfirming => 'Paiement en cours de confirmation…';

  @override
  String get payCanceled => 'Paiement annulé. Aucun montant n\'a été débité.';

  @override
  String get payFailed => 'Le paiement a échoué. Vous pouvez réessayer.';

  @override
  String get payTimedOut =>
      'La confirmation prend plus de temps que prévu. Vérifiez à nouveau dans un instant : ne payez pas une seconde fois.';

  @override
  String get payUnsupported =>
      'Le paiement n\'est pas disponible sur le web. Payez depuis l\'application mobile.';

  @override
  String get payConfirmTitle => 'Confirmer le paiement';

  @override
  String payConfirmAmount(String total) {
    return 'Total : $total';
  }

  @override
  String payConfirmFee(String fee) {
    return 'Dont frais de service : $fee';
  }

  @override
  String get payConfirmBody =>
      'Les fonds sont conservés en séquestre et libérés aux créateurs après la validation de la livraison.';

  @override
  String get payConfirmAction => 'Payer';

  @override
  String get paymentTitle => 'Paiement';

  @override
  String get paymentAmount => 'Montant payé';

  @override
  String get paymentFee => 'Frais de service';

  @override
  String get paymentEscrowBalance => 'Solde en séquestre';

  @override
  String get paymentPaidOn => 'Payé le';

  @override
  String get paymentShares => 'Parts des créateurs';

  @override
  String get paymentYourShare => 'Votre part';

  @override
  String paymentReleasedOn(String date) {
    return 'Libérée le $date';
  }

  @override
  String get paymentRefunds => 'Remboursements';

  @override
  String get paymentStatusPending => 'En attente';

  @override
  String get paymentStatusEscrowed => 'En séquestre';

  @override
  String get paymentStatusPartiallyReleased => 'Partiellement libéré';

  @override
  String get paymentStatusReleased => 'Libéré';

  @override
  String get paymentStatusRefunded => 'Remboursé';

  @override
  String get paymentStatusFailed => 'Échoué';

  @override
  String get paymentStatusUnknown => 'Statut inconnu';

  @override
  String get splitStatusPending => 'En séquestre';

  @override
  String get splitStatusReleased => 'Libérée';

  @override
  String get splitStatusRefunded => 'Remboursée';

  @override
  String get refundStatusPending => 'En cours';

  @override
  String get refundStatusSucceeded => 'Effectué';

  @override
  String get refundStatusFailed => 'Échoué';

  @override
  String get payoutTitle => 'Compte de paiement';

  @override
  String get payoutHeadline => 'Recevoir vos paiements';

  @override
  String get payoutReadyBody =>
      'Votre compte est prêt : vos gains peuvent être versés.';

  @override
  String get payoutNotReadyBody =>
      'Configurez votre compte de paiement pour être invité sur des productions et recevoir vos gains.';

  @override
  String get payoutCheckDetails => 'Informations transmises';

  @override
  String get payoutCheckCharges => 'Compte vérifié';

  @override
  String get payoutCheckPayouts => 'Versements activés';

  @override
  String get payoutStart => 'Configurer mon compte';

  @override
  String get payoutContinue => 'Continuer la configuration';

  @override
  String get payoutRefresh => 'Actualiser';

  @override
  String get payoutOpened =>
      'La page de configuration s\'est ouverte. Revenez ici ensuite pour actualiser l\'état.';

  @override
  String get payoutStatusNotStarted => 'Non configuré';

  @override
  String get payoutStatusPending => 'En cours';

  @override
  String get payoutStatusComplete => 'Actif';

  @override
  String get payoutStatusRestricted => 'Restreint';

  @override
  String get payoutBannerTitle => 'Compte de paiement à configurer';

  @override
  String get payoutBannerBody =>
      'Sans compte de paiement actif, vous ne pouvez pas être invité ni payé.';

  @override
  String get payoutBannerAction => 'Configurer';

  @override
  String get errorPaymentAlreadyProcessed => 'Ce paiement a déjà été effectué.';

  @override
  String get errorBookingNotReadyForPayment =>
      'Tous les créateurs doivent avoir accepté avant de payer.';

  @override
  String get errorPaymentsNotConfigured =>
      'Les paiements ne sont pas encore configurés. Réessayez plus tard.';

  @override
  String get errorPaymentProviderUnavailable =>
      'Le service de paiement est momentanément indisponible. Réessayez dans un instant.';

  @override
  String get errorPaymentRejected =>
      'Le paiement a été refusé. Vérifiez votre moyen de paiement.';

  @override
  String get errorPayoutAccountNotReady =>
      'Le compte de paiement d\'un créateur n\'est pas prêt.';

  @override
  String get errorNoPayment =>
      'Aucun paiement n\'existe pour cette réservation.';

  @override
  String get errorFundsFrozen => 'Les fonds sont gelés pendant le litige.';

  @override
  String get deliveryTitle => 'Livraisons';

  @override
  String get deliveryNone => 'Aucune livraison pour l\'instant.';

  @override
  String get deliveryStatusPending => 'À livrer';

  @override
  String get deliveryStatusUnderReview => 'En relecture';

  @override
  String get deliveryStatusApproved => 'Approuvée';

  @override
  String get deliveryStatusRevision => 'Révision demandée';

  @override
  String get deliveryStatusUnknown => 'Statut inconnu';

  @override
  String get deliverableDraft => 'Brouillon';

  @override
  String get deliverableFinal => 'Final';

  @override
  String get deliverableRaw => 'Brut';

  @override
  String get deliverableUnknown => 'Fichier';

  @override
  String deliverySummaryBrand(int approved, int total) {
    return '$approved sur $total livraisons approuvées';
  }

  @override
  String deliverySummaryToReview(int count) {
    return '$count à relire';
  }

  @override
  String get deliveryViewAll => 'Voir les livraisons';

  @override
  String deliverySubmittedOn(String date) {
    return 'Livrée le $date';
  }

  @override
  String deliveryRevisionCount(int used, int max) {
    return 'Révisions utilisées : $used sur $max';
  }

  @override
  String deliveryYourComment(String comment) {
    return 'Votre demande : $comment';
  }

  @override
  String get deliveryNoVisibleFile => 'Aucun fichier visible pour l\'instant.';

  @override
  String get deliveryWaitingCreator =>
      'En attente de la livraison du créateur.';

  @override
  String get deliveryScanPending =>
      'Les fichiers sont en cours d\'analyse : l\'approbation sera possible dès qu\'ils seront sains.';

  @override
  String get deliveryRevisionLimit =>
      'Plafond de révisions atteint : approuvez, négociez avec le créateur ou signalez un problème.';

  @override
  String get deliveryApprove => 'Approuver';

  @override
  String get deliveryApproveTitle => 'Approuver cette livraison ?';

  @override
  String deliveryApproveBody(String name) {
    return 'Vous validez le travail de $name. Sa part du paiement lui sera libérée et cette action est définitive.';
  }

  @override
  String get deliveryRequestRevision => 'Demander une révision';

  @override
  String get deliveryRevisionTitle => 'Demander une révision';

  @override
  String get deliveryRevisionHint => 'Ce qui doit être modifié';

  @override
  String get deliveryRevisionRequired => 'Expliquez ce qui doit être modifié.';

  @override
  String get deliveryRevisionSend => 'Envoyer la demande';

  @override
  String deliveryFileOpen(String type) {
    return 'Ouvrir le fichier $type';
  }

  @override
  String get deliveryFileScanning => 'Analyse du fichier en cours…';

  @override
  String get deliveryFileBlocked =>
      'Fichier bloqué : il n\'a pas passé l\'analyse.';

  @override
  String get deliverTitle => 'Ma livraison';

  @override
  String get deliverMyDelivery => 'Livraison';

  @override
  String get deliverNone => 'Aucune livraison n\'est attendue pour l\'instant.';

  @override
  String get deliverAction => 'Livrer mes fichiers';

  @override
  String get deliverViewMine => 'Voir ma livraison';

  @override
  String get deliverTypesHelp =>
      'Brouillon : pour avis. Final : rendu définitif. Brut : fichiers sources, visibles par la marque une fois votre part libérée. Ajoutez au moins un brouillon ou un final.';

  @override
  String get deliverAddFiles => 'Ajouter des fichiers';

  @override
  String get deliverRemove => 'Retirer le fichier';

  @override
  String get deliverUploaded => 'Envoyé';

  @override
  String get deliverWaitUploads =>
      'Attendez la fin des envois avant de soumettre.';

  @override
  String get deliverNeedsReviewable =>
      'Ajoutez au moins un fichier Brouillon ou Final : des fichiers bruts seuls ne peuvent pas être relus.';

  @override
  String deliverTooMany(int max) {
    return 'Au plus $max fichiers par livraison.';
  }

  @override
  String get deliverSubmit => 'Soumettre la livraison';

  @override
  String get deliverSubmitTitle => 'Soumettre la livraison ?';

  @override
  String get deliverSubmitBody =>
      'La marque pourra relire vos fichiers. Vous ne pourrez plus en ajouter tant qu\'elle n\'a pas répondu.';

  @override
  String get deliverUnderReview =>
      'Votre livraison est en cours de relecture par la marque.';

  @override
  String get deliverApproved => 'Votre livraison est approuvée.';

  @override
  String get deliverRevisionAsked => 'La marque demande une révision';

  @override
  String get reviewTitle => 'Donner un avis';

  @override
  String get reviewOpenAction => 'Donner un avis';

  @override
  String get reviewBrand => 'La marque';

  @override
  String get reviewBrandIntro => 'Notez les créateurs de cette production.';

  @override
  String get reviewCreatorIntro => 'Notez votre collaboration avec la marque.';

  @override
  String reviewStars(int count) {
    return '$count sur 5';
  }

  @override
  String get reviewRatingRequired => 'Choisissez une note de 1 à 5.';

  @override
  String get reviewComment => 'Commentaire (facultatif)';

  @override
  String get reviewSend => 'Envoyer l\'avis';

  @override
  String get reviewDone => 'Avis envoyé, merci.';

  @override
  String get reviewAlready => 'Vous avez déjà donné votre avis.';

  @override
  String get disputeOpenAction => 'Signaler un problème';

  @override
  String get disputeTitle => 'Ouvrir un litige';

  @override
  String get disputeBody =>
      'Un litige gèle les fonds jusqu\'à la décision de l\'équipe YouGC. Essayez d\'abord d\'en parler dans la discussion.';

  @override
  String get disputeReason => 'Décrivez le problème';

  @override
  String get disputeReasonRequired =>
      'Décrivez le problème pour ouvrir un litige.';

  @override
  String get disputeSubmit => 'Ouvrir le litige';

  @override
  String get disputeBack => 'Retour';

  @override
  String get errorDeliveryNotOpen =>
      'Cette livraison n\'accepte plus de fichiers.';

  @override
  String get errorBookingNotActive => 'Cette réservation n\'est plus active.';

  @override
  String get errorNothingToReview =>
      'Ajoutez au moins un fichier Brouillon ou Final.';

  @override
  String get errorRevisionLimit =>
      'Le nombre de révisions incluses est atteint.';

  @override
  String get errorFileAlreadySubmitted => 'Ce fichier a déjà été envoyé.';

  @override
  String get errorDisputeAlreadyOpen =>
      'Un litige est déjà ouvert sur cette réservation.';

  @override
  String get errorBookingNotCompleted =>
      'Cette action n’est possible qu’une fois la réservation terminée (avis, pourboire).';

  @override
  String get errorReviewAlreadyPosted => 'Vous avez déjà donné votre avis.';

  @override
  String get ugcObjectiveAwareness => 'Notoriété';

  @override
  String get ugcObjectiveAwarenessHint =>
      'Faire connaître la marque au plus grand nombre.';

  @override
  String get ugcObjectiveUgcCreation => 'Création de contenu';

  @override
  String get ugcObjectiveUgcCreationHint =>
      'Obtenir des vidéos authentiques à réutiliser dans vos publicités.';

  @override
  String get ugcObjectiveConversions => 'Ventes';

  @override
  String get ugcObjectiveConversionsHint =>
      'Générer des visites et des achats.';

  @override
  String get ugcObjectiveEvent => 'Événement';

  @override
  String get ugcObjectiveEventHint =>
      'Annoncer ou couvrir un lancement, une ouverture, un évènement.';

  @override
  String get ugcObjectiveSeeding => 'Envoi de produits';

  @override
  String get ugcObjectiveSeedingHint =>
      'Envoyer vos produits à des créateurs qui en parlent.';

  @override
  String get ugcObjectiveUnknown => 'Objectif inconnu';

  @override
  String get ugcStatusSetup => 'Préparation';

  @override
  String get ugcStatusMatching => 'Sélection des créateurs';

  @override
  String get ugcStatusActive => 'En cours';

  @override
  String get ugcStatusReviewing => 'Validation des contenus';

  @override
  String get ugcStatusCompleted => 'Terminée';

  @override
  String get ugcStatusCancelled => 'Annulée';

  @override
  String get ugcStatusUnknown => 'Statut inconnu';

  @override
  String get ugcCreatorPending => 'Offre envoyée';

  @override
  String get ugcCreatorAccepted => 'Accepté';

  @override
  String get ugcCreatorDeclined => 'Refusé';

  @override
  String get ugcCreatorReplaced => 'Remplacé';

  @override
  String get ugcCreatorDelivered => 'Contenus livrés';

  @override
  String get ugcCreatorPaid => 'Payé';

  @override
  String get ugcCreatorRemoved => 'Retiré';

  @override
  String get ugcCreatorUnknown => 'Statut inconnu';

  @override
  String get ugcDeliverablePending => 'À valider';

  @override
  String get ugcDeliverableRevision => 'Révision demandée';

  @override
  String get ugcDeliverableApproved => 'Approuvé';

  @override
  String get ugcWizardTitleNew => 'Nouvelle campagne UGC';

  @override
  String get ugcWizardTitleEdit => 'Modifier la campagne';

  @override
  String get ugcWizardExit => 'Quitter l\'assistant';

  @override
  String ugcWizardProgress(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get ugcWizardBack => 'Retour';

  @override
  String get ugcWizardContinue => 'Continuer';

  @override
  String get ugcCreate => 'Créer la campagne';

  @override
  String get ugcSave => 'Enregistrer';

  @override
  String get ugcAdd => 'Ajouter';

  @override
  String get ugcStepObjectiveTitle => 'Quel est votre objectif ?';

  @override
  String get ugcStepObjectiveHint =>
      'Donnez un nom à la campagne et choisissez ce que vous voulez obtenir.';

  @override
  String get ugcFieldName => 'Nom de la campagne';

  @override
  String get ugcStepProductTitle => 'Quel produit mettez-vous en avant ?';

  @override
  String get ugcStepProductHint => 'Les créateurs liront cette description.';

  @override
  String get ugcFieldProductType => 'Type de produit';

  @override
  String get ugcFieldProductDescription => 'Description (facultatif)';

  @override
  String get ugcFieldShips => 'J\'envoie le produit aux créateurs';

  @override
  String get ugcFieldShipsHint =>
      'Active le suivi de l\'expédition et de la réception.';

  @override
  String get ugcStepPlatformsTitle => 'Où publier ?';

  @override
  String get ugcStepPlatformsHint => 'Choisissez au moins un réseau.';

  @override
  String get ugcFieldFormats => 'Formats';

  @override
  String get ugcFormatAdd => 'Ajouter un format';

  @override
  String get ugcStepToneTitle => 'Ton et pays ciblés';

  @override
  String get ugcStepToneHint =>
      'Facultatif : aide à trouver les bons créateurs.';

  @override
  String get ugcFieldTone => 'Ton';

  @override
  String get ugcFieldCountries => 'Pays ciblés';

  @override
  String get ugcStepDatesTitle => 'Dates';

  @override
  String get ugcStepDatesHint =>
      'Facultatif : la période de publication souhaitée.';

  @override
  String ugcDatesRange(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String get ugcDatesNone => 'Pas de dates';

  @override
  String get ugcDatesPick => 'Choisir la période';

  @override
  String get ugcDatesClear => 'Retirer les dates';

  @override
  String get ugcStepSizeTitle => 'Quelle taille de campagne ?';

  @override
  String get ugcStepSizeHint =>
      'Indiquez une seule grandeur : le serveur calcule les deux autres.';

  @override
  String get ugcSizeCreators => 'Nombre de créateurs';

  @override
  String get ugcSizeBudget => 'Budget total';

  @override
  String get ugcSizeReach => 'Portée visée';

  @override
  String get ugcEstimate => 'Estimer';

  @override
  String get ugcPlanTitle => 'Plan estimé';

  @override
  String get ugcPlanCreators => 'Créateurs';

  @override
  String get ugcPlanBudget => 'Budget';

  @override
  String get ugcPlanReach => 'Portée estimée';

  @override
  String get ugcPlanAvgPrice => 'Prix moyen par vidéo';

  @override
  String get ugcPlanAvgViews => 'Vues moyennes par vidéo';

  @override
  String get ugcPlanPool =>
      'Estimation fondée sur les créateurs de la plateforme.';

  @override
  String get ugcPlanDefault =>
      'Estimation indicative : peu de créateurs correspondent encore.';

  @override
  String get ugcStepRecapTitle => 'Récapitulatif';

  @override
  String get ugcStepRecapHint =>
      'Vérifiez avant de créer. Vous pourrez encore modifier tant que la campagne n\'est pas lancée.';

  @override
  String get ugcRecapObjective => 'Objectif';

  @override
  String get ugcCampaignsTitle => 'Mes campagnes UGC';

  @override
  String get ugcCampaignNew => 'Nouvelle campagne UGC';

  @override
  String get ugcCampaignsEmpty => 'Aucune campagne';

  @override
  String get ugcCampaignsEmptyHint =>
      'Lancez une campagne pour recevoir des vidéos de créateurs.';

  @override
  String get ugcCampaignUnnamed => 'Campagne sans nom';

  @override
  String get ugcCampaignTitle => 'Campagne';

  @override
  String get ugcCampaignOpen => 'Voir la campagne';

  @override
  String ugcCreatorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créateurs',
      one: '1 créateur',
    );
    return '$_temp0';
  }

  @override
  String get ugcStepEditAnswers => 'Modifier mes réponses';

  @override
  String get ugcStatCommitted => 'Montant engagé';

  @override
  String get ugcStatEscrowed => 'Fonds en séquestre';

  @override
  String get ugcStatReleased => 'Libéré aux créateurs';

  @override
  String get ugcStatTargetReach => 'Portée visée';

  @override
  String get ugcStatOffersQueued => 'Offres en attente d\'envoi';

  @override
  String get ugcStatOffersSent => 'Offres envoyées';

  @override
  String get ugcStatToReview => 'Contenus à valider';

  @override
  String ugcStatProgress(int percent) {
    return '$percent %';
  }

  @override
  String get ugcCreatorsTitle => 'Créateurs';

  @override
  String get ugcCreatorsEmpty => 'Aucun créateur pour le moment.';

  @override
  String ugcDeadline(String date) {
    return 'Échéance : $date';
  }

  @override
  String get ugcHistoryTitle => 'Historique';

  @override
  String ugcHistoryChange(String from, String to) {
    return '$from → $to';
  }

  @override
  String get ugcCancel => 'Annuler la campagne';

  @override
  String get ugcCancelTitle => 'Annuler cette campagne ?';

  @override
  String get ugcCancelBody =>
      'Les offres en cours sont retirées. Le dépôt éventuel est remboursé par le serveur, moins les frais de traitement.';

  @override
  String get ugcCancelReason => 'Motif (facultatif)';

  @override
  String get ugcCancelConfirm => 'Annuler la campagne';

  @override
  String get ugcOffersTitle => 'Envoyer les offres';

  @override
  String get ugcOffersBody =>
      'Les créateurs choisis reçoivent leur offre ; elles partent par vagues pour ne pas surcharger les créateurs.';

  @override
  String ugcOffersQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offres en attente d\'envoi',
      one: '1 offre en attente d\'envoi',
    );
    return '$_temp0';
  }

  @override
  String get ugcOffersSend => 'Envoyer les offres';

  @override
  String get ugcPayWaiting =>
      'Le paiement sera possible dès qu\'au moins un créateur aura accepté son offre.';

  @override
  String get ugcBriefTitle => 'Brief de campagne';

  @override
  String get ugcBriefIntro =>
      'Le brief est ce que les créateurs lisent avant d\'accepter. Laissez l\'IA le rédiger à partir de vos réponses, puis ajustez-le.';

  @override
  String get ugcBriefGenerate => 'Générer avec l\'IA';

  @override
  String get ugcBriefWrite => 'Écrire moi-même';

  @override
  String get ugcBriefRegenerate => 'Régénérer avec l\'IA';

  @override
  String get ugcBriefRegenerateTitle => 'Régénérer le brief ?';

  @override
  String get ugcBriefRegenerateBody =>
      'Le brief actuel sera remplacé par une nouvelle version.';

  @override
  String get ugcBriefByAi => 'Rédigé par l\'IA, modifiable.';

  @override
  String get ugcBriefManual => 'Rédigé par vous.';

  @override
  String get ugcBriefLocked =>
      'Les offres sont parties : le brief n\'est plus modifiable.';

  @override
  String get ugcBriefText => 'Texte du brief';

  @override
  String get ugcBriefGuidelines => 'Consignes';

  @override
  String get ugcBriefDeliverables => 'Contenus attendus';

  @override
  String get ugcBriefAddDeliverable => 'Ajouter un contenu';

  @override
  String get ugcBriefRemoveDeliverable => 'Retirer ce contenu';

  @override
  String get ugcBriefFormat => 'Format (ex. vidéo verticale)';

  @override
  String get ugcBriefCount => 'Nombre';

  @override
  String get ugcBriefDuration => 'Durée (secondes)';

  @override
  String get ugcBriefSaved => 'Brief enregistré.';

  @override
  String get ugcBriefContinue => 'Continuer vers la sélection';

  @override
  String get ugcShortlistTitle => 'Sélection des créateurs';

  @override
  String ugcShortlistTarget(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créateurs',
      one: '1 créateur',
    );
    return 'Objectif : $_temp0';
  }

  @override
  String get ugcShortlistByAi =>
      'Classement par l\'IA selon l\'adéquation avec votre marque.';

  @override
  String get ugcShortlistByRules =>
      'Classement selon l\'adéquation avec votre marque.';

  @override
  String get ugcShortlistDone => 'La sélection est déjà confirmée.';

  @override
  String get ugcShortlistEmpty => 'Aucun créateur disponible';

  @override
  String get ugcShortlistEmptyHint =>
      'Modifiez vos critères (réseaux, pays) pour élargir la recherche.';

  @override
  String ugcShortlistConfirm(int count) {
    return 'Confirmer ma sélection ($count)';
  }

  @override
  String get ugcShortlistAuto => 'Choisir automatiquement les meilleurs';

  @override
  String ugcAvgViews(String views) {
    return '$views vues en moyenne';
  }

  @override
  String ugcEngagement(String rate) {
    return '$rate d\'engagement';
  }

  @override
  String ugcPricePerVideo(String price) {
    return '$price par vidéo';
  }

  @override
  String ugcBrandFit(String score) {
    return 'Adéquation avec la marque : $score';
  }

  @override
  String get ugcContentsTitle => 'Contenus';

  @override
  String get ugcContentsNone => 'Aucun contenu déposé pour le moment.';

  @override
  String get ugcContentsNoneYet => 'Vous n\'avez encore rien déposé.';

  @override
  String get ugcApproveTitle => 'Approuver ce contenu ?';

  @override
  String get ugcApproveDraftBody =>
      'Le créateur pourra déposer la version finale. Rien n\'est payé à cette étape.';

  @override
  String get ugcUploadTitle => 'Déposer un contenu';

  @override
  String get ugcUploadHint =>
      'Brouillon pour validation, puis version finale. Les fichiers bruts restent cachés à la marque jusqu\'à la libération de votre part.';

  @override
  String get ugcUploadPick => 'Choisir un fichier';

  @override
  String get ugcUploading => 'Envoi en cours';

  @override
  String get ugcUploadDone => 'Contenu déposé.';

  @override
  String get ugcInsightsTitle => 'Résultats';

  @override
  String get ugcInsightsOverview => 'Vue d\'ensemble';

  @override
  String get ugcInsightsEmpty => 'Aucune statistique saisie pour le moment.';

  @override
  String get ugcInsightsEstimated =>
      'CPM, valeur média et ROI sont des estimations du serveur.';

  @override
  String get ugcInsightsRanking => 'Classement des créateurs';

  @override
  String get ugcInsightReporting => 'Créateurs ayant saisi leurs résultats';

  @override
  String ugcInsightReportingValue(int reporting, int total) {
    return '$reporting sur $total';
  }

  @override
  String get ugcInsightViews => 'Vues';

  @override
  String get ugcInsightLikes => 'J\'aime';

  @override
  String get ugcInsightComments => 'Commentaires';

  @override
  String get ugcInsightShares => 'Partages';

  @override
  String get ugcInsightSaves => 'Enregistrements';

  @override
  String get ugcInsightEngagement => 'Engagement';

  @override
  String get ugcInsightSpend => 'Dépense déclarée';

  @override
  String get ugcInsightCpm => 'CPM';

  @override
  String get ugcInsightBenchmarkCpm => 'CPM de référence';

  @override
  String get ugcInsightMediaValue => 'Valeur média estimée';

  @override
  String get ugcInsightRoi => 'ROI estimé';

  @override
  String get ugcInsightReachAchieved => 'Portée atteinte';

  @override
  String ugcInsightViewsCount(String count) {
    return '$count vues';
  }

  @override
  String ugcInsightCpmValue(String value) {
    return 'CPM $value';
  }

  @override
  String get ugcInsightRecord => 'Saisir les statistiques';

  @override
  String get ugcInsightHistory => 'Historique des statistiques';

  @override
  String get ugcInsightFormTitle => 'Statistiques du contenu publié';

  @override
  String get ugcInsightFormHint =>
      'Indiquez le lien de la publication et ses chiffres actuels.';

  @override
  String get ugcInsightPostUrl => 'Lien de la publication';

  @override
  String get ugcInsightSave => 'Enregistrer';

  @override
  String get ugcReportTitle => 'Rapport de campagne';

  @override
  String get ugcReportPdf => 'Télécharger le PDF';

  @override
  String get ugcReportCsv => 'Télécharger le CSV';

  @override
  String get ugcReportSaved => 'Rapport enregistré.';

  @override
  String get ugcOffersMineTitle => 'Mes offres de campagne';

  @override
  String get ugcOffersEmpty => 'Aucune offre';

  @override
  String get ugcOffersEmptyHint =>
      'Complétez votre profil UGC pour recevoir des offres de marques.';

  @override
  String get ugcOfferTitle => 'Offre de campagne';

  @override
  String get ugcOfferNotFound => 'Cette offre est introuvable.';

  @override
  String get ugcOfferBrand => 'Marque';

  @override
  String get ugcOfferPrice => 'Votre rémunération';

  @override
  String get ugcOfferDeadline => 'Livraison avant le';

  @override
  String get ugcOfferExpires => 'Offre valable jusqu\'au';

  @override
  String ugcOfferExpiresOn(String date) {
    return 'Valable jusqu\'au $date';
  }

  @override
  String get ugcOfferShips => 'Le produit vous sera envoyé par la marque.';

  @override
  String get ugcOfferAccept => 'Accepter l\'offre';

  @override
  String get ugcOfferDecline => 'Refuser';

  @override
  String get ugcOfferDeclineTitle => 'Refuser cette offre ?';

  @override
  String get ugcOfferDeclineBody =>
      'Cette décision est définitive : la marque proposera la place à un autre créateur.';

  @override
  String get ugcProfileTitle => 'Profil UGC';

  @override
  String get ugcProfileLinkHint => 'Réseau, audience et tarif par vidéo';

  @override
  String get ugcProfileIntro =>
      'Ces informations servent à vous proposer les bonnes campagnes. Votre palier et vos scores sont calculés par la plateforme.';

  @override
  String get ugcProfileHandle => 'Identifiant du compte';

  @override
  String get ugcProfileAvgViews => 'Vues moyennes par vidéo';

  @override
  String get ugcProfileEngagement => 'Taux d\'engagement (%)';

  @override
  String get ugcProfileEngagementHint => 'Par exemple 4,5';

  @override
  String get ugcProfileFrequency => 'Publications par semaine (facultatif)';

  @override
  String get ugcProfilePrice => 'Tarif par vidéo';

  @override
  String get ugcProfileAcceptsPaid => 'J\'accepte les missions rémunérées';

  @override
  String get ugcProfileAcceptsGifted => 'J\'accepte les produits offerts';

  @override
  String get ugcProfileAcceptsGiftedHint =>
      'Envoi de produit en échange d\'un contenu.';

  @override
  String get ugcProfileCategories => 'Catégories (5 au plus)';

  @override
  String get ugcProfileTags => 'Styles et formats (15 au plus)';

  @override
  String get ugcProfileSaved => 'Profil UGC enregistré.';

  @override
  String ugcProfileTier(String tier) {
    return 'Palier : $tier';
  }

  @override
  String ugcProfileScore(String score) {
    return 'Score de performance : $score';
  }

  @override
  String ugcProfileReliability(String score) {
    return 'Fiabilité : $score';
  }

  @override
  String ugcProfileDeliveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return 'Délai moyen de livraison : $_temp0';
  }

  @override
  String get errorCampaignNotEditable => 'La campagne n\'est plus modifiable.';

  @override
  String get errorCampaignNotMatching =>
      'La campagne n\'est pas à l\'étape de sélection des créateurs.';

  @override
  String get errorCampaignNotActive => 'La campagne n\'est pas active.';

  @override
  String get errorCampaignNotReadyForPayment =>
      'Aucun créateur n\'a encore accepté : le paiement n\'est pas possible.';

  @override
  String get errorCreatorsOutOfRange =>
      'Le nombre de créateurs est hors des limites autorisées.';

  @override
  String get errorUgcBudgetExceeded => 'Le budget serait dépassé.';

  @override
  String get errorBriefRequired =>
      'Écrivez ou générez le brief avant de continuer.';

  @override
  String get errorShortlistInvalid =>
      'Cette sélection n\'est plus valable : un créateur n\'est plus disponible.';

  @override
  String get errorShortlistAlreadyComplete =>
      'La sélection est déjà confirmée.';

  @override
  String get errorNotEnoughCreators =>
      'Pas assez de créateurs disponibles pour cette campagne.';

  @override
  String get errorOfferNotOpen => 'Cette offre n\'est plus ouverte.';

  @override
  String get errorOfferExpired => 'Cette offre a expiré.';

  @override
  String get errorNotDeliverable =>
      'Cette offre n\'accepte pas de contenu pour le moment.';

  @override
  String get errorDraftAfterFinal =>
      'Un brouillon ne peut plus être déposé après la version finale.';

  @override
  String get errorDraftNotApproved =>
      'Le brouillon doit être approuvé avant la version finale.';

  @override
  String get errorDeliverableNotOpen =>
      'Ce contenu n\'attend pas de nouvelle version.';

  @override
  String get errorRawNotReviewed => 'Les fichiers bruts ne se valident pas.';

  @override
  String get errorProductNotReceived =>
      'Vous pourrez livrer après réception du produit.';

  @override
  String get errorInconsistentMetrics =>
      'Ces chiffres sont incohérents : vérifiez-les.';

  @override
  String get errorContentNotPublished => 'Le contenu n\'est pas encore publié.';

  @override
  String get errorUgcProfileInvalid =>
      'Profil invalide : catégorie, style ou audience inconnus.';

  @override
  String get shippingTitle => 'Envoi du produit';

  @override
  String get shippingStatusToShip => 'À expédier';

  @override
  String get shippingStatusShipped => 'Expédié';

  @override
  String get shippingStatusDelivered => 'Livré';

  @override
  String get shippingStatusReceived => 'Reçu';

  @override
  String get shippingStatusLost => 'Perdu';

  @override
  String get shippingAddressLabel => 'Adresse de livraison';

  @override
  String get shippingAddressHint => 'Nom, rue, code postal, ville, pays';

  @override
  String get shippingAddressPrivacy =>
      'Votre adresse n\'est visible que de la marque.';

  @override
  String get shippingAddressSave => 'Enregistrer mon adresse';

  @override
  String get shippingAddressSaved => 'Adresse enregistrée.';

  @override
  String get shippingAddressRequired => 'Saisissez votre adresse.';

  @override
  String get shippingWaitingAddress =>
      'Le créateur n\'a pas encore indiqué son adresse.';

  @override
  String get shippingWaitingProduct => 'La marque va vous envoyer le produit.';

  @override
  String get shippingCarrier => 'Transporteur';

  @override
  String get shippingTracking => 'Numéro de suivi';

  @override
  String get shippingFieldsRequired =>
      'Renseignez le transporteur et le numéro de suivi.';

  @override
  String get shippingShipAction => 'Marquer comme expédié';

  @override
  String get shippingMarkDelivered => 'Marquer comme livré';

  @override
  String get shippingMarkLost => 'Signaler comme perdu';

  @override
  String get shippingLostTitle => 'Signaler le colis perdu ?';

  @override
  String get shippingLostBody =>
      'Le colis sera marqué comme perdu pour ce créateur.';

  @override
  String get shippingReceivedAction => 'J\'ai reçu le produit';

  @override
  String get shippingReceivedHint =>
      'Le délai de livraison démarre à la confirmation de réception.';

  @override
  String get shippingLostCreator =>
      'Le colis est signalé perdu. Écrivez à la marque par la messagerie.';

  @override
  String shippingTrackingLine(String carrier, String tracking) {
    return '$carrier · suivi $tracking';
  }

  @override
  String shippingShippedOn(String date) {
    return 'Expédié le $date';
  }

  @override
  String shippingReceivedOn(String date) {
    return 'Reçu le $date';
  }

  @override
  String get shippingUploadLocked =>
      'Le dépôt de contenu s\'ouvre après réception du produit.';

  @override
  String get errorAddressMissing =>
      'Le créateur n\'a pas encore indiqué son adresse.';

  @override
  String get errorShippingClosed =>
      'L\'envoi est clôturé : il ne peut plus être modifié.';

  @override
  String get errorShippingNotAvailable =>
      'Cette étape d\'envoi n\'est pas possible pour le moment.';

  @override
  String get errorNoShippingRequired =>
      'Cette campagne n\'implique pas d\'envoi de produit.';

  @override
  String get navAdminPayments => 'Paiements';

  @override
  String get navAdminDisputes => 'Litiges';

  @override
  String get navAdminMore => 'Plus';

  @override
  String get adminFilterAll => 'Tous';

  @override
  String get adminReasonRequired => 'Indiquez un motif.';

  @override
  String get adminDashboardUsers => 'Utilisateurs';

  @override
  String get adminDashboardPendingCreators => 'Créateurs à valider';

  @override
  String get adminDashboardOpenDisputes => 'Litiges ouverts';

  @override
  String get adminDashboardEscrowed => 'Fonds en séquestre';

  @override
  String get adminDashboardReleased => 'Fonds versés';

  @override
  String get adminDashboardRevenue => 'Revenus de la plateforme';

  @override
  String get adminDashboardRefunded => 'Montants remboursés';

  @override
  String get adminDashboardBookings => 'Réservations par statut';

  @override
  String get adminDashboardPayments => 'Paiements par statut';

  @override
  String adminCount(String label, int count) {
    return '$label : $count';
  }

  @override
  String get adminCreatorsEmpty => 'Aucun créateur dans cet état.';

  @override
  String get adminCreatorApprove => 'Valider';

  @override
  String get adminCreatorReject => 'Refuser';

  @override
  String get adminCreatorApproveTitle => 'Valider ce créateur ?';

  @override
  String get adminCreatorApproveBody =>
      'Il pourra recevoir des invitations et des offres.';

  @override
  String get adminCreatorRejectTitle => 'Refuser ce créateur ?';

  @override
  String get adminCreatorRejectReason => 'Motif du refus';

  @override
  String adminCreatorSubtitle(String username, String role) {
    return '@$username · $role';
  }

  @override
  String get adminPaymentsEmpty => 'Aucun paiement.';

  @override
  String adminPaymentBooking(String id) {
    return 'Réservation $id';
  }

  @override
  String get adminPaymentAmount => 'Montant';

  @override
  String get adminPaymentFee => 'Frais de plateforme';

  @override
  String get adminPaymentBalance => 'Reste en séquestre';

  @override
  String adminPaymentPaidOn(String date) {
    return 'Payé le $date';
  }

  @override
  String get adminRefundAction => 'Rembourser';

  @override
  String get adminRefundTitle => 'Rembourser la marque';

  @override
  String get adminRefundBody =>
      'Sans montant, tout ce qui reste en séquestre est remboursé. Le serveur vérifie le solde.';

  @override
  String get adminRefundAmount => 'Montant (facultatif)';

  @override
  String get adminRefundAmountInvalid => 'Montant invalide.';

  @override
  String get adminRefundReason => 'Motif (facultatif)';

  @override
  String get adminRefundConfirm => 'Confirmer le remboursement';

  @override
  String adminRefundResult(String status, String amount) {
    return 'Remboursement $status : $amount';
  }

  @override
  String get adminDisputesEmpty => 'Aucun litige.';

  @override
  String get adminDisputeFilterOpen => 'En cours';

  @override
  String get adminDisputeFilterResolved => 'Tranchés';

  @override
  String get adminDisputeStatusOpen => 'Ouvert';

  @override
  String get adminDisputeStatusReview => 'En examen';

  @override
  String get adminDisputeStatusBrand => 'Tranché : marque';

  @override
  String get adminDisputeStatusCreator => 'Tranché : créateur';

  @override
  String get adminDisputeStatusSplit => 'Partagé';

  @override
  String get adminDisputeTake => 'Prendre en charge';

  @override
  String get adminDisputeResolve => 'Trancher';

  @override
  String get adminDisputeResolveTitle => 'Trancher le litige';

  @override
  String get adminDisputeDecisionBrand => 'Rembourser la marque';

  @override
  String get adminDisputeDecisionCreator => 'Libérer au créateur';

  @override
  String get adminDisputeDecisionSplit => 'Partager entre les deux';

  @override
  String get adminDisputeShare => 'Part de la marque (%)';

  @override
  String get adminDisputeShareHint =>
      'Entre 0,01 et 99,99 ; le reste va au créateur.';

  @override
  String get adminDisputeShareInvalid => 'Part invalide (de 0,01 à 99,99).';

  @override
  String get adminDisputeResolution => 'Décision motivée';

  @override
  String get adminDisputeWarning =>
      'Décision définitive : le serveur rembourse ou libère les fonds.';

  @override
  String get adminDisputeConfirm => 'Confirmer la décision';

  @override
  String adminDisputeReasonLine(String reason) {
    return 'Motif : $reason';
  }

  @override
  String adminDisputeResolutionLine(String text) {
    return 'Décision : $text';
  }

  @override
  String get adminDisputeTargetCampaign => 'Campagne UGC';

  @override
  String get adminRemoveCreator => 'Retirer le créateur et rembourser';

  @override
  String get adminRemoveTitle => 'Retirer ce créateur de la campagne ?';

  @override
  String get adminRemoveBody =>
      'Sa part est remboursée en totalité à la marque, sans frais. Action définitive.';

  @override
  String get adminRemoveReason => 'Motif du retrait';

  @override
  String get adminRemoveConfirm => 'Retirer et rembourser';

  @override
  String adminRemoveResult(String status, String amount) {
    return 'Créateur retiré. Remboursement $status : $amount';
  }

  @override
  String get adminMoreTitle => 'Plus';

  @override
  String get adminMoreCurated => 'Briefs sur mesure';

  @override
  String get adminMoreCuratedHint =>
      'Composer une équipe pour un brief en mode sur mesure.';

  @override
  String get adminMoreCatalog => 'Fourchettes de tarifs';

  @override
  String get adminMoreCatalogHint => 'Tarifs par rôle et par palier de budget.';

  @override
  String get adminMoreSettings => 'Paramètres métier';

  @override
  String get adminMoreSettingsHint => 'Commission, délais, plafonds…';

  @override
  String get adminMoreReports => 'Signalements';

  @override
  String get adminMoreReportsHint => 'Messages et portfolios signalés.';

  @override
  String get adminMoreFiles => 'Fichiers';

  @override
  String get adminMoreFilesHint => 'Statut de l\'analyse antivirus.';

  @override
  String get adminMoreAudit => 'Journal d\'audit';

  @override
  String get adminMoreAuditHint => 'Actions sensibles, en lecture seule.';

  @override
  String get adminCuratedTitle => 'Briefs sur mesure';

  @override
  String get adminCuratedEmpty => 'Aucun brief à traiter.';

  @override
  String get adminCuratedCreate => 'Créer une équipe';

  @override
  String get adminTeamTitle => 'Équipe sur mesure';

  @override
  String get adminTeamName => 'Nom de l\'équipe';

  @override
  String get adminTeamNameRequired => 'Donnez un nom à l\'équipe.';

  @override
  String get adminTeamDescription => 'Description';

  @override
  String get adminTeamMoodboard => 'Lien du moodboard';

  @override
  String get adminTeamMembers => 'Membres';

  @override
  String get adminTeamNoMembers => 'Aucun membre pour le moment.';

  @override
  String get adminTeamNeedMembers => 'Ajoutez au moins un créateur.';

  @override
  String get adminTeamAddMember => 'Ajouter un créateur';

  @override
  String get adminTeamPickTitle => 'Choisir un créateur';

  @override
  String get adminTeamPickEmpty => 'Aucun créateur validé.';

  @override
  String get adminTeamRemoveMember => 'Retirer ce membre';

  @override
  String get adminTeamSave => 'Créer l\'équipe';

  @override
  String get adminTeamCreated => 'Équipe créée.';

  @override
  String get adminCatalogTitle => 'Fourchettes de tarifs';

  @override
  String get adminCatalogHint =>
      'Une fourchette par rôle et par palier de budget.';

  @override
  String get adminCatalogMin => 'Minimum';

  @override
  String get adminCatalogMax => 'Maximum';

  @override
  String get adminCatalogSave => 'Enregistrer ce rôle';

  @override
  String get adminCatalogSaved => 'Fourchettes enregistrées.';

  @override
  String get adminCatalogInvalid =>
      'Vérifiez les montants : le minimum ne dépasse pas le maximum.';

  @override
  String get adminSettingsTitle => 'Paramètres métier';

  @override
  String get adminSettingsHint =>
      'Le serveur n\'expose pas les valeurs actuelles : saisissez la nouvelle valeur. Chaque modification est auditée.';

  @override
  String get adminSettingKey => 'Paramètre';

  @override
  String get adminSettingOther => 'Autre paramètre (clé exacte)';

  @override
  String get adminSettingOtherKey => 'Clé du paramètre';

  @override
  String get adminSettingValue => 'Nouvelle valeur';

  @override
  String get adminSettingValueRequired => 'Saisissez une valeur.';

  @override
  String get adminSettingKeyRequired => 'Saisissez la clé du paramètre.';

  @override
  String get adminSettingSave => 'Enregistrer le paramètre';

  @override
  String adminSettingSaved(String key, String value) {
    return 'Paramètre « $key » enregistré : $value.';
  }

  @override
  String get adminSettingInviteExpiry => 'Validité d\'une invitation (heures)';

  @override
  String get adminSettingMaxRevisions => 'Révisions maximum par livrable';

  @override
  String get adminSettingAutoApprove => 'Approbation automatique (jours)';

  @override
  String get adminSettingPlatformFee => 'Commission de la plateforme (%)';

  @override
  String get adminSettingCancellationFee =>
      'Frais de traitement d\'une annulation (%)';

  @override
  String get adminSettingDeadlineReminder => 'Rappel avant échéance (heures)';

  @override
  String get adminSettingLoginAttempts =>
      'Tentatives de connexion avant blocage';

  @override
  String get adminSettingLoginLock => 'Durée du blocage (minutes)';

  @override
  String get adminSettingBulkOffers => 'Offres envoyées par minute';

  @override
  String get adminSettingAiEnabled => 'Assistant IA activé (true ou false)';

  @override
  String get adminReportsTitle => 'Signalements';

  @override
  String get adminReportsEmpty => 'Aucun signalement.';

  @override
  String get adminReportStatusOpen => 'Ouvert';

  @override
  String get adminReportStatusActioned => 'Traité';

  @override
  String get adminReportStatusDismissed => 'Rejeté';

  @override
  String get adminReportTargetMessage => 'Message';

  @override
  String get adminReportTargetPortfolio => 'Élément de portfolio';

  @override
  String get adminReportDismiss => 'Rejeter';

  @override
  String get adminReportRemove => 'Retirer le contenu';

  @override
  String get adminReportDismissTitle => 'Rejeter ce signalement ?';

  @override
  String get adminReportRemoveTitle => 'Retirer le contenu signalé ?';

  @override
  String get adminReportNote => 'Note';

  @override
  String get adminReportNoteRequired =>
      'Un motif est obligatoire pour retirer un contenu.';

  @override
  String adminReportNoteLine(String note) {
    return 'Note : $note';
  }

  @override
  String get adminFilesTitle => 'Fichiers';

  @override
  String get adminFilesEmpty => 'Aucun fichier.';

  @override
  String get adminFileScanPending => 'En attente';

  @override
  String get adminFileScanClean => 'Sain';

  @override
  String get adminFileScanInfected => 'Infecté';

  @override
  String get adminFileScanError => 'Erreur d\'analyse';

  @override
  String get adminFileRescan => 'Relancer l\'analyse';

  @override
  String get adminFilePurposePortfolio => 'Portfolio';

  @override
  String get adminFilePurposeDelivery => 'Livraison';

  @override
  String get adminFilePurposeUgc => 'Contenu UGC';

  @override
  String get adminFilePurposeChat => 'Messagerie';

  @override
  String get adminFilePurposeProject => 'Projet';

  @override
  String adminFileSizeKb(String value) {
    return '$value Ko';
  }

  @override
  String adminFileSizeMb(String value) {
    return '$value Mo';
  }

  @override
  String adminFileAttempts(int count) {
    return 'Analyses tentées : $count';
  }

  @override
  String get adminAuditTitle => 'Journal d\'audit';

  @override
  String get adminAuditEmpty => 'Aucune entrée.';

  @override
  String get adminAuditEntityType => 'Type d\'entité';

  @override
  String get adminAuditEntityId => 'Identifiant de l\'entité';

  @override
  String get adminAuditFilter => 'Filtrer';

  @override
  String get adminAuditClear => 'Effacer le filtre';

  @override
  String get adminAuditBefore => 'Avant';

  @override
  String get adminAuditAfter => 'Après';

  @override
  String adminAuditActor(String id) {
    return 'Acteur $id';
  }

  @override
  String get errorNothingInEscrow =>
      'Il ne reste rien en séquestre à rembourser.';

  @override
  String get errorRefundExceedsBalance =>
      'Le montant dépasse ce qui reste en séquestre.';

  @override
  String get errorRefundFailed =>
      'Le remboursement a échoué auprès du prestataire de paiement.';

  @override
  String get errorPaymentNotRefundable =>
      'Ce paiement ne peut pas être remboursé.';

  @override
  String get errorPaymentRefunded => 'Ce paiement est déjà remboursé.';

  @override
  String get errorDisputeResolved => 'Ce litige est déjà tranché.';

  @override
  String get errorDisputeUnderReview => 'Ce litige est déjà pris en charge.';

  @override
  String get errorReportAlreadyResolved => 'Ce signalement est déjà traité.';

  @override
  String get errorContentRemoved => 'Ce contenu a déjà été retiré.';

  @override
  String get errorUgcCreatorRefunded => 'Ce créateur a déjà été remboursé.';

  @override
  String get errorAlreadyRemoved =>
      'Ce créateur est déjà retiré de la campagne.';

  @override
  String get errorInvalidArgument => 'La demande est invalide.';

  @override
  String get settingsPreferences => 'Affichage';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Langue du système';

  @override
  String get settingsLanguageFr => 'Français';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsMyAccount => 'Mes informations';

  @override
  String get settingsMyAccountHint => 'Prénom, nom et téléphone.';

  @override
  String get settingsData => 'Mes données';

  @override
  String get settingsExport => 'Télécharger mes données';

  @override
  String get settingsExportHint =>
      'Un fichier JSON avec toutes vos données personnelles.';

  @override
  String get settingsExportDone => 'Fichier enregistré.';

  @override
  String get settingsDanger => 'Zone sensible';

  @override
  String get settingsDelete => 'Supprimer mon compte';

  @override
  String get settingsDeleteTitle => 'Supprimer votre compte ?';

  @override
  String get settingsDeleteBody =>
      'Votre compte sera anonymisé : action définitive. Elle est refusée tant que des réservations, des campagnes ou des fonds sont en cours.';

  @override
  String get settingsDeletePassword => 'Mot de passe pour confirmer';

  @override
  String get settingsDeleteConfirm => 'Supprimer définitivement';

  @override
  String get settingsDeleteBlocked => 'Suppression impossible pour le moment :';

  @override
  String get accountObligationBookings => 'Des réservations sont en cours.';

  @override
  String get accountObligationCampaigns => 'Des campagnes sont en cours.';

  @override
  String get accountObligationFunds => 'Des fonds sont encore en séquestre.';

  @override
  String get accountObligationUnknown => 'Un engagement est en cours.';

  @override
  String get accountTitle => 'Mes informations';

  @override
  String get accountFirstName => 'Prénom';

  @override
  String get accountLastName => 'Nom';

  @override
  String get accountPhone => 'Téléphone';

  @override
  String get accountSaved => 'Informations enregistrées.';

  @override
  String get errorInvalidPassword => 'Mot de passe incorrect.';

  @override
  String get notifPrefsTitle => 'Notifications';

  @override
  String get notifPrefsIntro =>
      'Choisissez comment être prévenu pour chaque type d’événement. Les e-mails et les notifications push arrivent même quand l’app est fermée.';

  @override
  String get notifGroupMessages => 'Messages';

  @override
  String get notifGroupMessagesHint => 'Nouveau message dans une conversation.';

  @override
  String get notifGroupBookings => 'Réservations';

  @override
  String get notifGroupBookingsHint =>
      'Invitations, réponses de l’équipe, confirmation, annulation et rappels d’échéance.';

  @override
  String get notifGroupDeliveries => 'Livraisons';

  @override
  String get notifGroupDeliveriesHint =>
      'Fichiers à relire, approuvés ou à reprendre.';

  @override
  String get notifGroupPayments => 'Paiements';

  @override
  String get notifGroupPaymentsHint => 'Fonds libérés ou remboursés.';

  @override
  String get notifGroupCampaigns => 'Campagnes UGC';

  @override
  String get notifGroupCampaignsHint =>
      'Offres, activation, envoi du produit et contenus à relire.';

  @override
  String get notifGroupDisputes => 'Litiges et avis';

  @override
  String get notifGroupDisputesHint =>
      'Ouverture et décision d’un litige, avis reçus.';

  @override
  String get notifGroupAccount => 'Compte et modération';

  @override
  String get notifGroupAccountHint =>
      'Vérification du profil, fichiers refusés, signalements traités, réseau social à reconnecter.';

  @override
  String get notifChannelInApp => 'Dans l’app';

  @override
  String get notifChannelEmail => 'Par e-mail';

  @override
  String get notifChannelPush => 'Notification push';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsHint =>
      'Choisir quoi recevoir, dans l’app, par e-mail ou en push.';

  @override
  String get disputeCampaignBody =>
      'Un litige gèle la part de ce créateur jusqu’à la décision de l’équipe YouGC. Les autres créateurs de la campagne continuent. Essayez d’abord d’en parler dans la discussion.';

  @override
  String get disputeOpened => 'Litige ouvert. L’équipe YouGC va l’examiner.';

  @override
  String get myReportsTitle => 'Mes signalements';

  @override
  String get myReportsIntro =>
      'Les contenus que vous avez signalés. L’équipe de modération les examine et décide.';

  @override
  String get myReportsEmpty => 'Vous n’avez rien signalé.';

  @override
  String myReportsSentOn(String date) {
    return 'Envoyé le $date';
  }

  @override
  String get myReportsStatusOpen => 'En cours d’examen';

  @override
  String get myReportsStatusActioned => 'Suite donnée';

  @override
  String get myReportsStatusDismissed => 'Sans suite';

  @override
  String get settingsMyReports => 'Mes signalements';

  @override
  String get settingsMyReportsHint =>
      'Voir où en sont les contenus que vous avez signalés.';

  @override
  String get earningsTitle => 'Mes gains';

  @override
  String get earningsLinkHint =>
      'Montant reçu, en séquestre et commission, mission par mission.';

  @override
  String get earningsIntro =>
      'Une part est bloquée dès que la marque a payé, puis versée quand son contenu est approuvé. Les montants viennent du serveur.';

  @override
  String get earningsEmpty =>
      'Aucun gain pour l’instant : une part apparaît dès qu’une marque a payé une mission.';

  @override
  String get earningsTotalReleased => 'Déjà reçu (net)';

  @override
  String get earningsTotalInEscrow => 'Bloqué, à venir';

  @override
  String get earningsTotalFees => 'Commission retenue';

  @override
  String get earningsTotalRefunded => 'Rendu à la marque';

  @override
  String get earningsShares => 'Mes parts';

  @override
  String get earningsMission => 'Mission';

  @override
  String earningsCampaign(String name) {
    return 'Campagne : $name';
  }

  @override
  String earningsShareAmount(String amount) {
    return 'Part : $amount';
  }

  @override
  String earningsShareFee(String amount) {
    return 'Commission : $amount';
  }

  @override
  String earningsShareNet(String amount) {
    return 'Net reçu : $amount';
  }

  @override
  String earningsReleasedOn(String date) {
    return 'Versée le $date';
  }

  @override
  String get disputeHistoryTitle => 'Litiges';

  @override
  String get disputeInProgress =>
      'Un litige est en cours : les fonds restent gelés jusqu’à la décision de l’équipe YouGC.';

  @override
  String disputeOpenedOn(String date) {
    return 'Litige ouvert le $date';
  }

  @override
  String disputeDecision(String text) {
    return 'Décision : $text';
  }

  @override
  String get reviewsGivenTitle => 'Avis que vous avez donnés';

  @override
  String get reviewsReceivedTitle => 'Avis reçus';

  @override
  String reviewsRating(int rating) {
    return '$rating/5';
  }

  @override
  String get brandHeroSubtitle =>
      'Briefs, équipes de créateurs et campagnes UGC : lancez votre prochain contenu en quelques minutes.';

  @override
  String get brandHomeUgcHint =>
      'Faites créer des contenus par 10 à 120 créateurs';

  @override
  String get brandHomeCatalogHint =>
      'Découvrez les types de production et leurs tarifs';

  @override
  String get creatorHeroSubtitle =>
      'Vos invitations, vos missions et vos gains, au même endroit.';

  @override
  String get creatorHomeEarningsHint =>
      'Suivez ce qui est payé, en attente et libéré';

  @override
  String get creatorHomeMissionsHint => 'Vos réservations en cours et passées';

  @override
  String get creatorHomeOffersHint => 'Les campagnes qui vous ont choisi';

  @override
  String get settingsLanguageAr => 'العربية';

  @override
  String get adminHeroSubtitle =>
      'Vue d’ensemble : créateurs à valider, litiges et flux d’argent de la plateforme.';

  @override
  String get marketUnknownStatus => 'Inconnu';

  @override
  String get marketFilterAll => 'Tous';

  @override
  String get marketAnyRole => 'Tous les métiers';

  @override
  String get marketSearchHint => 'Rechercher par mot-clé';

  @override
  String get marketSearchAction => 'Lancer la recherche';

  @override
  String get marketDateClear => 'Effacer la date';

  @override
  String get marketOpenBooking => 'Voir la réservation';

  @override
  String marketFromPrice(String price) {
    return 'À partir de $price';
  }

  @override
  String marketDeliveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Livraison en $days jours',
      one: 'Livraison en 1 jour',
    );
    return '$_temp0';
  }

  @override
  String marketRevisions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count révisions',
      one: '1 révision',
      zero: 'Sans révision',
    );
    return '$_temp0';
  }

  @override
  String get jobStatusOpen => 'Ouverte';

  @override
  String get jobStatusClosed => 'Fermée aux candidatures';

  @override
  String get jobStatusFilled => 'Pourvue';

  @override
  String get jobStatusCancelled => 'Annulée';

  @override
  String get brandJobsTitle => 'Mes missions';

  @override
  String get brandHomeJobsHint =>
      'Publiez une mission et choisissez parmi les candidatures.';

  @override
  String get brandJobsEmpty => 'Aucune mission publiée';

  @override
  String get brandJobsEmptyHint =>
      'Décrivez votre besoin : les créateurs vous proposent leur prix et leur délai.';

  @override
  String get jobNew => 'Publier une mission';

  @override
  String get jobFormNewTitle => 'Nouvelle mission';

  @override
  String get jobFormEditTitle => 'Modifier la mission';

  @override
  String get jobFieldTitle => 'Titre de la mission';

  @override
  String get jobFieldDescription => 'Description du besoin';

  @override
  String get jobFieldDescriptionHint =>
      'Livrables attendus, ton, références, contraintes…';

  @override
  String get jobFieldRole => 'Métier recherché';

  @override
  String get jobFieldCategory => 'Type de production';

  @override
  String get jobFieldBudgetMin => 'Budget minimum';

  @override
  String get jobFieldBudgetMax => 'Budget maximum';

  @override
  String get jobFieldLocation => 'Lieu';

  @override
  String get jobFieldRemote => 'Possible à distance';

  @override
  String get jobFieldApplyUntil => 'Candidatures jusqu\'au';

  @override
  String get jobFieldDueDate => 'Livraison souhaitée le';

  @override
  String get jobPublish => 'Publier';

  @override
  String get jobSaved => 'Mission enregistrée.';

  @override
  String get jobDetailTitle => 'Mission';

  @override
  String get jobNotFound => 'Cette mission est introuvable.';

  @override
  String get jobNotOpen => 'Cette mission n\'accepte plus de candidatures.';

  @override
  String jobBudgetLine(String range) {
    return 'Budget : $range';
  }

  @override
  String jobApplyUntilLine(String date) {
    return 'Candidatures jusqu\'au $date';
  }

  @override
  String get jobRemote => 'À distance possible';

  @override
  String jobApplicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count candidatures',
      one: '1 candidature',
      zero: 'Aucune candidature',
    );
    return '$_temp0';
  }

  @override
  String jobApplicationsTitle(int count) {
    return 'Candidatures ($count)';
  }

  @override
  String get jobApplicationsEmpty => 'Aucune candidature pour l\'instant.';

  @override
  String get jobEdit => 'Modifier';

  @override
  String get jobClose => 'Fermer aux candidatures';

  @override
  String get jobReopen => 'Rouvrir';

  @override
  String get jobCancel => 'Annuler la mission';

  @override
  String get jobCloseConfirmTitle => 'Fermer aux candidatures ?';

  @override
  String get jobCloseConfirmBody =>
      'Plus aucun créateur ne pourra postuler. Vous pourrez la rouvrir.';

  @override
  String get jobCancelConfirmTitle => 'Annuler la mission ?';

  @override
  String get jobCancelConfirmBody =>
      'La mission disparaît des recherches et les candidats en sont informés. Cette action est définitive.';

  @override
  String get jobBoardTitle => 'Missions à pourvoir';

  @override
  String get creatorHomeJobsHint =>
      'Postulez aux missions publiées par les marques.';

  @override
  String get jobBoardEmpty => 'Aucune mission ne correspond';

  @override
  String get jobBoardEmptyHint =>
      'Changez de métier ou de mot-clé, ou revenez plus tard.';

  @override
  String get applicationStatusSubmitted => 'Envoyée';

  @override
  String get applicationStatusShortlisted => 'Présélectionnée';

  @override
  String get applicationStatusAccepted => 'Retenue';

  @override
  String get applicationStatusRejected => 'Non retenue';

  @override
  String get applicationStatusWithdrawn => 'Retirée';

  @override
  String get applicationSortReceived => 'Plus récentes';

  @override
  String get applicationSortPrice => 'Prix croissant';

  @override
  String get applicationSortDelay => 'Délai le plus court';

  @override
  String get applicationShortlist => 'Présélectionner';

  @override
  String get applicationReject => 'Refuser';

  @override
  String get applicationHire => 'Retenir';

  @override
  String get applicationHireConfirmTitle => 'Retenir ce créateur ?';

  @override
  String get applicationHireConfirmBody =>
      'Une réservation est créée au prix proposé, que vous réglez ensuite en séquestre. La mission est fermée et les autres candidats sont refusés.';

  @override
  String get applicationRejectConfirmTitle => 'Refuser cette candidature ?';

  @override
  String get applicationRejectConfirmBody =>
      'Le créateur en est informé. Cette action est définitive.';

  @override
  String get applicationMine => 'Ma candidature';

  @override
  String get applicationWithdraw => 'Retirer ma candidature';

  @override
  String get applicationWithdrawConfirmTitle => 'Retirer votre candidature ?';

  @override
  String get applicationWithdrawConfirmBody =>
      'La marque ne la verra plus. Vous ne pourrez pas postuler de nouveau à cette mission.';

  @override
  String get applyTitle => 'Postuler';

  @override
  String get applyHint =>
      'Proposez votre prix, votre délai et dites pourquoi vous êtes la bonne personne.';

  @override
  String get applyFieldPrice => 'Votre prix';

  @override
  String get applyFieldDays => 'Délai (jours)';

  @override
  String get applyFieldMessage => 'Message à la marque';

  @override
  String get applySubmit => 'Envoyer ma candidature';

  @override
  String get applySent => 'Candidature envoyée.';

  @override
  String get myApplicationsTitle => 'Mes candidatures';

  @override
  String get myApplicationsEmpty => 'Aucune candidature';

  @override
  String get myApplicationsEmptyHint =>
      'Les missions auxquelles vous postulez apparaissent ici.';

  @override
  String get gigStatusDraft => 'Brouillon';

  @override
  String get gigStatusActive => 'En ligne';

  @override
  String get gigStatusPaused => 'En pause';

  @override
  String get gigStatusArchived => 'Archivé';

  @override
  String get gigTierBasic => 'Basique';

  @override
  String get gigTierStandard => 'Standard';

  @override
  String get gigTierPremium => 'Premium';

  @override
  String get gigsBrowseTitle => 'Services au forfait';

  @override
  String get brandHomeGigsHint =>
      'Commandez en un clic une prestation à prix fixe.';

  @override
  String get gigsBrowseEmpty => 'Aucun service pour l\'instant';

  @override
  String get gigsBrowseEmptyHint =>
      'Changez de métier ou de mot-clé, ou revenez plus tard.';

  @override
  String get gigsMineTitle => 'Mes services';

  @override
  String get creatorHomeGigsHint =>
      'Proposez des prestations à prix fixe, avec leurs formules.';

  @override
  String get gigsMineEmpty => 'Aucun service';

  @override
  String get gigsMineEmptyHint =>
      'Créez un service : les marques le commandent sans négocier.';

  @override
  String get gigNew => 'Nouveau service';

  @override
  String get gigDetailTitle => 'Service';

  @override
  String get gigNotFound => 'Ce service est introuvable.';

  @override
  String gigOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commandes',
      one: '1 commande',
    );
    return '$_temp0';
  }

  @override
  String get gigFormNewTitle => 'Nouveau service';

  @override
  String get gigFormEditTitle => 'Modifier le service';

  @override
  String get gigFieldTitle => 'Titre du service';

  @override
  String get gigFieldDescription => 'Description';

  @override
  String get gigFieldDescriptionHint =>
      'Ce que vous livrez, votre méthode, ce qui est inclus.';

  @override
  String get gigFieldRole => 'Métier';

  @override
  String get gigFieldCategory => 'Type de production';

  @override
  String get gigPackagesTitle => 'Formules';

  @override
  String get gigPackagesHint =>
      'Proposez de une à trois formules. Chacune a son prix, son délai et son nombre de révisions.';

  @override
  String get gigPackagesRequired => 'Activez au moins une formule.';

  @override
  String get gigPackageName => 'Nom de la formule';

  @override
  String get gigPackageDescription => 'Ce qui est inclus';

  @override
  String get gigPackagePrice => 'Prix';

  @override
  String get gigPackageDays => 'Délai (jours)';

  @override
  String get gigPackageRevisions => 'Révisions';

  @override
  String get gigSaved => 'Service enregistré.';

  @override
  String get gigEdit => 'Modifier';

  @override
  String get gigPublish => 'Publier';

  @override
  String get gigPause => 'Mettre en pause';

  @override
  String get gigArchive => 'Archiver';

  @override
  String get gigArchiveConfirmTitle => 'Archiver ce service ?';

  @override
  String get gigArchiveConfirmBody =>
      'Il n\'est plus proposé et ne peut plus être modifié. Les commandes en cours ne changent pas.';

  @override
  String get gigNotOrderable =>
      'Ce service n\'est pas disponible à la commande.';

  @override
  String get gigChoosePackage => 'Choisissez une formule pour commander.';

  @override
  String get gigOrder => 'Commander';

  @override
  String get gigOrderRequirements => 'Vos consignes';

  @override
  String get gigOrderRequirementsHint =>
      'Produit, ton, références, délais particuliers…';

  @override
  String get gigOrderConfirmTitle => 'Commander cette formule ?';

  @override
  String gigOrderConfirmBody(String name, String price) {
    return 'La formule « $name » est commandée pour $price. Une réservation est créée : vous la réglez ensuite en séquestre.';
  }

  @override
  String get creatorPublicGigs => 'Services au forfait';

  @override
  String get quoteStatusRequested => 'Demandé';

  @override
  String get quoteStatusOffered => 'Offre reçue';

  @override
  String get quoteStatusAccepted => 'Accepté';

  @override
  String get quoteStatusDeclined => 'Refusé';

  @override
  String get quoteStatusWithdrawn => 'Retiré';

  @override
  String get quoteStatusExpired => 'Offre expirée';

  @override
  String get quotesTitle => 'Devis';

  @override
  String get brandHomeQuotesHint =>
      'Demandez une offre sur mesure à un créateur et négociez dans le chat.';

  @override
  String get creatorHomeQuotesHint =>
      'Répondez aux demandes de devis des marques.';

  @override
  String get quotesEmpty => 'Aucun devis';

  @override
  String get quotesEmptyHintBrand =>
      'Ouvrez le profil d\'un créateur et demandez-lui un devis.';

  @override
  String get quotesEmptyHintCreator =>
      'Les demandes de devis des marques apparaissent ici.';

  @override
  String quoteValidUntil(String date) {
    return 'Offre valable jusqu\'au $date';
  }

  @override
  String get quoteDetailTitle => 'Devis';

  @override
  String get quoteNotFound => 'Ce devis est introuvable.';

  @override
  String get quoteRequestAction => 'Demander un devis';

  @override
  String get quoteRequestTitle => 'Demande de devis';

  @override
  String quoteRequestFor(String name) {
    return 'Demande de devis à $name';
  }

  @override
  String get quoteRequestHint =>
      'Décrivez votre besoin. Le créateur répond par une offre ; vous pouvez en discuter dans le chat.';

  @override
  String get quoteFieldTitle => 'Objet';

  @override
  String get quoteFieldDescription => 'Votre besoin';

  @override
  String get quoteFieldBudget => 'Budget indicatif';

  @override
  String get quoteFieldBudgetHint => 'Aide le créateur à calibrer son offre.';

  @override
  String get quoteRequestSend => 'Envoyer la demande';

  @override
  String get quoteRequestSent => 'Demande envoyée.';

  @override
  String quoteBudgetHintLine(String budget) {
    return 'Budget indicatif : $budget';
  }

  @override
  String get quoteOfferTitle => 'Offre du créateur';

  @override
  String get quoteExpiredNote =>
      'Cette offre a expiré : demandez une nouvelle offre.';

  @override
  String get quoteWaitingForOffer =>
      'En attente de l\'offre du créateur. Vous serez prévenu dès qu\'elle arrive.';

  @override
  String get quoteOpenChat => 'Discuter';

  @override
  String get quoteAccept => 'Accepter l\'offre';

  @override
  String get quoteAcceptConfirmTitle => 'Accepter cette offre ?';

  @override
  String quoteAcceptConfirmBody(String price) {
    return 'Une réservation est créée au prix de $price. Vous la réglez ensuite en séquestre.';
  }

  @override
  String get quoteDecline => 'Refuser';

  @override
  String get quoteDeclineConfirmTitle => 'Refuser ce devis ?';

  @override
  String get quoteDeclineConfirmBody =>
      'L\'autre partie en est informée. Cette action est définitive.';

  @override
  String get quoteDeclineCreatorConfirmBody =>
      'La marque en est informée. Cette action est définitive.';

  @override
  String get quoteWithdraw => 'Retirer la demande';

  @override
  String get quoteWithdrawConfirmTitle => 'Retirer cette demande ?';

  @override
  String get quoteWithdrawConfirmBody =>
      'Le créateur en est informé. Cette action est définitive.';

  @override
  String get quoteOfferFormTitle => 'Votre offre';

  @override
  String get quoteOfferEditTitle => 'Modifier votre offre';

  @override
  String get quoteOfferMessage => 'Message';

  @override
  String get quoteOfferValidDays => 'Validité de l\'offre (jours)';

  @override
  String get quoteOfferValidDaysHint => 'De 1 à 30 jours.';

  @override
  String get quoteOfferSend => 'Envoyer l\'offre';

  @override
  String get quoteOfferResend => 'Envoyer la nouvelle offre';

  @override
  String get quoteOfferSent => 'Offre envoyée.';

  @override
  String get chatTitleQuote => 'Devis';

  @override
  String get notifGroupMarketplace => 'Missions, services et devis';

  @override
  String get notifGroupMarketplaceHint =>
      'Candidatures, commandes de services et échanges de devis.';

  @override
  String get errorJobNotOpen =>
      'Cette mission n\'accepte plus de candidatures.';

  @override
  String get errorJobNotEditable => 'Cette mission ne peut plus être modifiée.';

  @override
  String get errorJobNotHiring => 'Cette mission est déjà pourvue ou annulée.';

  @override
  String get errorAlreadyApplied => 'Vous avez déjà postulé à cette mission.';

  @override
  String get errorApplicationNotOpen =>
      'Cette candidature n\'est plus en cours.';

  @override
  String get errorRoleMismatch =>
      'Votre profil ne comprend pas le métier demandé par cette mission.';

  @override
  String get errorGigNotAvailable =>
      'Ce service n\'est plus disponible à la commande.';

  @override
  String get errorGigArchived =>
      'Un service archivé ne peut plus être modifié.';

  @override
  String get errorQuoteExpired =>
      'Cette offre a expiré : demandez-en une nouvelle au créateur.';

  @override
  String get errorQuoteNotOffered =>
      'Il n\'y a pas d\'offre à accepter pour ce devis.';

  @override
  String get agencyTitle => 'Mon agence';

  @override
  String get creatorHomeAgencyHint => 'Équipe, parts de revenus, invitations';

  @override
  String get agencyNoneTitle => 'Vous n\'avez pas d\'agence';

  @override
  String get agencyNoneBody =>
      'Créez une agence pour réunir d\'autres créateurs. Vous restez réservé sous votre nom ; chaque membre est payé séparément, selon la part que vous fixez.';

  @override
  String get agencyFieldName => 'Nom de l\'agence';

  @override
  String get agencyFieldDescription => 'Présentation';

  @override
  String get agencyCreate => 'Créer mon agence';

  @override
  String get agencyCreated => 'Agence créée';

  @override
  String get agencyInvitationsTitle => 'Invitations reçues';

  @override
  String agencyInvitationBy(String name) {
    return 'Agence de $name';
  }

  @override
  String get agencyAccept => 'Rejoindre';

  @override
  String get agencyDecline => 'Refuser';

  @override
  String get agencyJoined => 'Vous avez rejoint l\'agence';

  @override
  String agencyYourShare(String share) {
    return 'Votre part des revenus : $share';
  }

  @override
  String get agencyOwnerBadge => 'Propriétaire';

  @override
  String get agencyManagerBadge => 'Responsable de compte';

  @override
  String get agencyInvitedBadge => 'Invité';

  @override
  String get agencyMembersTitle => 'Membres';

  @override
  String agencyMemberShare(String share) {
    return '$share des revenus';
  }

  @override
  String get agencyInviteMember => 'Inviter un créateur';

  @override
  String get agencyInviteTitle => 'Inviter dans l\'agence';

  @override
  String get agencyInviteAction => 'Inviter';

  @override
  String get agencyInviteSent => 'Invitation envoyée';

  @override
  String get agencyEditProfile => 'Modifier le profil';

  @override
  String get agencyEditTitle => 'Profil de l\'agence';

  @override
  String get agencyFieldManager => 'Responsable de compte';

  @override
  String get agencyNoManager => 'Aucun';

  @override
  String get agencySaved => 'Agence enregistrée';

  @override
  String get agencySharesTitle => 'Répartition des revenus';

  @override
  String get agencySharesEdit => 'Modifier la répartition';

  @override
  String get agencySharesHint =>
      'Chaque membre est payé séparément sur son compte de paiement, avec la commission calculée sur sa propre part. Un changement ne concerne que les réservations futures : celles déjà faites gardent leurs pourcentages.';

  @override
  String agencyShareField(String name) {
    return 'Part de $name (%)';
  }

  @override
  String agencySharesTotal(String total) {
    return 'Total : $total';
  }

  @override
  String get agencySharesNeedFull => 'Le total doit faire exactement 100 %.';

  @override
  String get agencySharesInvalid =>
      'Saisissez un pourcentage valide (deux décimales au plus).';

  @override
  String get agencySharesSaved => 'Répartition enregistrée';

  @override
  String get agencyRemoveMember => 'Retirer';

  @override
  String get agencyRemoveConfirmTitle => 'Retirer ce membre ?';

  @override
  String get agencyRemoveConfirmBody =>
      'Sa part revient au propriétaire. Les réservations déjà faites gardent ses pourcentages.';

  @override
  String get agencyCancelInvite => 'Annuler l\'invitation';

  @override
  String get agencyLeave => 'Quitter l\'agence';

  @override
  String get agencyLeaveConfirmTitle => 'Quitter l\'agence ?';

  @override
  String get agencyLeaveConfirmBody =>
      'Votre part revient au propriétaire. Les réservations déjà faites vous paieront quand même votre part d\'origine.';

  @override
  String get agencyLeft => 'Vous avez quitté l\'agence';

  @override
  String get agencyPayoutsTitle => 'Versements d\'agence';

  @override
  String get agencyPayoutsLink => 'Voir mes versements d\'agence';

  @override
  String get agencyPayoutsEmpty => 'Aucun versement pour l\'instant';

  @override
  String get agencyPayoutsEmptyHint =>
      'Vous verrez ici ce que vous recevez quand une réservation de l\'agence est libérée.';

  @override
  String agencyPayoutNet(String amount) {
    return 'Reçu : $amount';
  }

  @override
  String agencyPayoutGross(String amount) {
    return 'Part brute : $amount';
  }

  @override
  String agencyPayoutFee(String amount) {
    return 'Commission : $amount';
  }

  @override
  String get agencyPublicTitle => 'Agence';

  @override
  String agencyManagerLabel(String name) {
    return 'Responsable de compte : $name';
  }

  @override
  String get agencyOwnerOnlyHint => 'Seul le propriétaire modifie l\'agence.';

  @override
  String get errorAlreadyInAgency =>
      'Ce créateur appartient déjà à une agence (ou vous en avez déjà une).';

  @override
  String get errorAlreadyInvited => 'Ce créateur est déjà invité.';

  @override
  String get errorAgencySharesInvalid =>
      'La répartition doit couvrir tous les membres actifs et faire 100 %.';

  @override
  String get errorAgencyMemberNotPayable =>
      'Un membre qui a une part n\'a pas terminé son compte de paiement.';

  @override
  String get errorAgencyOwnerCannotLeave =>
      'Le propriétaire ne peut pas quitter l\'agence.';

  @override
  String get errorCurrencyNotSupported =>
      'Cette devise n\'est pas prise en charge (dinar tunisien ou euro).';

  @override
  String get errorAmountPrecisionInvalid =>
      'Ce montant a trop de décimales pour sa devise (3 pour le dinar, 2 pour l\'euro).';

  @override
  String get errorAccountManagerNotMember =>
      'Le responsable de compte doit être un membre actif de l\'agence.';

  @override
  String get agencyInvitationsEmpty => 'Aucune invitation pour l\'instant';

  @override
  String get reviewsTitle => 'Avis';

  @override
  String get reviewsEmpty => 'Aucun avis pour l\'instant';

  @override
  String get reviewsLoadMore => 'Voir plus d\'avis';

  @override
  String get reviewsLoadMoreFailed =>
      'Impossible de charger la suite des avis.';

  @override
  String reviewStarsLabel(int rating) {
    return '$rating étoiles sur 5';
  }

  @override
  String get reviewReplyHeading => 'Réponse';

  @override
  String get reviewReplyAction => 'Répondre';

  @override
  String get reviewReplyTitle => 'Répondre à cet avis';

  @override
  String get reviewReplyBody =>
      'Votre réponse sera publique et ne pourra plus être modifiée.';

  @override
  String get reviewReplyLabel => 'Votre réponse';

  @override
  String get reviewReplySend => 'Publier la réponse';

  @override
  String get reviewReplyRequired => 'Écrivez votre réponse.';

  @override
  String get reviewReplied => 'Réponse publiée.';

  @override
  String get errorReviewAlreadyReplied => 'Vous avez déjà répondu à cet avis.';

  @override
  String get badgeVerified => 'Vérifié';

  @override
  String get badgeTopCreator => 'Top créateur';

  @override
  String get badgeFastResponder => 'Répond vite';

  @override
  String get badgeReliable => 'Fiable';

  @override
  String get badgeVerifiedHint => 'Identité et profil vérifiés par l\'équipe.';

  @override
  String get badgeTopCreatorHint =>
      'Très bien noté, avec plusieurs missions terminées.';

  @override
  String get badgeFastResponderHint =>
      'Répond aux invitations en moins d\'un jour en moyenne.';

  @override
  String get badgeReliableHint =>
      'Presque toutes ses missions se terminent sans litige.';

  @override
  String get enrichSkills => 'Compétences';

  @override
  String get enrichLanguages => 'Langues parlées';

  @override
  String get enrichSectors => 'Secteurs d\'expérience';

  @override
  String get enrichIntroVideo => 'Voir la vidéo de présentation';

  @override
  String enrichTurnaround(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return 'Délai habituel : $_temp0';
  }

  @override
  String get enrichReliability => 'Fiabilité';

  @override
  String get enrichReliabilityNone => 'Pas encore d\'historique de missions.';

  @override
  String enrichSuccessRate(int percent) {
    return 'Taux de réussite : $percent %';
  }

  @override
  String enrichResponseTime(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '1 heure',
      zero: 'moins d\'une heure',
    );
    return 'Temps de réponse moyen : $_temp0';
  }

  @override
  String enrichCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missions terminées',
      one: '1 mission terminée',
    );
    return '$_temp0';
  }

  @override
  String get enrichCertifications => 'Certifications';

  @override
  String get enrichCaseStudies => 'Études de cas';

  @override
  String enrichClient(String name) {
    return 'Client : $name';
  }

  @override
  String get enrichChallenge => 'Contexte';

  @override
  String get enrichSolution => 'Démarche';

  @override
  String get enrichResult => 'Résultat';

  @override
  String get enrichCaseLink => 'Voir le projet';

  @override
  String get enrichLink => 'Compétences et références';

  @override
  String get enrichLinkHint =>
      'Compétences, langues, certifications, études de cas';

  @override
  String get enrichEditTitle => 'Compétences et références';

  @override
  String get enrichBasicsTitle => 'Présentation';

  @override
  String get enrichSkillsField => 'Compétences';

  @override
  String get enrichSkillsHelp => 'Séparées par des virgules (20 au plus)';

  @override
  String get enrichLanguagesField => 'Langues parlées';

  @override
  String get enrichSectorsField => 'Secteurs (8 au plus)';

  @override
  String get enrichVideoField => 'Vidéo de présentation (lien)';

  @override
  String get enrichTurnaroundField => 'Délai habituel (jours)';

  @override
  String get enrichCertAdd => 'Ajouter une certification';

  @override
  String get enrichCertName => 'Nom de la certification';

  @override
  String get enrichCertIssuer => 'Organisme';

  @override
  String get enrichCertYear => 'Année';

  @override
  String get enrichCertUrl => 'Lien de la certification';

  @override
  String get enrichCertsEmpty => 'Aucune certification pour le moment.';

  @override
  String get enrichCaseAdd => 'Ajouter une étude de cas';

  @override
  String get enrichCaseEdit => 'Modifier l\'étude de cas';

  @override
  String get enrichCaseTitleField => 'Titre';

  @override
  String get enrichCaseClientField => 'Client';

  @override
  String get enrichCaseChallengeField => 'Contexte et enjeu';

  @override
  String get enrichCaseSolutionField => 'Ce que vous avez fait';

  @override
  String get enrichCaseResultField => 'Résultat obtenu';

  @override
  String get enrichCaseLinkField => 'Lien vers le projet';

  @override
  String get enrichCasesEmpty => 'Aucune étude de cas pour le moment.';

  @override
  String get enrichDeleteTitle => 'Retirer cet élément ?';

  @override
  String get enrichDeleteBody => 'Il disparaîtra de votre profil public.';

  @override
  String get errorCertificationLimitReached =>
      'Vous avez atteint le maximum de 10 certifications.';

  @override
  String get errorCaseStudyLimitReached =>
      'Vous avez atteint le maximum de 10 études de cas.';

  @override
  String get sectorFashion => 'Mode';

  @override
  String get sectorBeauty => 'Beauté';

  @override
  String get sectorFood => 'Alimentation';

  @override
  String get sectorTech => 'Technologie';

  @override
  String get sectorTravel => 'Voyage et tourisme';

  @override
  String get sectorSport => 'Sport';

  @override
  String get sectorHealth => 'Santé et bien-être';

  @override
  String get sectorHome => 'Maison et déco';

  @override
  String get sectorAutomotive => 'Automobile';

  @override
  String get sectorFinance => 'Finance';

  @override
  String get sectorEducation => 'Éducation';

  @override
  String get sectorEntertainment => 'Divertissement';

  @override
  String get sectorRealEstate => 'Immobilier';

  @override
  String get sectorNonprofit => 'Associations';

  @override
  String get sectorOther => 'Autre';

  @override
  String get spokenLanguageFr => 'Français';

  @override
  String get spokenLanguageAr => 'Arabe';

  @override
  String get spokenLanguageEn => 'Anglais';

  @override
  String get spokenLanguageEs => 'Espagnol';

  @override
  String get spokenLanguageDe => 'Allemand';

  @override
  String get spokenLanguageIt => 'Italien';

  @override
  String get spokenLanguageTr => 'Turc';

  @override
  String get spokenLanguagePt => 'Portugais';

  @override
  String get spokenLanguageRu => 'Russe';

  @override
  String get spokenLanguageZh => 'Chinois';

  @override
  String get brandPublicTitle => 'Profil de la marque';

  @override
  String get brandPublicStats => 'En chiffres';

  @override
  String brandPublicPublishedJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missions publiées',
      one: '1 mission publiée',
    );
    return '$_temp0';
  }

  @override
  String brandPublicFilledJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missions pourvues',
      one: '1 mission pourvue',
    );
    return '$_temp0';
  }

  @override
  String brandPublicCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réservations terminées',
      one: '1 réservation terminée',
    );
    return '$_temp0';
  }

  @override
  String brandPublicPaymentDelay(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'en $hours heures',
      one: 'en 1 heure',
      zero: 'en moins d\'une heure',
    );
    return 'Paie en moyenne $_temp0 après la réservation';
  }

  @override
  String get brandPublicNoPayment =>
      'Pas encore de paiement : aucun délai à afficher.';

  @override
  String get brandPublicJobs => 'Missions publiées';

  @override
  String get brandPublicJobsEmpty => 'Aucune mission publique pour le moment.';

  @override
  String get brandPublicJobsMore => 'Voir plus de missions';

  @override
  String get brandPublicNotFound => 'Marque introuvable.';

  @override
  String get brandPublicLink => 'Voir la marque';

  @override
  String get creatorsFilterSkill => 'Compétence ou mot-clé';

  @override
  String get creatorsFilterLanguage => 'Langue parlée';

  @override
  String get creatorsFilterSector => 'Secteur d\'expérience';

  @override
  String get creatorsFilterTurnaround => 'Délai habituel maximal (jours)';

  @override
  String get creatorsFilterMinRating => 'Note minimale';

  @override
  String creatorsFilterRatingAtLeast(String rating) {
    return '$rating et plus';
  }

  @override
  String get collectionsTitle => 'Mes créateurs';

  @override
  String get collectionsLinkHint =>
      'Favoris, listes, récemment vus, recommandations';

  @override
  String get collectionsTabForYou => 'Pour vous';

  @override
  String get collectionsTabFavorites => 'Favoris';

  @override
  String get collectionsTabLists => 'Listes';

  @override
  String get collectionsTabRecent => 'Récents';

  @override
  String get collectionsForYouHint =>
      'Des créateurs vérifiés, disponibles et bien notés, dans les métiers qui vous intéressent.';

  @override
  String get collectionsForYouEmpty => 'Pas encore de recommandation.';

  @override
  String get collectionsFavoritesEmpty =>
      'Aucun favori. Touchez le cœur sur un profil pour l\'ajouter.';

  @override
  String get collectionsRecentEmpty =>
      'Vous n\'avez consulté aucun profil récemment.';

  @override
  String get collectionsListsEmpty =>
      'Aucune liste. Créez-en une pour regrouper des créateurs.';

  @override
  String get collectionsListEmptyMembers => 'Cette liste est vide.';

  @override
  String get collectionsNewList => 'Nouvelle liste';

  @override
  String get collectionsListName => 'Nom de la liste';

  @override
  String get collectionsCreate => 'Créer';

  @override
  String get collectionsRename => 'Renommer';

  @override
  String get collectionsDeleteListTitle => 'Supprimer cette liste ?';

  @override
  String get collectionsDeleteListBody =>
      'Seule la liste est supprimée, pas les créateurs.';

  @override
  String collectionsListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créateurs',
      one: '1 créateur',
      zero: 'Aucun créateur',
    );
    return '$_temp0';
  }

  @override
  String get favoriteAdd => 'Ajouter aux favoris';

  @override
  String get favoriteRemove => 'Retirer des favoris';

  @override
  String get favoriteAdded => 'Ajouté aux favoris.';

  @override
  String get favoriteRemoved => 'Retiré des favoris.';

  @override
  String get listAddTo => 'Ajouter à une liste';

  @override
  String get listAddToTitle => 'Choisir une liste';

  @override
  String listAdded(String name) {
    return 'Ajouté à « $name ».';
  }

  @override
  String get listRemoveCreator => 'Retirer de la liste';

  @override
  String get listPickEmpty => 'Aucune liste pour l\'instant : créez-en une.';

  @override
  String get errorFavoriteLimitReached =>
      'Vous avez atteint le maximum de 500 favoris.';

  @override
  String get errorListLimitReached =>
      'Vous avez atteint le maximum de 20 listes.';

  @override
  String get errorListNameTaken => 'Vous avez déjà une liste de ce nom.';

  @override
  String get errorListFull =>
      'Cette liste contient déjà 200 créateurs (maximum).';

  @override
  String get errorListNameRequired => 'Donnez un nom à la liste.';

  @override
  String get creatorsFilterBadge => 'Badge de confiance';

  @override
  String get projectTitle => 'Tableau du projet';

  @override
  String get projectOpenAction => 'Tableau du projet';

  @override
  String get projectOpenHint => 'Jalons, tâches et validation';

  @override
  String get projectClosedNotice =>
      'La réservation est close : le tableau est en lecture seule.';

  @override
  String get projectMilestones => 'Jalons';

  @override
  String get projectTasks => 'Tâches';

  @override
  String get projectMilestonesEmptyBrand =>
      'Aucun jalon. Ajoutez-en pour cadrer le projet et suivre sa validation.';

  @override
  String get projectMilestonesEmptyCreator =>
      'La marque n\'a pas encore ajouté de jalon.';

  @override
  String get projectTasksEmpty => 'Aucune tâche pour l\'instant.';

  @override
  String projectApprovedCount(int approved, int total) {
    return '$approved sur $total jalons approuvés';
  }

  @override
  String get projectAddMilestone => 'Ajouter un jalon';

  @override
  String get projectEditMilestone => 'Modifier le jalon';

  @override
  String get projectMilestoneTitleField => 'Titre du jalon';

  @override
  String get projectDescriptionField => 'Description';

  @override
  String get projectDueDateField => 'Échéance';

  @override
  String projectDueOn(String date) {
    return 'Échéance : $date';
  }

  @override
  String get projectNoDueDate => 'Sans échéance';

  @override
  String get projectOverdue => 'En retard';

  @override
  String get projectStatusPlanned => 'Prévu';

  @override
  String get projectStatusInProgress => 'En cours';

  @override
  String get projectStatusSubmitted => 'À valider';

  @override
  String get projectStatusChangesRequested => 'Changements demandés';

  @override
  String get projectStatusApproved => 'Approuvé';

  @override
  String get projectStart => 'Démarrer';

  @override
  String get projectSubmit => 'Soumettre pour validation';

  @override
  String get projectSubmitTitle => 'Soumettre ce jalon';

  @override
  String get projectNoteOptional => 'Message (facultatif)';

  @override
  String get projectApprove => 'Approuver';

  @override
  String get projectApproveTitle => 'Approuver ce jalon ?';

  @override
  String get projectApproveBody =>
      'Il sera verrouillé : plus aucune modification ensuite.';

  @override
  String get projectRequestChanges => 'Demander des changements';

  @override
  String get projectChangesLabel => 'Ce qui doit changer';

  @override
  String get projectChangesRequired => 'Expliquez ce qui doit changer.';

  @override
  String get projectDeleteMilestoneTitle => 'Supprimer ce jalon ?';

  @override
  String get projectDeleteMilestoneBody =>
      'Ses tâches sont conservées, sans jalon.';

  @override
  String get projectThread => 'Fil de validation';

  @override
  String get projectThreadEmpty => 'Aucun message pour l\'instant.';

  @override
  String get projectCommentLabel => 'Votre commentaire';

  @override
  String get projectCommentSend => 'Envoyer';

  @override
  String projectEventSubmitted(String name) {
    return '$name a soumis le jalon';
  }

  @override
  String projectEventApproved(String name) {
    return '$name a approuvé le jalon';
  }

  @override
  String projectEventChanges(String name) {
    return '$name a demandé des changements';
  }

  @override
  String projectEventComment(String name) {
    return '$name a commenté';
  }

  @override
  String get projectAddTask => 'Ajouter une tâche';

  @override
  String get projectEditTask => 'Modifier la tâche';

  @override
  String get projectTaskTitleField => 'Titre de la tâche';

  @override
  String get projectTaskAssignee => 'Responsable';

  @override
  String get projectTaskNobody => 'Personne';

  @override
  String get projectTaskMilestone => 'Jalon';

  @override
  String get projectTaskNoMilestone => 'Aucun jalon';

  @override
  String get projectTaskTodo => 'À faire';

  @override
  String get projectTaskDoing => 'En cours';

  @override
  String get projectTaskDone => 'Terminée';

  @override
  String get projectTaskStatus => 'État de la tâche';

  @override
  String projectTaskAssignedTo(String name) {
    return 'Assignée à $name';
  }

  @override
  String get projectTaskUnassigned => 'Sans responsable';

  @override
  String projectTaskProgress(int done, int total) {
    return '$done sur $total tâches terminées';
  }

  @override
  String get projectDeleteTaskTitle => 'Supprimer cette tâche ?';

  @override
  String get errorProjectClosed =>
      'La réservation est close : le tableau ne peut plus être modifié.';

  @override
  String get errorMilestoneLocked =>
      'Ce jalon est approuvé : il ne peut plus être modifié.';

  @override
  String get errorInvalidMilestoneState =>
      'Cette action ne s\'applique plus à l\'état actuel du jalon. Rechargez la page.';

  @override
  String get errorProjectForbidden =>
      'Vous n\'avez pas le droit de faire cela sur ce projet.';

  @override
  String get errorAssigneeNotInTeam =>
      'Une tâche ne peut être assignée qu\'à un membre accepté de l\'équipe.';

  @override
  String get errorMilestoneLimitReached => 'Maximum de 30 jalons atteint.';

  @override
  String get errorTaskLimitReached => 'Maximum de 200 tâches atteint.';

  @override
  String get notifGroupProject => 'Projet';

  @override
  String get notifGroupProjectHint =>
      'Jalons soumis ou validés, tâches assignées et rappels d\'échéance.';

  @override
  String get projectFilesTitle => 'Fichiers du projet';

  @override
  String get projectFilesOpen => 'Fichiers partagés';

  @override
  String get projectFilesOpenHint => 'Versions et commentaires sur la vidéo';

  @override
  String get projectFilesEmpty => 'Aucun fichier partagé pour l\'instant.';

  @override
  String get projectFileAdd => 'Ajouter un fichier';

  @override
  String get projectFileNameField => 'Nom du fichier';

  @override
  String get projectFileNoteField => 'Note sur cette version (facultatif)';

  @override
  String get projectFileUploading => 'Envoi en cours…';

  @override
  String projectFileVersionLabel(int n) {
    return 'Version $n';
  }

  @override
  String projectFileVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versions',
      one: '1 version',
    );
    return '$_temp0';
  }

  @override
  String projectFileUploadedBy(String name) {
    return 'Déposé par $name';
  }

  @override
  String get projectFileAddVersion => 'Ajouter une version';

  @override
  String get projectFileDelete => 'Supprimer le fichier';

  @override
  String get projectFileDeleteTitle => 'Supprimer ce fichier ?';

  @override
  String get projectFileDeleteBody =>
      'Toutes ses versions et leurs commentaires seront supprimés.';

  @override
  String get projectFileScanPending =>
      'Analyse antivirus en cours : le fichier n\'est pas encore disponible.';

  @override
  String get projectFileScanRejected =>
      'Ce fichier a été refusé par l\'analyse antivirus.';

  @override
  String get projectFileOpenExternal => 'Ouvrir le fichier';

  @override
  String projectFileOpenComments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commentaires à traiter',
      one: '1 commentaire à traiter',
      zero: 'Aucun commentaire à traiter',
    );
    return '$_temp0';
  }

  @override
  String get fileCommentsTitle => 'Commentaires';

  @override
  String get fileCommentsEmpty => 'Aucun commentaire sur cette version.';

  @override
  String get fileCommentLabel => 'Votre commentaire';

  @override
  String get fileCommentSend => 'Publier';

  @override
  String fileCommentAtTime(String time) {
    return 'Joindre la position actuelle ($time)';
  }

  @override
  String fileCommentJump(String time) {
    return 'Aller à $time';
  }

  @override
  String get fileCommentResolve => 'Marquer comme résolu';

  @override
  String get fileCommentReopen => 'Rouvrir';

  @override
  String get fileCommentResolved => 'Résolu';

  @override
  String get fileCommentDelete => 'Supprimer le commentaire';

  @override
  String get mediaPlayerPlay => 'Lecture';

  @override
  String get mediaPlayerPause => 'Pause';

  @override
  String get mediaPlayerPosition => 'Position de lecture';

  @override
  String get errorProjectFileNameTaken =>
      'Un fichier porte déjà ce nom : ajoutez-lui plutôt une version.';

  @override
  String get errorProjectFileLimitReached => 'Maximum de 100 fichiers atteint.';

  @override
  String get errorProjectFileVersionLimitReached =>
      'Maximum de 50 versions pour ce fichier.';

  @override
  String get errorTimecodeNotApplicable =>
      'Une position ne s\'ajoute que sur une vidéo ou un son.';

  @override
  String get errorCommentLimitReached =>
      'Maximum de 200 commentaires pour cette version.';

  @override
  String get errorForeignStorageKey =>
      'Ce fichier n\'a pas été envoyé par vous pour ce projet.';

  @override
  String get contractsTitle => 'Contrats';

  @override
  String get contractsOpen => 'Contrats';

  @override
  String get contractsOpenHint => 'Cession des droits d\'utilisation';

  @override
  String get contractsEmptyBrand =>
      'Aucun contrat. Préparez-en un pour chaque créateur dont vous utiliserez les contenus.';

  @override
  String get contractsEmptyCreator =>
      'La marque ne vous a pas encore proposé de contrat.';

  @override
  String get contractNew => 'Nouveau contrat';

  @override
  String contractVersion(int n) {
    return 'Version $n';
  }

  @override
  String get contractStatusDraft => 'Brouillon';

  @override
  String get contractStatusProposed => 'À signer';

  @override
  String get contractStatusSigned => 'Signé';

  @override
  String get contractStatusDeclined => 'Refusé';

  @override
  String get contractStatusWithdrawn => 'Retiré';

  @override
  String get contractSignedByBrand => 'Signé par la marque';

  @override
  String get contractSignedByCreator => 'Signé par le créateur';

  @override
  String get contractSignaturesTitle => 'Signatures';

  @override
  String get contractNoSignature => 'Aucune signature pour l\'instant.';

  @override
  String get contractRoleBrand => 'Marque';

  @override
  String get contractRoleCreator => 'Créateur';

  @override
  String contractSignatureLine(String role, String name, String date) {
    return '$role : $name, le $date';
  }

  @override
  String get contractFingerprint => 'Empreinte du contenu signé (SHA-256)';

  @override
  String get contractFingerprintHelp =>
      'Elle prouve que le texte n\'a pas changé depuis la signature.';

  @override
  String get contractTerms => 'Conditions';

  @override
  String get contractScopes => 'Supports';

  @override
  String get contractTerritory => 'Territoire';

  @override
  String get contractWorldwide => 'Monde entier';

  @override
  String get contractDuration => 'Durée d\'utilisation';

  @override
  String get contractPerpetual => 'Sans limite de durée';

  @override
  String contractMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mois',
      one: '1 mois',
    );
    return '$_temp0';
  }

  @override
  String get contractExclusivity => 'Exclusivité';

  @override
  String get contractNoExclusivity => 'Aucune';

  @override
  String get contractFee => 'Rémunération';

  @override
  String get contractText => 'Texte du contrat';

  @override
  String get contractEdit => 'Modifier';

  @override
  String get contractDelete => 'Supprimer le brouillon';

  @override
  String get contractDeleteTitle => 'Supprimer ce brouillon ?';

  @override
  String get contractSignAndPropose => 'Signer et proposer';

  @override
  String get contractProposeTitle => 'Signer et proposer ce contrat';

  @override
  String get contractProposeBody =>
      'Le texte sera gelé : toute modification passera par une nouvelle version.';

  @override
  String get contractWithdraw => 'Retirer la proposition';

  @override
  String get contractWithdrawTitle => 'Retirer cette proposition ?';

  @override
  String get contractWithdrawBody =>
      'Le créateur ne pourra plus la signer ; vous pourrez en préparer une nouvelle version.';

  @override
  String get contractSign => 'Signer le contrat';

  @override
  String get contractSignTitle => 'Signer ce contrat';

  @override
  String get contractSignBody =>
      'Votre nom, la date et l\'empreinte du texte seront enregistrés. C\'est une acceptation électronique simple, pas une signature électronique qualifiée.';

  @override
  String get contractSignedNameField => 'Votre nom complet';

  @override
  String get contractAcceptCheckbox => 'J\'ai lu le contrat et je l\'accepte.';

  @override
  String get contractAcceptRequired => 'Cochez la case pour accepter.';

  @override
  String get contractDecline => 'Refuser';

  @override
  String get contractDeclineTitle => 'Refuser ce contrat';

  @override
  String get contractDeclineReason => 'Motif du refus';

  @override
  String get contractDeclineRequired => 'Expliquez pourquoi vous refusez.';

  @override
  String contractDeclinedReason(String reason) {
    return 'Motif du refus : $reason';
  }

  @override
  String get contractPdf => 'Télécharger le PDF';

  @override
  String get contractPdfSaved => 'PDF enregistré.';

  @override
  String get contractFormNewTitle => 'Nouveau contrat';

  @override
  String get contractFormEditTitle => 'Modifier le brouillon';

  @override
  String get contractFieldCreator => 'Créateur';

  @override
  String get contractFieldTemplate => 'Modèle';

  @override
  String get contractFieldScopes => 'Supports d\'utilisation';

  @override
  String get contractFieldTerritory =>
      'Pays concernés (codes à 2 lettres, séparés par des virgules)';

  @override
  String get contractWorldwideSwitch => 'Monde entier';

  @override
  String get contractPerpetualSwitch => 'Sans limite de durée';

  @override
  String get contractFieldMonths => 'Durée (mois)';

  @override
  String get contractFieldExclusivityMonths => 'Exclusivité (mois, 0 = aucune)';

  @override
  String get contractFieldExclusivityNote => 'Précision sur l\'exclusivité';

  @override
  String get contractScopesRequired => 'Choisissez au moins un support.';

  @override
  String get contractCountryInvalid =>
      'Codes pays invalides : deux lettres majuscules, séparés par des virgules.';

  @override
  String get contractNoTemplates =>
      'Aucun modèle de contrat disponible pour l\'instant.';

  @override
  String get contractNoCreators =>
      'Aucun créateur de l\'équipe n\'a encore accepté.';

  @override
  String get contractCreateDraft => 'Créer le brouillon';

  @override
  String get contractScopeSocial => 'Réseaux sociaux';

  @override
  String get contractScopeWebsite => 'Site web';

  @override
  String get contractScopePaidAds => 'Publicité payante en ligne';

  @override
  String get contractScopePrint => 'Supports imprimés';

  @override
  String get contractScopeTv => 'Télévision et cinéma';

  @override
  String get contractScopeEmail => 'E-mailing';

  @override
  String get contractScopeInStore => 'Points de vente';

  @override
  String get errorContractAlreadyExists =>
      'Un contrat est déjà en cours pour ce créateur : retirez-le ou terminez-le d\'abord.';

  @override
  String get errorContractAlreadySigned =>
      'Le contrat de ce créateur est déjà signé.';

  @override
  String get errorInvalidContractState =>
      'Cette action ne s\'applique plus à l\'état du contrat. Rechargez la page.';

  @override
  String get errorContractTampered =>
      'Le contenu du contrat a changé depuis sa proposition : il ne peut pas être signé.';

  @override
  String get errorAcceptanceRequired =>
      'Vous devez accepter explicitement le contrat pour le signer.';

  @override
  String get errorCreatorNotInTeam =>
      'Un contrat ne peut être fait qu\'avec un créateur de l\'équipe ayant accepté.';

  @override
  String get errorUsageDurationRequired =>
      'Indiquez une durée en mois, ou choisissez « sans limite de durée ».';

  @override
  String get errorDuplicateTerritory => 'Un pays est indiqué deux fois.';

  @override
  String get meetingsTitle => 'Rendez-vous';

  @override
  String get meetingsOpen => 'Rendez-vous';

  @override
  String get meetingsEmpty => 'Aucun rendez-vous prévu.';

  @override
  String get meetingAdd => 'Planifier un rendez-vous';

  @override
  String get meetingEditTitle => 'Modifier le rendez-vous';

  @override
  String get meetingFieldTitle => 'Titre';

  @override
  String get meetingFieldDescription => 'Description';

  @override
  String get meetingFieldDate => 'Date';

  @override
  String get meetingFieldTime => 'Heure';

  @override
  String get meetingFieldDuration => 'Durée (minutes)';

  @override
  String get meetingFieldGuests => 'Invités';

  @override
  String get meetingFieldLink => 'Lien de visio (facultatif)';

  @override
  String get meetingLinkHelp =>
      'Sans lien, une salle de visio est créée pour vous.';

  @override
  String get meetingBrandAlwaysInvited => 'La marque est toujours invitée.';

  @override
  String get meetingPickDate => 'Choisir la date';

  @override
  String get meetingPickTime => 'Choisir l\'heure';

  @override
  String get meetingJoin => 'Rejoindre la visio';

  @override
  String get meetingAddToCalendar => 'Ajouter à mon agenda';

  @override
  String get meetingIcsSaved => 'Fichier d\'agenda enregistré.';

  @override
  String get meetingAccept => 'Accepter';

  @override
  String get meetingDecline => 'Refuser';

  @override
  String get meetingCancel => 'Annuler le rendez-vous';

  @override
  String get meetingCancelTitle => 'Annuler ce rendez-vous ?';

  @override
  String get meetingCancelBody => 'Les invités seront prévenus.';

  @override
  String get meetingCancelled => 'Annulé';

  @override
  String meetingMyResponse(String response) {
    return 'Votre réponse : $response';
  }

  @override
  String get meetingResponseInvited => 'Pas encore répondu';

  @override
  String get meetingResponseAccepted => 'Présent';

  @override
  String get meetingResponseDeclined => 'Absent';

  @override
  String meetingOrganizedBy(String name) {
    return 'Organisé par $name';
  }

  @override
  String meetingWhen(String date, String time, int minutes) {
    return '$date à $time · $minutes min';
  }

  @override
  String get meetingUpcoming => 'À venir';

  @override
  String get meetingPast => 'Passés';

  @override
  String get errorMeetingInThePast =>
      'Le rendez-vous doit commencer dans le futur.';

  @override
  String get errorMeetingTooFar =>
      'Un rendez-vous ne peut pas être planifié plus d\'un an à l\'avance.';

  @override
  String get errorAttendeeNotInTeam =>
      'Seuls les membres de l\'équipe qui ont accepté peuvent être invités.';

  @override
  String get errorMeetingNeedsGuests =>
      'Invitez au moins un autre participant.';

  @override
  String get errorMeetingCancelled => 'Ce rendez-vous est annulé.';

  @override
  String get errorMeetingLimitReached => 'Maximum de 100 rendez-vous atteint.';

  @override
  String get calendarTitle => 'Calendrier';

  @override
  String get calendarOpen => 'Calendrier du projet';

  @override
  String get agendaTitle => 'Mon agenda';

  @override
  String get agendaHint =>
      'Rendez-vous, échéances et tournages de tous vos projets';

  @override
  String get calendarEmpty => 'Rien de prévu ce mois-ci.';

  @override
  String get calendarPrevious => 'Mois précédent';

  @override
  String get calendarNext => 'Mois suivant';

  @override
  String get calendarKindMeeting => 'Rendez-vous';

  @override
  String get calendarKindMilestone => 'Échéance de jalon';

  @override
  String get calendarKindTask => 'Échéance de tâche';

  @override
  String get calendarKindShoot => 'Tournage';

  @override
  String get calendarAllDay => 'Toute la journée';

  @override
  String calendarItemTime(String time, int minutes) {
    return '$time · $minutes min';
  }

  @override
  String calendarDayHeader(String date) {
    return '$date';
  }

  @override
  String get fileVersionDelete => 'Supprimer cette version';

  @override
  String fileVersionDeleteTitle(int n) {
    return 'Supprimer la version $n ?';
  }

  @override
  String get fileVersionDeleteBody =>
      'Ses commentaires seront supprimés. Les autres versions restent.';

  @override
  String get fileCommentPageField => 'Page du PDF (facultatif)';

  @override
  String fileCommentPageChip(int n) {
    return 'Page $n';
  }

  @override
  String get fileCommentPinChip => 'Repère sur l\'image';

  @override
  String get fileCommentPinHint => 'Touchez l\'image pour placer un repère.';

  @override
  String get fileCommentPinClear => 'Retirer le repère';

  @override
  String get fileCommentPinPlaced => 'Le commentaire sera placé sur le repère.';

  @override
  String get fileImageLoadError => 'L\'image n\'a pas pu être chargée.';

  @override
  String get errorLastVersion =>
      'C\'est la seule version : supprimez plutôt le fichier.';

  @override
  String get errorPageNotApplicable => 'Une page ne s\'ajoute que sur un PDF.';

  @override
  String get errorPinNotApplicable =>
      'Un repère ne se place que sur une image.';

  @override
  String get errorPinIncomplete =>
      'Le repère est incomplet : touchez à nouveau l\'image.';

  @override
  String get errorOnePositionOnly =>
      'Un commentaire n\'a qu\'une position : une seconde, une page ou un repère.';

  @override
  String meetingConflicts(String names) {
    return 'Déjà pris à cette heure : $names';
  }

  @override
  String get calendarViewMonth => 'Mois';

  @override
  String get calendarViewWeek => 'Semaine';

  @override
  String get calendarPreviousWeek => 'Semaine précédente';

  @override
  String get calendarNextWeek => 'Semaine suivante';

  @override
  String calendarWeekRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get calendarEmptyWeek => 'Rien de prévu cette semaine.';

  @override
  String get projectViewList => 'Liste';

  @override
  String get projectViewBoard => 'Tableau';

  @override
  String get projectBoardDropHint =>
      'Glissez une tâche d\'une colonne à l\'autre pour changer son état, ou touchez son état.';

  @override
  String get adminTemplatesTitle => 'Modèles de contrat';

  @override
  String get adminTemplatesHint => 'Texte des contrats de cession';

  @override
  String get adminTemplatesEmpty => 'Aucun modèle de contrat.';

  @override
  String get adminTemplateNew => 'Nouveau modèle';

  @override
  String get adminTemplateEdit => 'Modifier le modèle';

  @override
  String get adminTemplateCode => 'Code (lettres majuscules et _)';

  @override
  String get adminTemplateLanguage => 'Langue';

  @override
  String get adminTemplateTitleField => 'Titre du contrat';

  @override
  String get adminTemplateBody => 'Texte du contrat';

  @override
  String get adminTemplateActive => 'Proposé aux marques';

  @override
  String get adminTemplateInactive => 'Inactif';

  @override
  String get adminTemplateVariables =>
      'Variables disponibles (à écrire entre doubles accolades)';

  @override
  String get adminTemplateDeleteTitle => 'Supprimer ce modèle ?';

  @override
  String get adminTemplateDeleteBody =>
      'Les contrats déjà proposés ou signés gardent leur texte.';

  @override
  String get errorTemplateUnknownVariable =>
      'Le texte contient une variable inconnue : vérifiez les variables entre doubles accolades.';

  @override
  String get errorTemplateAlreadyExists =>
      'Un modèle existe déjà avec ce code dans cette langue.';

  @override
  String get projectBoardColumnEmpty => 'Aucune tâche';

  @override
  String projectTaskDragHandle(String title) {
    return 'Glisser $title';
  }

  @override
  String get calendarDayFree => 'Rien de prévu';

  @override
  String get fieldTooShort => 'Texte trop court.';

  @override
  String get invoicesTitle => 'Mes documents';

  @override
  String get invoicesLinkHint =>
      'Factures de commission et relevés de paiement.';

  @override
  String get invoicesIntro =>
      'Chaque paiement libéré produit un relevé ; quand la facturation est active, la commission de la plateforme fait l’objet d’une facture. Les montants sont ceux du serveur.';

  @override
  String get invoicesEmpty => 'Aucun document pour le moment.';

  @override
  String get invoicesFilterAll => 'Tous';

  @override
  String get invoicesFilterInvoices => 'Factures';

  @override
  String get invoicesFilterStatements => 'Relevés';

  @override
  String get invoiceKindInvoice => 'Facture de commission';

  @override
  String get invoiceKindStatement => 'Relevé de paiement';

  @override
  String invoiceIssuedOn(String date) {
    return 'Émis le $date';
  }

  @override
  String get invoiceGross => 'Montant de la part';

  @override
  String get invoiceCommissionHt => 'Commission hors taxe';

  @override
  String invoiceVatLine(String percent) {
    return 'TVA ($percent %)';
  }

  @override
  String get invoiceCommissionTtc => 'Commission toutes taxes comprises';

  @override
  String get invoiceCommissionWithheld => 'Commission retenue';

  @override
  String get invoiceNetPaid => 'Net versé';

  @override
  String get invoiceRecipient => 'Destinataire';

  @override
  String get invoiceStatementNote => 'Ce relevé n’est pas un document fiscal.';

  @override
  String get invoicePdf => 'Télécharger le PDF';

  @override
  String get invoicePdfSaved => 'PDF enregistré.';

  @override
  String get billingTitle => 'Identité de facturation';

  @override
  String get billingLinkHint =>
      'Nom légal, matricule fiscal et adresse portés sur vos documents.';

  @override
  String get billingIntro =>
      'Ces informations figurent sur vos relevés et factures. Un document déjà émis n’est jamais modifié.';

  @override
  String get billingMissing =>
      'Renseignez votre identité de facturation pour qu’elle figure sur vos prochains documents.';

  @override
  String get billingLegalName => 'Nom légal ou raison sociale';

  @override
  String get billingTaxId => 'Matricule fiscal (facultatif)';

  @override
  String get billingAddress => 'Adresse';

  @override
  String get billingCountry => 'Pays (code à 2 lettres, ex. TN)';

  @override
  String get adminInvoicesTitle => 'Factures et relevés';

  @override
  String get adminInvoicesHint =>
      'Tous les documents émis, numérotation continue.';

  @override
  String get adminSettingInvoicingEnabled =>
      'Facturation activée (true ou false)';

  @override
  String get adminSettingInvoiceVat => 'TVA appliquée à la commission (%)';

  @override
  String get adminSettingInvoiceIssuerName =>
      'Facturation : raison sociale de l’émetteur';

  @override
  String get adminSettingInvoiceIssuerTaxId =>
      'Facturation : matricule fiscal de l’émetteur';

  @override
  String get adminSettingInvoiceIssuerAddress =>
      'Facturation : adresse de l’émetteur';

  @override
  String get errorInvoicingNotConfigured =>
      'Renseignez la raison sociale, le matricule fiscal et l’adresse de l’émetteur avant d’activer la facturation.';

  @override
  String get errorPayoutProviderMismatch =>
      'Le compte de versement du créateur est chez un autre prestataire de paiement que celui qui a encaissé ce paiement. Les fonds restent en séquestre : contactez le support.';

  @override
  String get invoicesFilterCertificates => 'Certificats';

  @override
  String get invoiceKindCertificate => 'Certificat de retenue à la source';

  @override
  String invoiceWithholdingLine(String percent) {
    return 'Retenue à la source ($percent %)';
  }

  @override
  String get invoiceCertificateNote =>
      'Retenue opérée sur votre versement : la plateforme la reverse à l’administration fiscale.';

  @override
  String get earningsTotalWithheld => 'Retenue à la source';

  @override
  String earningsShareWithheld(String amount) {
    return 'Retenue à la source : $amount';
  }

  @override
  String agencyPayoutWithheld(String amount) {
    return 'Retenue à la source : $amount';
  }

  @override
  String get adminCreatorExempt => 'Exonérer de la retenue';

  @override
  String get adminCreatorExemptTitle => 'Exonérer de la retenue à la source ?';

  @override
  String get adminCreatorExemptBody =>
      'Ce créateur ne subira plus de retenue à la source sur ses prochains versements. Les parts déjà libérées ne changent pas. À n’accorder que sur justificatif.';

  @override
  String get adminCreatorUnexempt => 'Rétablir la retenue';

  @override
  String get adminCreatorUnexemptTitle => 'Rétablir la retenue à la source ?';

  @override
  String get adminCreatorUnexemptBody =>
      'Les prochains versements de ce créateur subiront de nouveau la retenue à la source.';

  @override
  String get adminCreatorExemptBadge => 'Exonéré de la retenue';

  @override
  String get adminSettingWithholdingEnabled =>
      'Retenue à la source activée (true ou false)';

  @override
  String get adminSettingWithholdingPercent => 'Retenue à la source : taux (%)';

  @override
  String get adminSettingWithholdingBase =>
      'Retenue à la source : base (NET ou GROSS)';

  @override
  String get errorWithholdingNotConfigured =>
      'Définissez d’abord un taux de retenue supérieur à 0 ; et désactivez la retenue avant de remettre le taux à 0.';

  @override
  String get errorWithholdingNeedsInvoicing =>
      'La retenue à la source exige la facturation active : activez la facturation d’abord, et ne la désactivez pas tant que la retenue est active.';

  @override
  String get walletTitle => 'Mon portefeuille';

  @override
  String get walletLinkHint => 'Solde, compte bancaire et retraits';

  @override
  String get walletIntro =>
      'Choisissez comment vous êtes payé : automatiquement sur votre compte Stripe, ou sur ce portefeuille que vous retirez par virement bancaire.';

  @override
  String get walletBalanceTitle => 'Solde';

  @override
  String get walletNoBalance => 'Aucun montant pour l’instant.';

  @override
  String walletBalanceAvailable(String amount) {
    return 'Disponible : $amount';
  }

  @override
  String walletPending(String amount) {
    return 'Dont $amount en cours de retrait';
  }

  @override
  String get walletModeTitle => 'Mode de versement';

  @override
  String get walletModeStripe => 'Compte Stripe';

  @override
  String get walletModeWallet => 'Portefeuille';

  @override
  String get walletModeStripeHint =>
      'Vos parts sont virées automatiquement sur votre compte Stripe dès leur libération.';

  @override
  String get walletModeWalletHint =>
      'Vos parts sont ajoutées à votre solde. Vous demandez un retrait, puis l’équipe YouGC vous envoie un virement bancaire.';

  @override
  String get walletStripeNotReady =>
      'Pour revenir au compte Stripe, activez d’abord votre compte de paiement.';

  @override
  String get walletBankTitle => 'Compte bancaire';

  @override
  String get walletBankNone => 'Aucun compte enregistré.';

  @override
  String walletBankLast4(String last4) {
    return 'Compte se terminant par $last4';
  }

  @override
  String get walletBankAdd => 'Ajouter mon compte';

  @override
  String get walletBankEdit => 'Modifier mon compte';

  @override
  String get walletBankHolder => 'Titulaire du compte';

  @override
  String get walletBankName => 'Banque';

  @override
  String get walletBankNumber => 'RIB ou IBAN';

  @override
  String get walletBankNumberHelp =>
      'Chiffré chez nous ; seuls les 4 derniers chiffres restent visibles.';

  @override
  String get walletWithdrawTitle => 'Retrait';

  @override
  String get walletWithdrawHelp =>
      'Demandez le retrait de tout ou partie de votre solde. Une seule demande à la fois.';

  @override
  String walletWithdrawMin(String amount) {
    return 'Retrait minimum : $amount';
  }

  @override
  String get walletWithdrawNeedsBank =>
      'Enregistrez d’abord votre compte bancaire.';

  @override
  String get walletWithdrawAction => 'Demander un retrait';

  @override
  String get walletWithdrawAmount => 'Montant à retirer';

  @override
  String get walletWithdrawSent =>
      'Demande envoyée. Vous serez prévenu dès le virement.';

  @override
  String walletOpenBody(String amount) {
    return 'Retrait de $amount en attente de virement.';
  }

  @override
  String get walletCancel => 'Annuler la demande';

  @override
  String get walletCancelTitle => 'Annuler ce retrait ?';

  @override
  String get walletCancelBody => 'Le montant retourne dans votre solde.';

  @override
  String get walletHistory => 'Historique';

  @override
  String get walletHistoryEntries => 'Mouvements';

  @override
  String get walletHistoryWithdrawals => 'Retraits';

  @override
  String get walletHistoryEntriesEmpty => 'Aucun mouvement pour l’instant.';

  @override
  String get walletHistoryWithdrawalsEmpty => 'Aucun retrait pour l’instant.';

  @override
  String get walletEntryRelease => 'Part libérée';

  @override
  String get walletEntryHold => 'Retrait demandé';

  @override
  String get walletEntryReturn => 'Montant rendu';

  @override
  String get walletEntryUnknown => 'Mouvement';

  @override
  String get withdrawalStatusRequested => 'En attente';

  @override
  String get withdrawalStatusPaid => 'Viré';

  @override
  String get withdrawalStatusRejected => 'Refusé';

  @override
  String get withdrawalStatusCancelled => 'Annulé';

  @override
  String get withdrawalStatusUnknown => 'Statut inconnu';

  @override
  String withdrawalReference(String reference) {
    return 'Référence du virement : $reference';
  }

  @override
  String withdrawalNote(String note) {
    return 'Note : $note';
  }

  @override
  String get adminWithdrawalsTitle => 'Retraits';

  @override
  String get adminWithdrawalsHint => 'Virements à effectuer vers les créateurs';

  @override
  String get adminWithdrawalsEmpty => 'Aucun retrait dans cette liste.';

  @override
  String get adminWithdrawalsExport => 'Exporter en CSV';

  @override
  String get adminWithdrawalsExportSaved =>
      'Export enregistré. Le numéro de compte n\'y figure qu\'avec ses 4 derniers caractères.';

  @override
  String adminWithdrawalHolder(String name) {
    return 'Titulaire : $name';
  }

  @override
  String adminWithdrawalBank(String name) {
    return 'Banque : $name';
  }

  @override
  String adminWithdrawalAccount(String number) {
    return 'Compte : $number';
  }

  @override
  String get adminWithdrawalMarkPaid => 'Marquer comme viré';

  @override
  String get adminWithdrawalReject => 'Refuser';

  @override
  String get adminWithdrawalPaidTitle => 'Virement effectué ?';

  @override
  String get adminWithdrawalPaidBody =>
      'Faites d’abord le virement depuis votre banque, puis notez sa référence. Le créateur sera prévenu.';

  @override
  String get adminWithdrawalPaidReference => 'Référence du virement';

  @override
  String get adminWithdrawalPaidRequired =>
      'Indiquez la référence du virement.';

  @override
  String get adminWithdrawalRejectTitle => 'Refuser ce retrait ?';

  @override
  String get adminWithdrawalRejectBody =>
      'Le montant retourne dans le solde du créateur, qui verra votre motif.';

  @override
  String get adminWithdrawalRejectReason => 'Motif du refus';

  @override
  String get adminWithdrawalRejectRequired => 'Indiquez le motif du refus.';

  @override
  String get earningsGratuity => 'Pourboire ou bonus';

  @override
  String get gratuitySection => 'Pourboire ou bonus';

  @override
  String get gratuityBrandHint =>
      'Remerciez un créateur de l’équipe : il reçoit le montant tout de suite, sans séquestre.';

  @override
  String get gratuityCreatorHint =>
      'Ce que la marque vous a offert en plus du prix convenu.';

  @override
  String get gratuityNone => 'Rien pour l’instant.';

  @override
  String get gratuityAction => 'Offrir un pourboire ou un bonus';

  @override
  String get gratuityTitle => 'Pourboire ou bonus';

  @override
  String get gratuityIntro =>
      'Ce paiement est séparé de la réservation et versé au créateur dès qu’il est confirmé. Il est définitif.';

  @override
  String get gratuityCreator => 'Créateur';

  @override
  String get gratuityKind => 'Type';

  @override
  String get gratuityKindTip => 'Pourboire';

  @override
  String get gratuityKindBonus => 'Bonus';

  @override
  String get gratuityAmount => 'Montant';

  @override
  String get gratuityMessage => 'Message au créateur';

  @override
  String get gratuityFinal => 'Définitif : un pourboire ne se rembourse pas.';

  @override
  String get gratuityPay => 'Payer';

  @override
  String get gratuityPaid => 'Merci ! Le créateur a reçu son pourboire.';

  @override
  String get gratuityConfirmTitle => 'Confirmer le paiement ?';

  @override
  String gratuityConfirmBody(String amount) {
    return 'Vous allez payer $amount. Ce paiement est définitif.';
  }

  @override
  String get gratuityConfirmAction => 'Payer maintenant';

  @override
  String get gratuityStatusPending => 'En attente';

  @override
  String get gratuityStatusPaid => 'Payé';

  @override
  String get gratuityStatusFailed => 'Échoué';

  @override
  String get retainersTitle => 'Engagements mensuels';

  @override
  String get brandHomeRetainersHint =>
      'Un forfait chaque mois avec un créateur';

  @override
  String get creatorHomeRetainersHint =>
      'Vos forfaits mensuels avec des marques';

  @override
  String get retainersEmptyBrand =>
      'Aucun engagement. Proposez-en un depuis le profil d’un créateur.';

  @override
  String get retainersEmptyCreator => 'Aucun engagement pour l’instant.';

  @override
  String get retainersFilterAll => 'Tous';

  @override
  String get retainerStatusProposed => 'Proposé';

  @override
  String get retainerStatusActive => 'Actif';

  @override
  String get retainerStatusDeclined => 'Refusé';

  @override
  String get retainerStatusEnded => 'Terminé';

  @override
  String get retainerStatusUnknown => 'Statut inconnu';

  @override
  String retainerMonthly(String amount) {
    return '$amount par mois';
  }

  @override
  String retainerFrom(String date) {
    return 'Dès le $date';
  }

  @override
  String retainerUntil(String date) {
    return 'Jusqu’au $date';
  }

  @override
  String retainerNext(String date) {
    return 'Prochain mois à payer le $date';
  }

  @override
  String retainerDelivery(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Livraison sous $days jours',
      one: 'Livraison sous 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get retainerTitle => 'Engagement mensuel';

  @override
  String retainerWithCreator(String name) {
    return 'Avec $name';
  }

  @override
  String retainerWithBrand(String name) {
    return 'Avec $name';
  }

  @override
  String retainerEndedReason(String reason) {
    return 'Terminé : $reason';
  }

  @override
  String get retainerManualPayBrand =>
      'Chaque mois, une réservation est créée et vous la payez vous-même (paiement sécurisé en séquestre). Rien n’est prélevé automatiquement.';

  @override
  String get retainerManualPayCreator =>
      'Chaque mois, la marque reçoit une réservation à payer ; vous êtes payé comme d’habitude, via le séquestre.';

  @override
  String get retainerAccept => 'Accepter';

  @override
  String get retainerDecline => 'Refuser';

  @override
  String get retainerDeclineTitle => 'Refuser cet engagement ?';

  @override
  String get retainerDeclineBody => 'La marque sera prévenue.';

  @override
  String get retainerWithdraw => 'Retirer la proposition';

  @override
  String get retainerEndAction => 'Mettre fin à l’engagement';

  @override
  String get retainerEndTitle => 'Mettre fin à cet engagement ?';

  @override
  String get retainerEndBody =>
      'Plus aucune réservation ne sera créée. Les mois déjà créés restent dus.';

  @override
  String get retainerEndReason => 'Motif (facultatif)';

  @override
  String get retainerCycles => 'Mois créés';

  @override
  String get retainerNoCycle => 'Aucun mois créé pour l’instant.';

  @override
  String get retainerCycleBrand => 'Réservation du mois à payer';

  @override
  String get retainerCycleCreator => 'Réservation du mois';

  @override
  String get retainerProposeAction => 'Proposer un engagement mensuel';

  @override
  String get retainerFormTitle => 'Proposer un engagement';

  @override
  String retainerFormFor(String name) {
    return 'Pour $name';
  }

  @override
  String get retainerFormHint =>
      'Le créateur accepte ou refuse. Une fois accepté, une réservation est créée chaque mois.';

  @override
  String get retainerFieldTitle => 'Titre';

  @override
  String get retainerFieldDescription => 'Ce qui est livré chaque mois';

  @override
  String get retainerFieldAmount => 'Montant mensuel';

  @override
  String get retainerFieldDelivery => 'Délai de livraison (jours)';

  @override
  String get retainerFieldStart => 'Premier mois';

  @override
  String get retainerFieldEnd => 'Fin de l’engagement';

  @override
  String get retainerStartRequired => 'Choisissez la date de début.';

  @override
  String get retainerPropose => 'Envoyer la proposition';

  @override
  String get adminSettingWalletMinWithdrawal =>
      'Retrait minimum du portefeuille (0 = aucun)';

  @override
  String get adminSettingGratuityCommission =>
      'Commission sur les pourboires et bonus (%)';

  @override
  String get errorStripeAccountNotReady =>
      'Votre compte Stripe n’est pas encore actif : terminez son activation avant de le choisir.';

  @override
  String get errorBankAccountInvalid => 'Ce numéro de compte n’est pas valide.';

  @override
  String get errorBankAccountRequired =>
      'Enregistrez d’abord votre compte bancaire.';

  @override
  String get errorWithdrawalBelowMinimum =>
      'Ce montant est inférieur au retrait minimum.';

  @override
  String get errorInsufficientBalance =>
      'Votre solde est insuffisant pour ce montant.';

  @override
  String get errorWithdrawalAlreadyOpen =>
      'Une demande de retrait est déjà en cours.';

  @override
  String get errorWithdrawalNotOpen => 'Cette demande a déjà été traitée.';

  @override
  String get errorCreatorNotInBooking =>
      'Ce créateur ne fait pas partie de l’équipe de cette réservation.';

  @override
  String get errorRetainerStartInThePast =>
      'La date de début ne peut pas être passée.';

  @override
  String get errorRetainerEndInvalid => 'La fin doit venir après le début.';

  @override
  String get errorRetainerNotEndable =>
      'Cet engagement ne peut plus être terminé.';

  @override
  String get errorRetainerNotProposed =>
      'Cette proposition a déjà reçu une réponse.';

  @override
  String get retainerProposed => 'Proposition envoyée.';

  @override
  String get subscriptionTitle => 'Mon abonnement';

  @override
  String get brandHomeSubscriptionHint =>
      'Une formule pour réduire la commission';

  @override
  String get subscriptionIntro =>
      'Une formule fixe la commission de la plateforme sur vos paiements pendant un mois. Vous payez un mois à la fois, sans prélèvement automatique.';

  @override
  String get subscriptionCurrentTitle => 'Formule en cours';

  @override
  String get subscriptionNone =>
      'Aucune formule en cours : la commission standard s’applique.';

  @override
  String subscriptionPeriod(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String subscriptionNextPaid(String start, String end) {
    return 'Mois suivant déjà payé : du $start au $end';
  }

  @override
  String subscriptionEffectiveRate(String percent) {
    return 'Commission appliquée à vos paiements : $percent %';
  }

  @override
  String subscriptionStandardRate(String percent) {
    return 'Commission standard : $percent %';
  }

  @override
  String get subscriptionPlansTitle => 'Formules';

  @override
  String get subscriptionPlansNone =>
      'Aucune formule n’est proposée pour l’instant.';

  @override
  String subscriptionPlanPrice(String price) {
    return '$price par mois';
  }

  @override
  String subscriptionPlanRate(String percent) {
    return 'Commission : $percent %';
  }

  @override
  String get subscriptionSubscribe => 'Souscrire pour un mois';

  @override
  String get subscriptionRenew => 'Renouveler pour un mois';

  @override
  String get subscriptionChangeLater =>
      'Vous pourrez changer de formule à la fin de la période payée.';

  @override
  String get subscriptionConfirmTitle => 'Confirmer le paiement ?';

  @override
  String subscriptionConfirmBody(String plan, String amount) {
    return 'Vous allez payer $amount pour un mois de la formule $plan. Aucun prélèvement automatique : à la fin du mois, vous renouvelez vous-même.';
  }

  @override
  String get subscriptionConfirmAction => 'Payer maintenant';

  @override
  String get subscriptionPaid => 'Merci ! Votre formule est active.';

  @override
  String get subscriptionStatusPending => 'En attente de paiement';

  @override
  String get subscriptionStatusActive => 'Active';

  @override
  String get subscriptionStatusFailed => 'Échouée';

  @override
  String get subscriptionStatusExpired => 'Terminée';

  @override
  String get subscriptionStatusUnknown => 'Inconnu';

  @override
  String get adminPlansTitle => 'Formules d’abonnement';

  @override
  String get adminPlansHint =>
      'Prix mensuel et commission appliquée aux marques abonnées';

  @override
  String get adminPlansEmpty => 'Aucune formule pour l’instant.';

  @override
  String get adminPlanNew => 'Nouvelle formule';

  @override
  String get adminPlanEdit => 'Modifier la formule';

  @override
  String get adminPlanCode => 'Code';

  @override
  String get adminPlanCodeRule =>
      'Lettres minuscules, chiffres, - et _ seulement.';

  @override
  String get adminPlanName => 'Nom';

  @override
  String get adminPlanDescription => 'Description';

  @override
  String get adminPlanPrice => 'Prix mensuel';

  @override
  String get adminPlanCommission => 'Commission (%)';

  @override
  String get adminPlanSort => 'Ordre d’affichage';

  @override
  String get adminPlanActive => 'Proposée aux marques';

  @override
  String get adminPlanInactive => 'Désactivée';

  @override
  String get adminPlanSaved => 'Formule enregistrée.';

  @override
  String get adminPlanFrozenHint =>
      'Les périodes déjà payées gardent leur prix et leur taux ; seules les prochaines souscriptions changent.';

  @override
  String get adminSubscriptionsTitle => 'Abonnements des marques';

  @override
  String get adminSubscriptionsHint => 'Qui est abonné à quelle formule';

  @override
  String get adminSubscriptionsEmpty => 'Aucun abonnement.';

  @override
  String get errorPlanCodeTaken =>
      'Ce code est déjà utilisé par une autre formule.';

  @override
  String get errorPlanNotAvailable => 'Cette formule n’est plus proposée.';

  @override
  String get errorSubscriptionActive =>
      'Une formule est déjà en cours : vous pourrez en changer à la fin de la période payée.';

  @override
  String get errorSubscriptionAlreadyRenewed =>
      'Le mois suivant est déjà payé.';

  @override
  String get homeGreeting => 'Bonjour';

  @override
  String get commonSeeAll => 'Tout voir';

  @override
  String get brandHeroTitle => 'Lancez votre prochaine production';

  @override
  String get brandHomeShortcutsTitle => 'Raccourcis';

  @override
  String get brandHomeCategoriesTitle => 'Que voulez-vous produire ?';

  @override
  String get jobSectionNeed => 'Le besoin';

  @override
  String get jobSectionBudget => 'Budget et lieu';

  @override
  String get jobSectionSchedule => 'Calendrier';

  @override
  String get quoteSectionProject => 'Votre projet';

  @override
  String get quoteSectionBudget => 'Budget indicatif';

  @override
  String get billingSectionIdentity => 'Identité de facturation';

  @override
  String get billingSectionAddress => 'Adresse et pays';

  @override
  String get gigSectionOffer => 'Votre offre';

  @override
  String get profileSectionIdentity => 'Identité';

  @override
  String get profileSectionRoles => 'Métiers';

  @override
  String get profileSectionAbout => 'Présentation';

  @override
  String get profileSectionRates => 'Tarifs et expérience';

  @override
  String get brandSectionCompany => 'Votre entreprise';

  @override
  String get brandSectionPresentation => 'Présentation';

  @override
  String get brandSectionBudget => 'Budget par défaut';

  @override
  String get adminSettingSection => 'Modifier un paramètre';

  @override
  String get retainerSectionOffer => 'L’engagement';

  @override
  String get retainerSectionTerms => 'Forfait mensuel';

  @override
  String get retainerSectionSchedule => 'Calendrier';

  @override
  String get contractSectionParties => 'Créateur et modèle';

  @override
  String get contractSectionUsage => 'Supports et territoire';

  @override
  String get contractSectionDuration => 'Durée d’utilisation';

  @override
  String get contractSectionExclusivity => 'Exclusivité';

  @override
  String get agencySectionIdentity => 'Identité de l’agence';

  @override
  String get agencySectionManager => 'Responsable de compte';

  @override
  String get ugcSectionAudience => 'Réseau et audience';

  @override
  String get ugcSectionOffer => 'Tarif et conditions';

  @override
  String get ugcSectionTopics => 'Univers et thèmes';

  @override
  String get ugcBriefSectionContent => 'Le brief';

  @override
  String get adminPlanSectionIdentity => 'Formule';

  @override
  String get adminPlanSectionPricing => 'Prix et commission';

  @override
  String get adminTemplateSectionIdentity => 'Identification';

  @override
  String get adminTemplateSectionText => 'Texte du contrat';

  @override
  String get adminTeamSectionIdentity => 'Équipe';

  @override
  String get gratuitySectionWho => 'Pour qui';

  @override
  String get gratuitySectionAmount => 'Montant et message';

  @override
  String get creatorProfileGroupPublic => 'Ma vitrine';

  @override
  String get creatorProfileGroupMoney => 'Mon argent';

  @override
  String get contentWelcomeTitle =>
      'Trouvez les bons créatifs. Payez en toute confiance.';

  @override
  String get contentWelcomeSubtitle =>
      'Productions photo et vidéo, campagnes UGC et missions de conseil : le paiement reste en séquestre jusqu’à la livraison validée.';

  @override
  String get contentHowTitle => 'Comment ça marche';

  @override
  String get contentStep1Title => 'Décrivez votre projet';

  @override
  String get contentStep1Body =>
      'Un brief guidé, et la plateforme vous propose des créatifs adaptés.';

  @override
  String get contentStep2Title => 'Choisissez votre équipe';

  @override
  String get contentStep2Body =>
      'Profils vérifiés, avis, tarifs et disponibilités visibles avant de réserver.';

  @override
  String get contentStep3Title => 'Payez en séquestre';

  @override
  String get contentStep3Body =>
      'Les fonds sont conservés ; ils ne sont libérés qu’à la validation.';

  @override
  String get contentStep4Title => 'Recevez et validez';

  @override
  String get contentStep4Body =>
      'Fichiers livrés sur la plateforme, révisions possibles, avis à la fin.';

  @override
  String get contentForBrands => 'Pour les marques';

  @override
  String get contentForCreators => 'Pour les créateurs';

  @override
  String get contentForCreatorsBody =>
      'Recevez des missions, livrez vos fichiers et soyez payé directement.';

  @override
  String get contentForBrandsBody =>
      'Réservez une équipe ou lancez une campagne de 10 à 120 créateurs.';

  @override
  String get contentRolesTitle => 'Les métiers';

  @override
  String get contentResourcesTitle => 'Ressources';

  @override
  String get contentResourcesSubtitle =>
      'Guides pratiques pour les marques et les créateurs.';

  @override
  String get contentFaqTitle => 'Questions fréquentes';

  @override
  String get contentHelpTitle => 'Aide';

  @override
  String get contentHelpSubtitle =>
      'Les réponses aux questions les plus courantes.';

  @override
  String get contentLegalTerms => 'Conditions d’utilisation';

  @override
  String get contentLegalPrivacy => 'Politique de confidentialité';

  @override
  String get contentCategoryAll => 'Toutes';

  @override
  String get contentCategoryPayment => 'Paiement';

  @override
  String get contentCategoryCreators => 'Créateurs';

  @override
  String get contentCategoryBrands => 'Marques';

  @override
  String get contentCategoryBookings => 'Réservations';

  @override
  String get contentCategoryAccount => 'Compte';

  @override
  String get contentCategoryGeneral => 'Général';

  @override
  String get contentEmpty => 'Rien à afficher pour l’instant.';

  @override
  String get contentFallbackNotice =>
      'Ce texte n’est pas encore disponible dans votre langue : la version française est affichée.';

  @override
  String contentPublishedOn(String date) {
    return 'Publié le $date';
  }

  @override
  String get contentFindCreators => 'Trouver des créateurs';

  @override
  String get contentLegalHint =>
      'En créant un compte, vous acceptez nos conditions d’utilisation et notre politique de confidentialité.';

  @override
  String get contentBack => 'Retour à l’accueil';

  @override
  String get contentSettingsHelp => 'Aide et informations légales';

  @override
  String get adminContentTitle => 'Contenu public';

  @override
  String get adminContentEntry =>
      'Contenu public (légal, FAQ, ressources, métiers)';

  @override
  String get adminContentNew => 'Nouvelle page';

  @override
  String get adminContentEdit => 'Modifier la page';

  @override
  String get adminContentKind => 'Famille';

  @override
  String get adminContentKindLegal => 'Légal';

  @override
  String get adminContentKindFaq => 'FAQ';

  @override
  String get adminContentKindArticle => 'Ressource';

  @override
  String get adminContentKindRole => 'Métier';

  @override
  String get adminContentSlug => 'Identifiant court';

  @override
  String get adminContentSlugHelp =>
      'Lettres, chiffres, tiret et tiret bas. Ne change plus après la création.';

  @override
  String get adminContentLanguage => 'Langue';

  @override
  String get adminContentTitleField => 'Titre';

  @override
  String get adminContentSummary => 'Résumé (facultatif)';

  @override
  String get adminContentBody => 'Texte';

  @override
  String get adminContentBodyHelp =>
      '« ## » pour un titre, « - » pour une puce, ligne vide entre paragraphes.';

  @override
  String get adminContentCategory => 'Catégorie (facultative)';

  @override
  String get adminContentOrder => 'Ordre d’affichage';

  @override
  String get adminContentPublished => 'Publié';

  @override
  String get adminContentDraft => 'Brouillon';

  @override
  String get adminContentDeleteTitle => 'Supprimer cette page ?';

  @override
  String get adminContentDeleteBody =>
      'Elle ne sera plus visible par personne.';

  @override
  String get adminContentSaved => 'Page enregistrée.';

  @override
  String get adminContentEmpty => 'Aucune page dans cette famille.';

  @override
  String get adminContentHint =>
      'Textes légaux, FAQ, ressources et pages métiers';

  @override
  String get adminContentSectionIdentity => 'Identification';

  @override
  String get adminContentSectionText => 'Texte';

  @override
  String get adminContentSectionDisplay => 'Affichage';

  @override
  String get errorContentAlreadyExists =>
      'Une page existe déjà avec cette famille, cet identifiant et cette langue.';

  @override
  String get supportTitle => 'Support';

  @override
  String get supportMyTickets => 'Mes demandes';

  @override
  String get supportNew => 'Nouvelle demande';

  @override
  String get supportEmpty => 'Aucune demande pour l’instant.';

  @override
  String get supportEmptyHint =>
      'Consultez d’abord l’aide : la réponse s’y trouve peut-être.';

  @override
  String get supportContactTeam => 'Contacter l’équipe';

  @override
  String get supportOpenHelp => 'Voir l’aide';

  @override
  String get supportFieldCategory => 'Sujet';

  @override
  String get supportCategoryGeneral => 'Question générale';

  @override
  String get supportCategoryPayment => 'Paiement';

  @override
  String get supportCategoryAccount => 'Compte';

  @override
  String get supportCategoryTechnical => 'Problème technique';

  @override
  String get supportCategoryMediation => 'Médiation';

  @override
  String get supportFieldSubject => 'Objet';

  @override
  String get supportFieldBody => 'Votre message';

  @override
  String get supportSend => 'Envoyer';

  @override
  String get supportReplyLabel => 'Votre réponse';

  @override
  String get supportLinkedBooking => 'Liée à une réservation';

  @override
  String get supportOpenBooking => 'Voir la réservation';

  @override
  String get supportStatusOpen => 'En attente de l’équipe';

  @override
  String get supportStatusAnswered => 'L’équipe a répondu';

  @override
  String get supportStatusClosed => 'Fermée';

  @override
  String get supportClose => 'Fermer la demande';

  @override
  String get supportReopen => 'Rouvrir';

  @override
  String get supportCloseTitle => 'Fermer cette demande ?';

  @override
  String get supportCloseBody => 'Vous pourrez la rouvrir ensuite.';

  @override
  String get supportTeam => 'Équipe YouGC';

  @override
  String get supportYou => 'Vous';

  @override
  String get supportClosedNotice =>
      'Cette demande est fermée. Rouvrez-la pour continuer à écrire.';

  @override
  String get supportMediationTitle => 'Demander une médiation';

  @override
  String get supportMediationIntro =>
      'Un membre de l’équipe vous aide, avec l’autre partie, à trouver un accord avant d’ouvrir un litige. Aucun fonds n’est gelé ni déplacé.';

  @override
  String get supportMediationHint =>
      'Un désaccord ? Demandez l’aide de l’équipe avant d’ouvrir un litige.';

  @override
  String get supportRequester => 'Demandeur';

  @override
  String get supportNeedsBooking =>
      'Une médiation concerne une réservation : ouvrez-la depuis son détail.';

  @override
  String get adminSupportTitle => 'Support';

  @override
  String get adminSupportHint => 'Demandes des marques et des créateurs';

  @override
  String get adminSupportEmpty => 'Aucune demande dans cet état.';

  @override
  String get errorSupportTicketClosed => 'Cette demande est fermée.';

  @override
  String get errorSupportTicketLimit =>
      'Vous avez déjà 5 demandes ouvertes : attendez une réponse ou fermez-en une.';

  @override
  String get errorSupportTicketFull =>
      'Cette conversation est pleine : ouvrez une nouvelle demande.';

  @override
  String get errorMediationNeedsBooking =>
      'Une médiation concerne une réservation.';

  @override
  String get errorMediationAlreadyOpen =>
      'Une médiation est déjà ouverte pour cette réservation.';

  @override
  String get errorSupportForbidden =>
      'Cette action n’est pas disponible pour votre compte.';

  @override
  String get onboardingTitle => 'Pour bien démarrer';

  @override
  String onboardingProgress(int done, int total) {
    return '$done sur $total étapes faites';
  }

  @override
  String get onboardingStepDone => 'Fait';

  @override
  String get onboardingStepTodo => 'À faire';

  @override
  String get onboardingCreatorProfileTitle => 'Complétez votre profil';

  @override
  String get onboardingCreatorProfileHint =>
      'Une bio et votre ville rassurent les marques.';

  @override
  String get onboardingPortfolioTitle => 'Ajoutez votre portfolio';

  @override
  String get onboardingPortfolioHint => 'Montrez au moins un travail récent.';

  @override
  String get onboardingRatesTitle => 'Indiquez vos tarifs';

  @override
  String get onboardingRatesHint =>
      'Une fourchette aide les marques à vous trouver.';

  @override
  String get onboardingPayoutTitle => 'Configurez votre paiement';

  @override
  String get onboardingPayoutHint =>
      'Pour être payé à la fin de chaque mission.';

  @override
  String get onboardingVerifiedTitle => 'Profil validé par l’équipe';

  @override
  String get onboardingVerifiedHint =>
      'Nous vérifions votre profil et vous prévenons dès que c’est fait.';

  @override
  String get onboardingBrandProfileTitle => 'Présentez votre marque';

  @override
  String get onboardingBrandProfileHint =>
      'Votre secteur et une courte description.';

  @override
  String get onboardingFirstProjectTitle => 'Lancez votre premier projet';

  @override
  String get onboardingFirstProjectHint =>
      'Une production, une mission ou une campagne.';

  @override
  String get onboardingFirstPaymentTitle => 'Réglez en séquestre';

  @override
  String get onboardingFirstPaymentHint =>
      'Votre argent est protégé jusqu’à la livraison.';

  @override
  String get rewardsTitle => 'Offres et parrainage';

  @override
  String get rewardsIntro =>
      'Un code promo ou un parrainage réduit la commission de la plateforme sur vos prochains paiements. Un paiement déjà créé garde son taux.';

  @override
  String get rewardsAppliedLabel => 'Commission appliquée';

  @override
  String rewardsStandardCaption(String percent) {
    return 'Commission standard : $percent %';
  }

  @override
  String get rewardsPromoSection => 'Code promo';

  @override
  String get rewardsPromoField => 'Code promo';

  @override
  String get rewardsPromoAction => 'Activer le code';

  @override
  String get rewardsPromoDone => 'Code activé.';

  @override
  String get rewardsGrantsTitle => 'Mes remises';

  @override
  String get rewardsGrantsEmpty => 'Aucune remise pour le moment.';

  @override
  String get rewardsGrantPromo => 'Code promo';

  @override
  String get rewardsGrantReferral => 'Parrainage';

  @override
  String get rewardsGrantActive => 'En cours';

  @override
  String get rewardsGrantEnded => 'Terminée';

  @override
  String rewardsGrantPeriod(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String rewardsGrantRate(String percent) {
    return 'Commission à $percent %';
  }

  @override
  String get rewardsReferralTitle => 'Parrainage';

  @override
  String get rewardsReferralCode => 'Mon code de parrainage';

  @override
  String get rewardsReferralCopy => 'Copier le code';

  @override
  String get rewardsReferralCopied => 'Code copié.';

  @override
  String rewardsReferralStats(int referred, int rewarded) {
    return '$referred marques parrainées, $rewarded récompensées';
  }

  @override
  String rewardsReferralReward(String percent, int days) {
    return 'Récompense : commission à $percent % pendant $days jours pour vous et votre filleul, dès son premier paiement.';
  }

  @override
  String get rewardsReferralNoReward =>
      'Le parrainage n’offre pas de récompense pour le moment.';

  @override
  String get rewardsReferralApplyTitle => 'J’ai un code de parrain';

  @override
  String get rewardsReferralApplyField => 'Code du parrain';

  @override
  String get rewardsReferralApplyAction => 'Valider';

  @override
  String get rewardsReferralApplied => 'Parrain enregistré.';

  @override
  String get rewardsReferralAlready => 'Vous avez déjà un parrain.';

  @override
  String get adminPromoTitle => 'Codes promo';

  @override
  String get adminPromoHint => 'Remises de commission offertes aux marques';

  @override
  String get adminPromoNew => 'Nouveau code';

  @override
  String get adminPromoEdit => 'Modifier le code';

  @override
  String get adminPromoEmpty => 'Aucun code promo.';

  @override
  String get adminPromoSaved => 'Code enregistré.';

  @override
  String get adminPromoCode => 'Code';

  @override
  String get adminPromoCodeRule =>
      'Lettres, chiffres, tiret ou soulignement (3 à 40).';

  @override
  String get adminPromoName => 'Nom';

  @override
  String get adminPromoPercent => 'Commission appliquée (%)';

  @override
  String get adminPromoDays => 'Durée de la remise (jours)';

  @override
  String get adminPromoMax => 'Utilisations maximum';

  @override
  String get adminPromoFrom => 'Valable à partir du';

  @override
  String get adminPromoUntil => 'Valable jusqu’au';

  @override
  String get adminPromoActive => 'Actif';

  @override
  String get adminPromoInactive => 'Désactivé';

  @override
  String get adminPromoFrozenHint =>
      'Modifier un code ne change pas les remises déjà accordées.';

  @override
  String adminPromoUsed(int count) {
    return '$count utilisations';
  }

  @override
  String adminPromoUsedMax(int count, int max) {
    return '$count sur $max utilisations';
  }

  @override
  String adminPromoDuration(int days) {
    return '$days jours de remise';
  }

  @override
  String get adminPromoSectionIdentity => 'Code';

  @override
  String get adminPromoSectionOffer => 'Remise';

  @override
  String get adminPromoSectionLimits => 'Validité et plafond';

  @override
  String get adminPromoReferrals => 'Parrainages';

  @override
  String get adminReferralsTitle => 'Parrainages';

  @override
  String get adminReferralsEmpty => 'Aucun parrainage.';

  @override
  String adminReferralLine(String referrer, String referred) {
    return '$referrer a parrainé $referred';
  }

  @override
  String get adminReferralRewarded => 'Récompensé';

  @override
  String get adminReferralPending => 'En attente';

  @override
  String get adminSettingReferralDays =>
      'Parrainage : durée de la récompense en jours (0 = aucune récompense)';

  @override
  String get adminSettingReferralPercent =>
      'Parrainage : commission pendant la récompense (%)';

  @override
  String get errorPromoCodeNotFound => 'Ce code promo n’existe pas.';

  @override
  String get errorPromoCodeNotAvailable =>
      'Ce code n’est pas disponible actuellement.';

  @override
  String get errorPromoCodeUsed => 'Vous avez déjà utilisé ce code.';

  @override
  String get errorPromoCodeExhausted =>
      'Ce code a atteint son nombre maximum d’utilisations.';

  @override
  String get errorPromoCodeTaken => 'Ce code existe déjà.';

  @override
  String get errorPromoWindowInvalid =>
      'La date de fin doit suivre la date de début.';

  @override
  String get errorReferralCodeNotFound => 'Ce code de parrainage n’existe pas.';

  @override
  String get errorReferralOwnCode =>
      'Vous ne pouvez pas utiliser votre propre code.';

  @override
  String get errorReferralAlreadyApplied => 'Vous avez déjà un parrain.';

  @override
  String get errorReferralTooLate =>
      'Un code de parrainage se saisit avant le premier paiement.';

  @override
  String rewardsPercentValue(String percent) {
    return '$percent %';
  }

  @override
  String get adminUsersTitle => 'Comptes';

  @override
  String get adminUsersHint => 'Rechercher, suspendre ou réactiver un compte';

  @override
  String get adminUsersSearch => 'Rechercher (e-mail, nom, société)';

  @override
  String get adminUsersEmpty => 'Aucun compte ne correspond à cette recherche.';

  @override
  String get adminUsersFilterAll => 'Tous';

  @override
  String get adminUserStatusActive => 'Actif';

  @override
  String get adminUserStatusSuspended => 'Suspendu';

  @override
  String get adminUserStatusDeleted => 'Supprimé';

  @override
  String get adminUserEmailVerified => 'E-mail vérifié';

  @override
  String get adminUserEmailNotVerified => 'E-mail non vérifié';

  @override
  String adminUserLastLogin(String date) {
    return 'Dernière connexion : $date';
  }

  @override
  String get adminUserNeverLoggedIn => 'Jamais connecté';

  @override
  String get adminRoleSuper => 'Super administrateur';

  @override
  String get adminRoleSupport => 'Support';

  @override
  String get adminRoleFinance => 'Finance';

  @override
  String get adminRoleModeration => 'Modération';

  @override
  String get adminRoleSuperDesc =>
      'Tous les accès : réglages, catalogue, journal d’audit et gestion des administrateurs.';

  @override
  String get adminRoleSupportDesc =>
      'Consulte les comptes, répond au support et édite le contenu public.';

  @override
  String get adminRoleFinanceDesc =>
      'Paiements, retraits, factures, abonnements, codes promo et litiges.';

  @override
  String get adminRoleModerationDesc =>
      'Vérifie les créateurs, traite les signalements, suspend des comptes et suit les litiges.';

  @override
  String adminMoreRole(String role) {
    return 'Votre rôle : $role';
  }

  @override
  String get adminUserDetailTitle => 'Compte';

  @override
  String get adminUserFieldEmail => 'E-mail';

  @override
  String get adminUserFieldType => 'Type de compte';

  @override
  String get adminUserFieldName => 'Nom';

  @override
  String get adminUserFieldPhone => 'Téléphone';

  @override
  String get adminUserFieldCreated => 'Inscription';

  @override
  String get adminUserFieldLastLogin => 'Dernière connexion';

  @override
  String get adminUserFieldVerification => 'Vérification du profil créateur';

  @override
  String get adminUserFieldRole => 'Rôle d’administration';

  @override
  String get adminUserSuspend => 'Suspendre';

  @override
  String get adminUserSuspendTitle => 'Suspendre ce compte ?';

  @override
  String get adminUserSuspendBody =>
      'La personne est déconnectée tout de suite et ne peut plus se connecter. Ses données et ses engagements en cours sont conservés ; le motif est enregistré dans l’historique et le journal d’audit.';

  @override
  String get adminUserSuspendReason => 'Motif (obligatoire)';

  @override
  String get adminUserReactivate => 'Réactiver';

  @override
  String get adminUserReactivateTitle => 'Réactiver ce compte ?';

  @override
  String get adminUserReactivateBody =>
      'La personne pourra de nouveau se connecter.';

  @override
  String get adminUserReactivateReason => 'Note (facultative)';

  @override
  String get adminUserHistory => 'Historique des changements d’état';

  @override
  String get adminUserHistoryEmpty => 'Aucun changement d’état.';

  @override
  String adminUserHistoryLine(String from, String to) {
    return '$from → $to';
  }

  @override
  String adminUserHistoryBy(String actor, String date) {
    return 'Par $actor le $date';
  }

  @override
  String get adminUserUpdated => 'Compte mis à jour.';

  @override
  String get adminUserChangeRole => 'Changer le rôle';

  @override
  String get adminUserChangeRoleTitle => 'Rôle d’administration';

  @override
  String get adminUserOpenCreators => 'Vérification des créateurs';

  @override
  String get adminTeamHint => 'Créer des administrateurs et régler leurs accès';

  @override
  String get adminTeamEmpty => 'Aucun administrateur.';

  @override
  String get adminTeamNew => 'Nouvel administrateur';

  @override
  String get adminTeamSectionAccess => 'Accès';

  @override
  String get adminTeamPasswordHint =>
      'Mot de passe provisoire à transmettre de façon sûre ; la personne peut le changer ensuite.';

  @override
  String adminBatchSelected(int count) {
    return 'Sélection : $count';
  }

  @override
  String get adminBatchSelectAll => 'Tout sélectionner';

  @override
  String get adminBatchClear => 'Tout désélectionner';

  @override
  String adminBatchSelectOne(String name) {
    return 'Sélectionner $name';
  }

  @override
  String get adminBatchApprove => 'Valider la sélection';

  @override
  String get adminBatchReject => 'Refuser la sélection';

  @override
  String adminBatchApproveTitle(int count) {
    return 'Valider $count créateur(s) ?';
  }

  @override
  String adminBatchRejectTitle(int count) {
    return 'Refuser $count créateur(s) ?';
  }

  @override
  String get adminBatchBody =>
      'Chaque profil est traité séparément : un refus du serveur n’empêche pas les autres. Les décisions sont enregistrées dans le journal d’audit.';

  @override
  String get adminBatchResultTitle => 'Résultat du lot';

  @override
  String adminBatchResultSummary(int ok, int failed) {
    return '$ok traité(s), $failed en échec';
  }

  @override
  String adminBatchResultFailureLine(String name, String reason) {
    return '$name : $reason';
  }

  @override
  String get errorAdminScopeForbidden =>
      'Votre rôle d’administrateur ne couvre pas cette rubrique.';

  @override
  String get errorAdminTargetForbidden =>
      'Seul un super administrateur peut gérer un autre administrateur.';

  @override
  String get errorCannotSuspendSelf =>
      'Vous ne pouvez pas suspendre votre propre compte.';

  @override
  String get errorCannotChangeOwnRole =>
      'Vous ne pouvez pas changer votre propre rôle.';

  @override
  String get errorNotAnAdministrator =>
      'Seuls les comptes administrateurs ont un rôle d’administration.';

  @override
  String get errorLastSuperAdmin =>
      'Il doit rester au moins un super administrateur actif.';

  @override
  String get errorUserAlreadySuspended => 'Ce compte est déjà suspendu.';

  @override
  String get errorUserNotSuspended => 'Ce compte n’est pas suspendu.';

  @override
  String get errorUserDeleted =>
      'Ce compte est supprimé : il ne peut plus être modifié.';

  @override
  String get errorUserNotActive => 'Le compte doit être actif.';

  @override
  String get adminCatalogTypesTitle => 'Types de production';

  @override
  String get adminCatalogTypesHint =>
      'Créer, modifier ou désactiver les types proposés aux marques';

  @override
  String get adminCatalogSizesTitle => 'Tailles de campagne';

  @override
  String get adminCatalogSizesHint =>
      'Budgets, volumes et équipes de départ des tailles S, M et L';

  @override
  String get adminCatalogCodeNote =>
      'Les métiers, les catégories, les paliers de budget et les tailles S, M et L sont fixés par l’application : en ajouter demande une mise à jour du code et de la base de données.';

  @override
  String get adminCatalogRatesSection => 'Fourchettes de tarifs';

  @override
  String get adminTypeNew => 'Nouveau type';

  @override
  String get adminTypeEdit => 'Modifier le type';

  @override
  String get adminTypeEmpty => 'Aucun type de production.';

  @override
  String get adminTypeName => 'Nom';

  @override
  String get adminTypeCategory => 'Catégorie';

  @override
  String get adminTypeComplexity => 'Complexité';

  @override
  String get adminTypeDescription => 'Description';

  @override
  String get adminTypeActive => 'Proposé aux marques';

  @override
  String get adminTypeInactive => 'Désactivé';

  @override
  String get adminTypeCampaign => 'Campagne';

  @override
  String get adminTypeSectionIdentity => 'Identité';

  @override
  String get adminTypeSectionBooking => 'Modes de réservation';

  @override
  String get adminTypeBookingHint =>
      'Une production de campagne se réserve par propositions (jamais en constitution libre).';

  @override
  String get adminTypeSectionRoles => 'Équipe par défaut';

  @override
  String get adminTypeRoleRequired => 'Obligatoire';

  @override
  String get adminTypeRoleQuantity => 'Quantité';

  @override
  String get adminTypeAddRole => 'Ajouter un métier';

  @override
  String get adminTypeRemoveRole => 'Retirer ce métier';

  @override
  String get adminTypeRolesNeedRequired =>
      'Au moins un métier doit être obligatoire.';

  @override
  String get adminTypeModesNeeded =>
      'Choisissez au moins un mode de réservation.';

  @override
  String get adminTypeRolesNeeded => 'Ajoutez au moins un métier.';

  @override
  String get adminTypeSaved => 'Type enregistré.';

  @override
  String adminTypeSummary(int modes, int roles) {
    return '$modes mode(s), $roles métier(s)';
  }

  @override
  String adminSizeLine(String size) {
    return 'Taille $size';
  }

  @override
  String adminSizeEdit(String size) {
    return 'Modifier la taille $size';
  }

  @override
  String adminSizePhotos(int min, int max) {
    return 'Photos : $min à $max';
  }

  @override
  String adminSizeVideos(int min, int max) {
    return 'Vidéos : $min à $max';
  }

  @override
  String get adminSizeSectionBudget => 'Budget';

  @override
  String get adminSizeSectionVolumes => 'Livrables';

  @override
  String get adminSizeSectionTeam => 'Équipe de départ';

  @override
  String get adminSizeMinBudget => 'Budget minimal';

  @override
  String get adminSizeMaxBudget => 'Budget maximal';

  @override
  String get adminSizeMinPhotos => 'Photos au minimum';

  @override
  String get adminSizeMaxPhotos => 'Photos au maximum';

  @override
  String get adminSizeMinVideos => 'Vidéos au minimum';

  @override
  String get adminSizeMaxVideos => 'Vidéos au maximum';

  @override
  String get adminSizeCurrency => 'Devise';

  @override
  String get adminSizeSaved => 'Taille enregistrée.';

  @override
  String get adminSizeInvalid => 'Un minimum ne peut pas dépasser son maximum.';

  @override
  String get adminSettingsCurrent => 'Valeurs actuelles';

  @override
  String get adminSettingsCurrentHint =>
      'Touchez un paramètre pour le modifier.';

  @override
  String get adminSettingsEmpty => 'Aucun paramètre.';

  @override
  String get errorProductionTypeNameTaken =>
      'Un type de production porte déjà ce nom.';

  @override
  String get errorProductionTypeCampaignFixed =>
      'Un type ne peut pas devenir une campagne, ni cesser d’en être une.';

  @override
  String get errorProductionTypeCampaignMode =>
      'Une production de campagne se réserve par propositions, jamais en constitution libre.';

  @override
  String get errorProductionTypeNeedsRequiredRole =>
      'Au moins un métier doit être obligatoire.';

  @override
  String get errorDuplicateRole => 'Un métier apparaît deux fois.';

  @override
  String get errorCampaignSizeRangeInvalid =>
      'Un minimum ne peut pas dépasser son maximum.';

  @override
  String get errorCampaignSizeOverlap =>
      'Cette plage de budget chevauche une autre taille de campagne.';

  @override
  String get perfTitle => 'Performance';

  @override
  String get perfBrandIntro =>
      'Vos dépenses, vos avis et vos campagnes UGC côte à côte. Tous les chiffres viennent du serveur.';

  @override
  String get perfCreatorIntro =>
      'Vos missions, vos gains nets et les résultats de vos contenus. Tous les chiffres viennent du serveur.';

  @override
  String get perfOverview => 'Vue d’ensemble';

  @override
  String get perfBookings => 'Réservations';

  @override
  String get perfBookingsActive => 'En cours';

  @override
  String get perfBookingsCompleted => 'Terminées';

  @override
  String get perfBookingsCancelled => 'Annulées';

  @override
  String get perfBookingsDisputed => 'En litige';

  @override
  String get perfSpend => 'Argent engagé';

  @override
  String get perfSpendHint =>
      'Paiements encaissés (réservations et campagnes), hors remboursements.';

  @override
  String get perfNet => 'Net versé';

  @override
  String get perfNetHint => 'Après commission et retenue à la source.';

  @override
  String get perfRating => 'Note moyenne';

  @override
  String perfRatingCount(int count) {
    return 'Avis reçus : $count';
  }

  @override
  String get perfNoRating => 'Pas encore d’avis';

  @override
  String get perfMonthly => '12 derniers mois';

  @override
  String get perfMonthlyEmpty => 'Aucun mouvement sur les 12 derniers mois.';

  @override
  String perfMonthCount(int count) {
    return '$count opération(s)';
  }

  @override
  String get perfCampaigns => 'Comparer mes campagnes UGC';

  @override
  String get perfCampaignsEmpty => 'Aucune campagne UGC pour l’instant.';

  @override
  String get perfCampaignsHint =>
      'Les plus récentes d’abord. ROI, CPM et engagement sont ceux de l’écran de statistiques de chaque campagne.';

  @override
  String get perfAverageRoi => 'ROI moyen mesuré';

  @override
  String get perfUgcCampaigns => 'Campagnes UGC';

  @override
  String get perfViews => 'Vues';

  @override
  String get perfEngagement => 'Engagement';

  @override
  String get perfCpm => 'CPM';

  @override
  String get perfRoi => 'ROI estimé';

  @override
  String get perfMeasuredSpend => 'Dépense mesurée';

  @override
  String get perfBudget => 'Budget';

  @override
  String perfReporting(int reporting, int total) {
    return 'Contenus mesurés : $reporting sur $total';
  }

  @override
  String get perfNotMeasured => 'Pas encore de mesure';

  @override
  String get perfUgcDone => 'Campagnes livrées';

  @override
  String get perfUgcViews => 'Vues de mes contenus';

  @override
  String get perfUgcEngagement => 'Engagement moyen';

  @override
  String get perfCreatorContent => 'Résultats de mes contenus';

  @override
  String get bhTodoTitle => 'À faire aujourd’hui';

  @override
  String get bhTodoDone => 'Rien n’attend votre décision. Beau travail !';

  @override
  String bhTodoDeliveries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livraisons à valider',
      one: '1 livraison à valider',
    );
    return '$_temp0';
  }

  @override
  String bhTodoContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contenus de campagne à relire',
      one: '1 contenu de campagne à relire',
    );
    return '$_temp0';
  }

  @override
  String bhTodoApplications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count candidatures à examiner',
      one: '1 candidature à examiner',
    );
    return '$_temp0';
  }

  @override
  String bhTodoQuotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devis reçus à décider',
      one: '1 devis reçu à décider',
    );
    return '$_temp0';
  }

  @override
  String bhTodoToPay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réservations à payer',
      one: '1 réservation à payer',
    );
    return '$_temp0';
  }

  @override
  String bhTodoContracts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contrats à signer',
      one: '1 contrat à signer',
    );
    return '$_temp0';
  }

  @override
  String bhTodoMeetings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rendez-vous dans les 24 h',
      one: '1 rendez-vous dans les 24 h',
    );
    return '$_temp0';
  }

  @override
  String get bhNextTitle => 'Prochaine échéance';

  @override
  String get bhNextMeeting => 'Rendez-vous';

  @override
  String get bhNextMilestone => 'Jalon';

  @override
  String get bhNextTask => 'Tâche';

  @override
  String get bhNextShoot => 'Tournage';

  @override
  String get bhNextToday => 'Aujourd’hui';

  @override
  String get bhNextTomorrow => 'Demain';

  @override
  String bhNextInDays(int count) {
    return 'Dans $count jours';
  }

  @override
  String bhNextInHours(int count) {
    return 'Dans $count h';
  }

  @override
  String get bhNextNow => 'Maintenant';

  @override
  String get bhFiguresTitle => 'Votre activité';

  @override
  String get bhFiguresInProgress => 'Productions en cours';

  @override
  String get bhFiguresSpent => 'Argent engagé';

  @override
  String get bhFiguresRating => 'Note moyenne';

  @override
  String get bhFiguresNoRating => 'Pas encore noté';

  @override
  String get bhRecoTitle => 'Créateurs pour vous';

  @override
  String get bhRecoFavorite => 'Ajouter aux favoris';

  @override
  String get bhRecoUnfavorite => 'Retirer des favoris';

  @override
  String get bhResumeTitle => 'Reprendre où vous étiez';

  @override
  String get bhResumeDraft => 'Brief commencé';

  @override
  String get bhResumeProfiles => 'Derniers profils consultés';

  @override
  String get bhQuickHint => 'Ouvre un brief avec le bon type déjà choisi.';

  @override
  String get bhLiveTitle => 'Campagne en cours';

  @override
  String bhLiveProgress(int delivered, int expected) {
    return '$delivered contenus livrés sur $expected';
  }

  @override
  String get bhLiveViews => 'Vues cumulées';

  @override
  String get bhLiveRoi => 'ROI mesuré';

  @override
  String get bhLiveNoMeasure => 'Pas encore de mesure';

  @override
  String bhLiveBudget(int percent) {
    return '$percent % du budget engagé';
  }

  @override
  String bhLiveBudgetAlert(int percent) {
    return 'Attention : $percent % du budget est déjà engagé.';
  }

  @override
  String get bhBestTitle => 'Meilleur contenu du moment';

  @override
  String bhBestBy(String name) {
    return 'Par $name';
  }

  @override
  String bhBestViews(String views) {
    return '$views vues';
  }

  @override
  String get bhEscrowTitle => 'Vos fonds sont en séquestre';

  @override
  String bhEscrowBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Protégés dans $count paiements : les créateurs ne sont payés qu’après votre validation.',
      one: 'Protégés dans 1 paiement : les créateurs ne sont payés qu’après votre validation.',
    );
    return '$_temp0';
  }

  @override
  String get bhOfferTitle => 'Offre du moment';

  @override
  String bhOfferPlan(String name) {
    return 'Formule $name';
  }

  @override
  String get bhOfferNoPlan => 'Aucune formule active';

  @override
  String get bhOfferHint =>
      'Une formule, un code promo ou le parrainage peuvent réduire votre commission.';

  @override
  String get chEarningsTitle => 'Mes gains';

  @override
  String get chEarningsMonth => 'Gain net du mois';

  @override
  String get chEarningsWallet => 'Solde du portefeuille';

  @override
  String get chEarningsEscrow => 'En séquestre, à libérer';

  @override
  String get chEarningsEscrowHint => 'Libéré après la validation de la marque.';

  @override
  String get chEarningsChart => '6 derniers mois';

  @override
  String get chEarningsNone =>
      'Pas encore de gains. Vos premiers apparaîtront ici.';

  @override
  String chEarningsBar(String month, String amount) {
    return '$month : $amount';
  }

  @override
  String get chTasksTitle => 'À traiter';

  @override
  String get chTasksDone => 'Rien d’urgent pour le moment.';

  @override
  String get chDueToday => 'Livraison aujourd’hui';

  @override
  String get chDueTomorrow => 'Livraison demain';

  @override
  String chDueIn(int count) {
    return 'Livraison dans $count jours';
  }

  @override
  String chOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En retard de $count jours',
      one: 'En retard d’1 jour',
    );
    return '$_temp0';
  }

  @override
  String chRespondBy(String when) {
    return 'Répondez avant $when';
  }

  @override
  String get chJobsTitle => 'Missions pour votre métier';

  @override
  String chJobDeadline(String date) {
    return 'Avant le $date';
  }

  @override
  String get chJobNoDeadline => 'Sans date limite';

  @override
  String get chProfileTitle => 'Votre réputation';

  @override
  String chProfileComplete(int percent) {
    return 'Profil complété à $percent %';
  }

  @override
  String get chProfileFinish => 'Compléter mon profil';

  @override
  String chProfileSuccess(int percent) {
    return 'Taux de réussite : $percent %';
  }

  @override
  String chProfileResponse(int hours) {
    return 'Répond en $hours h en moyenne';
  }

  @override
  String get chProfileNoStats =>
      'Vos statistiques apparaîtront après vos premières missions.';

  @override
  String chViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count marques ont consulté votre profil cette semaine',
      one: '1 marque a consulté votre profil cette semaine',
    );
    return '$_temp0';
  }

  @override
  String get chLastReview => 'Dernier avis reçu';

  @override
  String get chPortfolioTitle => 'Votre portfolio';

  @override
  String get chPortfolioAdd => 'Ajouter un projet';

  @override
  String get chPortfolioEmpty =>
      'Montrez votre travail aux marques : ajoutez votre premier projet.';

  @override
  String get chAgendaTitle => 'Votre semaine';

  @override
  String get chAgendaNext => 'Prochain rendez-vous';

  @override
  String chAgendaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements cette semaine',
      one: '1 événement cette semaine',
    );
    return '$_temp0';
  }

  @override
  String get chAgendaEmpty => 'Rien de prévu cette semaine.';

  @override
  String get chAdviceTitle => 'Conseil du jour';

  @override
  String get chTimelineTitle => 'Votre parcours';

  @override
  String get chStepRegistered => 'Inscrit';

  @override
  String get chStepProfile => 'Profil';

  @override
  String get chStepReview => 'Validation par l’équipe';

  @override
  String get chStepMissions => 'Premières missions';

  @override
  String get chStepDone => 'Étape terminée';

  @override
  String get chStepCurrent => 'Étape en cours';

  @override
  String get chStepTodo => 'À venir';

  @override
  String chEstimate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Délai habituel de validation : environ $count jours',
      one: 'Délai habituel de validation : environ 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get ahAlertsTitle => 'À surveiller';

  @override
  String get ahAlertsAllClear => 'Aucune alerte pour le moment.';

  @override
  String get ahAlertWithdrawals => 'Retraits en attente';

  @override
  String get ahAlertDisputes => 'Litiges ouverts depuis plus de 48 h';

  @override
  String get ahAlertScanStuck =>
      'Fichiers en attente d’analyse depuis plus de 10 min';

  @override
  String get ahAlertScanError => 'Fichiers en erreur d’analyse';

  @override
  String get ahAlertLedger => 'Paiements au grand livre déséquilibré';

  @override
  String get ahFinanceTitle => 'Finance';

  @override
  String get ahFinanceEscrow => 'En séquestre';

  @override
  String get ahFinanceWithdrawals => 'Retraits à payer';

  @override
  String get ahFinanceWithdrawalsTotal => 'Total à virer';

  @override
  String get ahFinanceDocuments => 'Documents émis ce mois-ci';

  @override
  String get ahDocInvoices => 'Factures de commission';

  @override
  String get ahDocStatements => 'Relevés de versement';

  @override
  String get ahDocCertificates => 'Certificats de retenue';

  @override
  String get ahFinanceRefunds => 'Remboursements (30 jours)';

  @override
  String ahFinanceRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count remboursements',
      one: '1 remboursement',
      zero: 'Aucun remboursement',
    );
    return '$_temp0';
  }

  @override
  String get ahReconTitle => 'Rapprochement';

  @override
  String get ahReconIntro =>
      'Contrôles internes du grand livre, du séquestre et des retraits. Ils ne comparent pas la plateforme à son prestataire de paiement.';

  @override
  String get ahReconOk => 'Tout concorde';

  @override
  String get ahReconIssue => 'À vérifier';

  @override
  String get ahCheckLedger => 'Grand livre équilibré pour chaque paiement';

  @override
  String get ahCheckEscrow => 'Séquestre du grand livre = parts en attente';

  @override
  String get ahCheckWithdrawals =>
      'Chaque retrait a retenu son montant au portefeuille';

  @override
  String ahCheckCount(int count) {
    return '$count en écart';
  }

  @override
  String ahCheckGap(String amount) {
    return 'Écart : $amount';
  }

  @override
  String get ahModerationTitle => 'Modération';

  @override
  String get ahModPending => 'Créateurs en attente';

  @override
  String get ahModBatch => 'Vérifier par lot';

  @override
  String get ahModReports => 'Signalements ouverts';

  @override
  String get ahModSuspended => 'Comptes suspendus (7 jours)';

  @override
  String get ahModDisputes => 'Litiges ouverts';

  @override
  String get ahSupportTitle => 'Support';

  @override
  String get ahSupWaiting => 'Tickets sans réponse';

  @override
  String get ahSupMediations => 'Médiations ouvertes';

  @override
  String get ahSupAverage => 'Première réponse en moyenne';

  @override
  String ahSupAverageValue(String hours) {
    return '$hours h';
  }

  @override
  String ahSupSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sur $count tickets des 30 derniers jours',
      one: 'sur 1 ticket des 30 derniers jours',
    );
    return '$_temp0';
  }

  @override
  String get ahSupNone => 'Pas encore de réponse à mesurer.';

  @override
  String get ahGrowthTitle => 'Croissance (30 jours)';

  @override
  String get ahGrowthSignups => 'Inscriptions';

  @override
  String ahGrowthSignupsTotals(int brands, int creators) {
    return '$brands marques · $creators créateurs';
  }

  @override
  String ahGrowthVolume(String currency) {
    return 'Volume de paiements ($currency)';
  }

  @override
  String ahGrowthPeak(String amount) {
    return 'Pic : $amount';
  }

  @override
  String ahGrowthToday(String amount) {
    return 'Aujourd’hui : $amount';
  }

  @override
  String get ahGrowthNoVolume => 'Aucun paiement encaissé sur 30 jours.';

  @override
  String get ahTopBrands => 'Top marques';

  @override
  String get ahTopCreators => 'Top créateurs';

  @override
  String ahTopBrandRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paiements',
      one: '1 paiement',
    );
    return '$_temp0';
  }

  @override
  String ahTopCreatorRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parts libérées',
      one: '1 part libérée',
    );
    return '$_temp0';
  }

  @override
  String get ahTopEmpty => 'Pas encore d’activité sur 30 jours.';

  @override
  String get ldHeroTitle => 'Trouvez le bon créateur en 24 h';

  @override
  String get ldHeroSubtitle =>
      'Photographes, vidéastes, créateurs de contenu et consultants vérifiés. Votre paiement reste en séquestre jusqu’à la livraison validée.';

  @override
  String get ldImBrand => 'Je suis une marque';

  @override
  String get ldImCreator => 'Je suis un créateur';

  @override
  String get ldTrustTitle => 'La confiance, en chiffres';

  @override
  String ldTrustCreators(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'créateurs vérifiés',
      one: 'créateur vérifié',
    );
    return '$_temp0';
  }

  @override
  String ldTrustProjects(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'projets livrés',
      one: 'projet livré',
    );
    return '$_temp0';
  }

  @override
  String get ldTrustFunds => 'passés par le séquestre';

  @override
  String get ldStep1Title => 'Décrivez votre besoin';

  @override
  String get ldStep1Body =>
      'Type de production, budget, dates : quelques questions, et des créateurs adaptés vous sont proposés dès l’envoi.';

  @override
  String get ldStep2Title => 'Choisissez votre équipe';

  @override
  String get ldStep2Body =>
      'Comparez portfolios, tarifs et avis, puis réservez les créateurs qui vous correspondent.';

  @override
  String get ldStep3Title => 'Payez en sécurité, recevez vos fichiers';

  @override
  String get ldStep3Body =>
      'Votre argent reste en séquestre : il n’est libéré au créateur qu’une fois la livraison approuvée.';

  @override
  String get ldTestimonialsTitle => 'Ils nous font confiance';

  @override
  String get ldKindBrand => 'Marque';

  @override
  String get ldKindCreator => 'Créateur';

  @override
  String get ldFaqAll => 'Toute l’aide';

  @override
  String get ldFinalTitle => 'Prêt à lancer votre premier projet ?';

  @override
  String get ldFinalBody =>
      'Créez un compte gratuitement : vous ne payez que lorsque vous réservez.';

  @override
  String get ldAdminTitle => 'Témoignages';

  @override
  String get ldAdminHint => 'Citations et photos de l’accueil public';

  @override
  String get ldAdminNew => 'Nouveau témoignage';

  @override
  String get ldAdminEdit => 'Modifier le témoignage';

  @override
  String get ldAdminEmpty =>
      'Aucun témoignage. Ajoutez-en un avec l’accord de la personne.';

  @override
  String get ldAdminDeleteTitle => 'Supprimer ce témoignage ?';

  @override
  String get ldAdminDeleteBody => 'Il disparaîtra de l’accueil public.';

  @override
  String get ldAdminSaved => 'Témoignage enregistré.';

  @override
  String get ldAdminSectionPerson => 'Personne';

  @override
  String get ldAdminSectionQuote => 'Citation';

  @override
  String get ldAdminKind => 'Qui témoigne';

  @override
  String get ldAdminAuthor => 'Nom affiché';

  @override
  String get ldAdminLabel => 'Fonction ou entreprise (facultatif)';

  @override
  String get ldAdminQuote => 'Citation';

  @override
  String get ldAdminPhoto => 'Lien de la photo (facultatif)';

  @override
  String get ldAdminPhotoHelp =>
      'Lien https d’une photo dont vous avez le droit de vous servir. Aucun fichier n’est envoyé.';

  @override
  String get ldAdminPhotoInvalid => 'Le lien doit commencer par https://';

  @override
  String get ldAdminConsent =>
      'J’ai l’accord de la personne pour publier sa citation et sa photo';

  @override
  String get ldAdminConsentHelp => 'Obligatoire pour publier.';

  @override
  String get ldAdminPublished => 'Publié sur l’accueil';

  @override
  String get ldAdminNoConsent => 'Sans accord';

  @override
  String get errTestimonialConsent =>
      'Confirmez l’accord de la personne avant de publier ce témoignage.';

  @override
  String get errTestimonialPhoto => 'La photo doit être un lien https.';
}
