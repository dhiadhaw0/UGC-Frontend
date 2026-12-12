/// Problème détecté sur un champ. La présentation le traduit en message
/// (`fieldIssueMessage`) : le domaine ne contient aucun texte.
enum FieldIssue {
  required,
  emailInvalid,
  passwordRule,
  passwordMismatch,
  phoneInvalid,
  tooLong,
  numberInvalid,
  rateOrder,
  urlInvalid,
  countryInvalid,
  currencyInvalid,
  usernameInvalid,
  experienceInvalid,
}

/// Règles de saisie, identiques à celles du backend (`AuthDtos`).
abstract final class FormValidators {
  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  /// 8 à 72 caractères, au moins une lettre et un chiffre.
  static final RegExp _password = RegExp(r'^(?=.*[A-Za-z])(?=.*\d).{8,72}$');

  static final RegExp _phone = RegExp(r'^[+0-9 ().-]*$');

  static FieldIssue? requiredText(String? value, {int maxLength = 200}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return FieldIssue.required;
    if (text.length > maxLength) return FieldIssue.tooLong;
    return null;
  }

  static FieldIssue? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return FieldIssue.required;
    if (text.length > 320 || !_email.hasMatch(text)) {
      return FieldIssue.emailInvalid;
    }
    return null;
  }

  /// Mot de passe d'un **nouveau** compte ou d'une réinitialisation.
  static FieldIssue? newPassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return FieldIssue.required;
    if (!_password.hasMatch(text)) return FieldIssue.passwordRule;
    return null;
  }

  /// Mot de passe de connexion : seulement non vide (un ancien mot de passe
  /// peut ne pas respecter la règle actuelle).
  static FieldIssue? existingPassword(String? value) =>
      (value ?? '').isEmpty ? FieldIssue.required : null;

  static FieldIssue? confirmation(String? value, String password) {
    if ((value ?? '').isEmpty) return FieldIssue.required;
    return value == password ? null : FieldIssue.passwordMismatch;
  }

  /// Champ facultatif : vide accepté.
  static FieldIssue? optionalPhone(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    if (text.length > 30 || !_phone.hasMatch(text)) {
      return FieldIssue.phoneInvalid;
    }
    return null;
  }

  static FieldIssue? optionalText(String? value, {int maxLength = 100}) {
    final text = value?.trim() ?? '';
    return text.length > maxLength ? FieldIssue.tooLong : null;
  }

  // ------------------------------------------------------------ profils (F2)

  static final RegExp _url = RegExp(r'^https?://\S+$');
  static final RegExp _money = RegExp(r'^\d{1,10}([.,]\d{1,3})?$');
  static final RegExp _country = RegExp(r'^[A-Za-z]{2}$');

  /// Devises acceptées par le serveur : dinar tunisien et euro.
  static final RegExp _currency = RegExp(r'^(TND|EUR)$', caseSensitive: false);
  static final RegExp _username = RegExp(r'^[A-Za-z0-9_.]{3,30}$');

  /// Adresse web facultative (http ou https).
  static FieldIssue? optionalUrl(String? value, {int maxLength = 500}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    if (text.length > maxLength) return FieldIssue.tooLong;
    return _url.hasMatch(text) ? null : FieldIssue.urlInvalid;
  }

  /// Montant facultatif : positif ou nul, 3 décimales au plus (le serveur vérifie celles de la devise) (virgule ou
  /// point). Voir [parseMoney].
  static FieldIssue? optionalMoney(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    return _money.hasMatch(text) ? null : FieldIssue.numberInvalid;
  }

  /// Lit un montant saisi (`12,5` ou `12.50`) ; `null` si vide ou invalide.
  static num? parseMoney(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty || !_money.hasMatch(text)) return null;
    return num.tryParse(text.replaceAll(',', '.'));
  }

  /// Le minimum ne doit pas dépasser le maximum (si les deux sont saisis).
  static FieldIssue? rateOrder(String? min, String? max) {
    final low = parseMoney(min);
    final high = parseMoney(max);
    if (low != null && high != null && low > high) return FieldIssue.rateOrder;
    return null;
  }

  static FieldIssue? optionalCountry(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    return _country.hasMatch(text) ? null : FieldIssue.countryInvalid;
  }

  static FieldIssue? optionalCurrency(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    return _currency.hasMatch(text) ? null : FieldIssue.currencyInvalid;
  }

  static FieldIssue? username(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return FieldIssue.required;
    return _username.hasMatch(text) ? null : FieldIssue.usernameInvalid;
  }

  /// Montant obligatoire, de 0,01 à 9 999 999,99 (bornes du backend).
  static FieldIssue? requiredMoney(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return FieldIssue.required;
    final amount = parseMoney(text);
    if (amount == null || amount < 0.01 || amount > 9999999.99) {
      return FieldIssue.numberInvalid;
    }
    return null;
  }

  static final RegExp _percent = RegExp(r'^\d{1,3}([.,]\d{1,2})?$');

  /// Lit un pourcentage saisi (`5`, `12,5`) ; `null` si vide, invalide ou hors de 0–100.
  static num? parsePercent(String? value) {
    final text = value?.trim() ?? '';
    if (!_percent.hasMatch(text)) return null;
    final percent = num.tryParse(text.replaceAll(',', '.'));
    return percent != null && percent >= 0 && percent <= 100 ? percent : null;
  }

  /// Pourcentage obligatoire de 0 à 100 (deux décimales au plus).
  static FieldIssue? requiredPercent(String? value) {
    if ((value?.trim() ?? '').isEmpty) return FieldIssue.required;
    return parsePercent(value) == null ? FieldIssue.numberInvalid : null;
  }

  /// Montant facultatif, de 0,01 à 9 999 999,99 quand il est saisi.
  static FieldIssue? optionalPositiveMoney(String? value) =>
      (value?.trim() ?? '').isEmpty ? null : requiredMoney(value);

  /// Nombre entier obligatoire compris entre [min] et [max].
  static FieldIssue? requiredInt(String? value, {int min = 1, int max = 365}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return FieldIssue.required;
    final n = int.tryParse(text);
    return n != null && n >= min && n <= max ? null : FieldIssue.numberInvalid;
  }

  /// Entier facultatif compris entre [min] et [max] quand il est saisi.
  static FieldIssue? optionalInt(String? value, {int min = 1, int max = 365}) =>
      (value?.trim() ?? '').isEmpty
      ? null
      : requiredInt(value, min: min, max: max);

  /// Années d'expérience facultatives, entre 0 et 80.
  static FieldIssue? optionalExperience(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    final years = int.tryParse(text);
    return years != null && years >= 0 && years <= 80
        ? null
        : FieldIssue.experienceInvalid;
  }
}
