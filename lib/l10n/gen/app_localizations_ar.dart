// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'YouGC';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonLoading => 'جارٍ التحميل';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonShowPassword => 'إظهار كلمة المرور';

  @override
  String get commonHidePassword => 'إخفاء كلمة المرور';

  @override
  String get errorTitle => 'حدث خطأ';

  @override
  String get errorGenericMessage =>
      'تعذّر تحميل البيانات. تحقّق من اتصالك ثم أعد المحاولة.';

  @override
  String get errorNetwork =>
      'لا يوجد اتصال بالخادم. تحقّق من الشبكة ثم أعد المحاولة.';

  @override
  String get errorTimeout =>
      'يستغرق الخادم وقتًا طويلًا للرد. أعد المحاولة بعد قليل.';

  @override
  String get errorServer => 'الخدمة غير متاحة مؤقتًا. أعد المحاولة لاحقًا.';

  @override
  String get errorUnexpected => 'حدث خطأ غير متوقع. أعد المحاولة.';

  @override
  String get errorRateLimited =>
      'محاولات كثيرة. انتظر قليلًا قبل إعادة المحاولة.';

  @override
  String get errorForbidden => 'ليس لديك صلاحية تنفيذ هذا الإجراء.';

  @override
  String get errorNotFound => 'العنصر غير موجود.';

  @override
  String get errorConflict =>
      'لم يعد هذا الإجراء ممكنًا في الحالة الحالية. حدّث الصفحة ثم أعد المحاولة.';

  @override
  String get errorValidation => 'بعض الحقول غير صالحة. صحّحها ثم أعد المحاولة.';

  @override
  String get errorSessionExpired => 'انتهت جلستك. سجّل الدخول من جديد.';

  @override
  String get authInvalidCredentials =>
      'عنوان البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get authEmailNotVerified => 'لم يتم التحقق من بريدك الإلكتروني بعد.';

  @override
  String get authAccountLocked =>
      'تم قفل الحساب بعد محاولات فاشلة كثيرة. أعد المحاولة بعد بضع دقائق.';

  @override
  String get authAccountInactive => 'هذا الحساب معطّل.';

  @override
  String get authAccountErased => 'تم حذف هذا الحساب.';

  @override
  String get authEmailTaken => 'يوجد حساب بهذا البريد الإلكتروني بالفعل.';

  @override
  String get authInvalidToken =>
      'لم يعد هذا الرابط صالحًا. اطلب رابطًا جديدًا.';

  @override
  String get authRoleUnsupported =>
      'هذا النوع من الحسابات غير مدعوم في التطبيق.';

  @override
  String get fieldRequired => 'هذا الحقل إلزامي.';

  @override
  String get fieldInvalid => 'قيمة غير صالحة.';

  @override
  String get fieldTooLong => 'النص طويل جدًا.';

  @override
  String get fieldEmailInvalid => 'عنوان بريد إلكتروني غير صالح.';

  @override
  String get fieldPasswordRule =>
      'من 8 إلى 72 حرفًا، مع حرف واحد ورقم واحد على الأقل.';

  @override
  String get fieldPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get fieldPhoneInvalid => 'رقم هاتف غير صالح.';

  @override
  String get fieldEmail => 'عنوان البريد الإلكتروني';

  @override
  String get fieldPassword => 'كلمة المرور';

  @override
  String get fieldNewPassword => 'كلمة مرور جديدة';

  @override
  String get fieldConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get fieldFirstName => 'الاسم الأول';

  @override
  String get fieldLastName => 'اللقب';

  @override
  String get fieldPhone => 'الهاتف';

  @override
  String get fieldCompanyName => 'اسم الشركة';

  @override
  String get fieldDisplayName => 'الاسم المعروض';

  @override
  String get fieldPrimaryRole => 'المهنة الرئيسية';

  @override
  String get fieldVerifyToken => 'رمز التحقق';

  @override
  String fieldOptional(String label) {
    return '$label (اختياري)';
  }

  @override
  String get splashRestoring => 'جارٍ فتح جلستك';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get loginSubtitle => 'استعرض إنتاجاتك وحملاتك.';

  @override
  String get loginSubmit => 'تسجيل الدخول';

  @override
  String get loginForgot => 'نسيت كلمة المرور؟';

  @override
  String get loginNoAccount => 'ليس لديك حساب بعد؟';

  @override
  String get loginCreateAccount => 'إنشاء حساب';

  @override
  String get loginVerifyCta => 'تحقق من بريدي الإلكتروني';

  @override
  String get registerTitle => 'إنشاء حساب';

  @override
  String get registerRoleQuestion => 'أنت…';

  @override
  String get registerSubmit => 'إنشاء حسابي';

  @override
  String get registerHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get registerSignIn => 'تسجيل الدخول';

  @override
  String get registerBrand => 'علامة تجارية';

  @override
  String get registerBrandHint => 'أطلب إنتاجات وحملات.';

  @override
  String get registerCreator => 'مبدع';

  @override
  String get registerCreatorHint => 'أعرض خدماتي وأسلّم المحتوى.';

  @override
  String get creativeRolePhotographer => 'مصوّر فوتوغرافي';

  @override
  String get creativeRoleVideographer => 'مصوّر فيديو';

  @override
  String get creativeRoleModel => 'عارض/ة أزياء';

  @override
  String get creativeRoleMua => 'خبير/ة مكياج';

  @override
  String get creativeRoleStylist => 'مصمّم/ة أزياء';

  @override
  String get creativeRoleDa => 'مدير/ة فني';

  @override
  String get creativeRoleAudio => 'مهندس/ة صوت';

  @override
  String get creativeRoleEditor => 'مونتير/ة';

  @override
  String get creativeRoleProducer => 'منتج/ة';

  @override
  String get creativeRoleUgcCreator => 'صانع/ة محتوى UGC';

  @override
  String get creativeRoleStudio => 'استوديو';

  @override
  String get creativeRoleMarketingStrategist => 'خبير/ة استراتيجية تسويق';

  @override
  String get creativeRoleCommunityManager => 'مدير/ة مجتمع رقمي';

  @override
  String get creativeRoleCopywriter => 'كاتب/ة محتوى إعلاني';

  @override
  String get creativeRoleGraphicDesigner => 'مصمّم/ة غرافيك';

  @override
  String get creativeRoleMotionDesigner => 'مصمّم/ة موشن';

  @override
  String get creativeRoleSeoSpecialist => 'خبير/ة تحسين محركات البحث';

  @override
  String get creativeRolePaidAds => 'خبير/ة إعلانات مدفوعة';

  @override
  String get creativeRolePrInfluence => 'علاقات صحفية وتأثير';

  @override
  String get creativeRoleUnknown => 'أخرى';

  @override
  String get verifyTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String verifySentTo(String email) {
    return 'أرسلنا رابط التأكيد إلى $email.';
  }

  @override
  String get verifySentGeneric =>
      'افتح الرابط الذي وصلك بالبريد الإلكتروني أو الصق الرمز أدناه.';

  @override
  String get verifySubmit => 'تأكيد';

  @override
  String get verifyChecking => 'جارٍ التحقق';

  @override
  String get verifyResend => 'إعادة إرسال البريد الإلكتروني';

  @override
  String get verifyResent =>
      'إذا كان هناك حساب مطابق، فقد أُرسل بريد إلكتروني جديد.';

  @override
  String get verifyDone => 'تم تأكيد البريد الإلكتروني. يمكنك تسجيل الدخول.';

  @override
  String get verifyGoLogin => 'الذهاب إلى تسجيل الدخول';

  @override
  String get forgotTitle => 'نسيت كلمة المرور';

  @override
  String get forgotBody =>
      'أدخل بريدك الإلكتروني: إذا كان هناك حساب، ستتلقى رابط إعادة التعيين.';

  @override
  String get forgotSubmit => 'إرسال الرابط';

  @override
  String get forgotSent =>
      'إذا كان هناك حساب بهذا العنوان، فقد أُرسل بريد إلكتروني.';

  @override
  String get resetTitle => 'كلمة مرور جديدة';

  @override
  String get resetSubmit => 'حفظ';

  @override
  String get resetDone => 'تم تغيير كلمة المرور. سجّل الدخول بالكلمة الجديدة.';

  @override
  String get resetMissingToken =>
      'الرابط غير صالح أو غير مكتمل. اطلب رابطًا جديدًا.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get homeBrandTitle => 'فضاء العلامة التجارية';

  @override
  String get homeBrandBody => 'ستظهر هنا طلباتك وحجوزاتك وحملاتك.';

  @override
  String get homeCreatorTitle => 'فضاء المبدع';

  @override
  String get homeCreatorBody => 'ستظهر هنا دعواتك ومهامك ومدفوعاتك.';

  @override
  String get homeAdminTitle => 'الإدارة';

  @override
  String get creatorPendingTitle => 'الملف قيد المراجعة';

  @override
  String get creatorPendingBody =>
      'يتحقق فريقنا من ملفك. سيتم إعلامك فور اعتماده.';

  @override
  String get creatorRejectedTitle => 'تم رفض الملف';

  @override
  String get creatorRejectedBody =>
      'لم يتم اعتماد ملفك. حدّثه أو تواصل مع الدعم.';

  @override
  String get creatorRefresh => 'تحديث';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsAccount => 'الحساب';

  @override
  String get settingsSignOut => 'تسجيل الخروج';

  @override
  String get userTypeBrand => 'علامة تجارية';

  @override
  String get userTypeCreator => 'مبدع';

  @override
  String get userTypeAdmin => 'مسؤول';

  @override
  String get emptyTitle => 'لا شيء لعرضه حاليًا';

  @override
  String get offlineTitle => 'أنت غير متصل بالإنترنت';

  @override
  String get offlineMessage =>
      'تُعرض آخر البيانات المعروفة للقراءة فقط. أعد الاتصال للمتابعة.';

  @override
  String get homePlaceholderTitle => 'مرحبًا بك في YouGC';

  @override
  String get homePlaceholderBody =>
      'أساس التطبيق جاهز. ستصل الشاشات في المراحل القادمة.';

  @override
  String homePlaceholderEnvironment(String environment) {
    return 'البيئة: $environment';
  }

  @override
  String statusIconLabel(String label) {
    return 'الحالة: $label';
  }

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonAdd => 'إضافة';

  @override
  String get commonEdit => 'تعديل';

  @override
  String get commonSaved => 'تم حفظ التعديلات.';

  @override
  String get commonAnyOption => 'الكل';

  @override
  String get commonNone => 'لا شيء';

  @override
  String get commonOpen => 'فتح';

  @override
  String get navCreators => 'المبدعون';

  @override
  String get navCatalog => 'الكتالوج';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get fieldIndustry => 'مجال النشاط';

  @override
  String get fieldWebsite => 'الموقع الإلكتروني';

  @override
  String get fieldDescription => 'الوصف';

  @override
  String get fieldLogoUrl => 'عنوان الشعار (URL)';

  @override
  String get fieldLocation => 'الموقع';

  @override
  String get fieldDefaultBudget => 'الميزانية الافتراضية';

  @override
  String get fieldCurrency => 'العملة (TND أو EUR)';

  @override
  String get fieldUsername => 'اسم المستخدم';

  @override
  String get fieldUsernameHelp => 'من 3 إلى 30 حرفًا: حروف أو أرقام أو _ أو .';

  @override
  String get fieldBio => 'نبذة';

  @override
  String get fieldSecondaryRoles => 'مهن أخرى';

  @override
  String get fieldCountry => 'البلد (رمز من حرفين)';

  @override
  String get fieldBudgetTier => 'فئة الأسعار';

  @override
  String get fieldRateMin => 'الحد الأدنى للسعر';

  @override
  String get fieldRateMax => 'الحد الأقصى للسعر';

  @override
  String get fieldAvailable => 'متاح لمهام جديدة';

  @override
  String get fieldPortfolioUrl => 'موقع أو معرض أعمال خارجي';

  @override
  String get fieldExperienceYears => 'سنوات الخبرة';

  @override
  String get fieldNumberInvalid => 'رقم غير صالح (ثلاث خانات عشرية كحد أقصى).';

  @override
  String get fieldRateOrder => 'الحد الأدنى يتجاوز الحد الأقصى.';

  @override
  String get fieldUrlInvalid => 'عنوان ويب غير صالح (http أو https).';

  @override
  String get fieldCountryInvalid => 'رمز البلد من حرفين.';

  @override
  String get fieldCurrencyInvalid => 'العملات المقبولة: TND أو EUR.';

  @override
  String get fieldUsernameInvalid =>
      'من 3 إلى 30 حرفًا: حروف أو أرقام أو _ أو .';

  @override
  String get fieldExperienceInvalid => 'رقم بين 0 و80.';

  @override
  String get profileUsernameTaken => 'اسم المستخدم مستخدم بالفعل.';

  @override
  String get budgetTierBudgetFriendly => 'اقتصادي';

  @override
  String get budgetTierStandard => 'قياسي';

  @override
  String get budgetTierPremium => 'مميّز';

  @override
  String get budgetTierUnknown => 'أخرى';

  @override
  String get creatorTierNano => 'نانو';

  @override
  String get creatorTierMicro => 'صغير';

  @override
  String get creatorTierMid => 'متوسط';

  @override
  String get creatorTierMacro => 'كبير';

  @override
  String get creatorTierCeleb => 'مشهور';

  @override
  String get creatorTierUnknown => 'أخرى';

  @override
  String get verificationVerified => 'ملف معتمد';

  @override
  String get verificationPending => 'في انتظار الاعتماد';

  @override
  String get verificationRejected => 'تم رفض الملف';

  @override
  String get verificationUnknown => 'حالة غير معروفة';

  @override
  String get availabilityKindAvailable => 'متاح';

  @override
  String get availabilityKindBlocked => 'غير متاح';

  @override
  String get availabilityKindUnknown => 'أخرى';

  @override
  String get reportReasonSpam => 'محتوى مزعج';

  @override
  String get reportReasonHarassment => 'تحرّش';

  @override
  String get reportReasonInappropriate => 'محتوى غير لائق';

  @override
  String get reportReasonIllegal => 'محتوى غير قانوني';

  @override
  String get reportReasonOther => 'أخرى';

  @override
  String get reportReasonUnknown => 'أخرى';

  @override
  String get brandProfileTitle => 'ملف العلامة التجارية';

  @override
  String get brandProfileCompanyHint =>
      'تساعد هذه المعلومات المبدعين على التعرّف عليك.';

  @override
  String get creatorProfileTitle => 'ملفي الشخصي';

  @override
  String get creatorProfileEditTitle => 'تعديل ملفي الشخصي';

  @override
  String get creatorProfileRates => 'الأسعار';

  @override
  String get creatorProfileNoRates => 'الأسعار غير محددة';

  @override
  String get creatorProfileLinksPortfolio => 'معرض الأعمال';

  @override
  String get creatorProfileLinksPortfolioHint =>
      'صور وفيديوهات تراها العلامات التجارية';

  @override
  String get creatorProfileLinksAvailability => 'الأوقات المتاحة';

  @override
  String get creatorProfileLinksAvailabilityHint => 'فترات متاحة أو غير متاحة';

  @override
  String get creatorProfileIncomplete => 'أكمل ملفك ومعرض أعمالك ليتم اعتمادك.';

  @override
  String get portfolioTitle => 'معرض الأعمال';

  @override
  String get portfolioAdd => 'إضافة صور أو فيديوهات';

  @override
  String get portfolioEmpty => 'معرض أعمالك فارغ';

  @override
  String get portfolioEmptyHint =>
      'أضف صورًا وفيديوهات: تراها العلامات التجارية في ملفك.';

  @override
  String portfolioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String portfolioUploadingName(String name) {
    return 'جارٍ إرسال $name';
  }

  @override
  String get portfolioQueued => 'في الانتظار';

  @override
  String get portfolioCancelUpload => 'إلغاء الإرسال';

  @override
  String get portfolioRetryUpload => 'إعادة محاولة الإرسال';

  @override
  String get portfolioDismiss => 'إغلاق';

  @override
  String get portfolioDeleteTitle => 'حذف هذا العنصر؟';

  @override
  String get portfolioDeleteBody => 'سيختفي من ملفك العام.';

  @override
  String portfolioDeleteItem(String title) {
    return 'حذف $title';
  }

  @override
  String get portfolioUntitled => 'بدون عنوان';

  @override
  String get uploadErrorUnsupported =>
      'الصيغة غير مقبولة. استخدم JPEG أو PNG أو WebP أو GIF أو MP4 أو MOV أو WebM.';

  @override
  String get uploadErrorTooLarge =>
      'الملف كبير جدًا: 15 ميغابايت كحد أقصى للصورة و500 ميغابايت للفيديو.';

  @override
  String get uploadErrorEmpty => 'الملف فارغ.';

  @override
  String get uploadErrorRejected =>
      'رفض التخزين الإرسال (انتهت صلاحية الرابط؟). أعد المحاولة.';

  @override
  String get uploadErrorFailed => 'فشل الإرسال. أعد المحاولة.';

  @override
  String get errorPortfolioFull =>
      'معرض أعمالك ممتلئ: احذف عنصرًا لإضافة عنصر آخر.';

  @override
  String get errorFileTooLarge => 'الملف كبير جدًا.';

  @override
  String get errorUnsupportedMedia => 'صيغة الملف غير مقبولة.';

  @override
  String get errorUploadNotFound => 'لم يصل الملف إلى التخزين. أعد المحاولة.';

  @override
  String get errorPortfolioItemExists =>
      'هذا الملف موجود بالفعل في معرض أعمالك.';

  @override
  String get availabilityTitle => 'الأوقات المتاحة';

  @override
  String get availabilityHelp =>
      'حدّد فتراتك المتاحة أو غير المتاحة: يمكن للعلامات التجارية التصفية حسب هذه التواريخ.';

  @override
  String get availabilityAddPeriod => 'إضافة فترة';

  @override
  String get availabilityEmpty => 'لم تُحدَّد أي فترة';

  @override
  String availabilityRange(String start, String end) {
    return '$start ← $end';
  }

  @override
  String availabilityRemove(String range) {
    return 'إزالة الفترة $range';
  }

  @override
  String get availabilityLimit => '100 فترة كحد أقصى.';

  @override
  String get availabilityPickKind => 'نوع الفترة';

  @override
  String get catalogTitle => 'الكتالوج';

  @override
  String get catalogTabProductions => 'الإنتاجات';

  @override
  String get catalogTabRates => 'الأسعار';

  @override
  String get catalogEmpty => 'الكتالوج فارغ.';

  @override
  String get catalogCampaignBadge => 'حملة';

  @override
  String get catalogComplexity => 'التعقيد';

  @override
  String get catalogModes => 'أنماط الحجز';

  @override
  String get catalogTeam => 'الفريق النموذجي';

  @override
  String catalogRoleRequired(String role, int count) {
    return '$role × $count (إلزامي)';
  }

  @override
  String catalogRoleOptional(String role, int count) {
    return '$role × $count';
  }

  @override
  String get catalogCampaignSizes => 'أحجام الحملات';

  @override
  String catalogSizeBudget(String range) {
    return 'الميزانية: $range';
  }

  @override
  String catalogSizePhotos(int min, int max) {
    return 'من $min إلى $max صورة';
  }

  @override
  String catalogSizeVideos(int min, int max) {
    return 'من $min إلى $max فيديو';
  }

  @override
  String get catalogRateRanges => 'نطاقات الأسعار حسب المهنة';

  @override
  String get catalogRateHint => 'أسعار إرشادية حسب الفئة المختارة.';

  @override
  String get productionCategoryPhoto => 'صورة';

  @override
  String get productionCategoryVideo => 'فيديو';

  @override
  String get productionCategoryPodcast => 'بودكاست ومقابلة';

  @override
  String get productionCategoryUgc => 'محتوى UGC';

  @override
  String get productionCategoryEvent => 'فعالية';

  @override
  String get productionCategoryCampaign => 'حملة';

  @override
  String get productionCategoryUnknown => 'أخرى';

  @override
  String get complexitySimple => 'بسيط';

  @override
  String get complexityStandard => 'قياسي';

  @override
  String get complexityAdvanced => 'متقدم';

  @override
  String get complexityUnknown => 'أخرى';

  @override
  String get bookingModeBuild => 'تكوين فريقي';

  @override
  String get bookingModeSuggest => 'فرق مقترحة';

  @override
  String get bookingModeCurated => 'حسب الطلب';

  @override
  String get bookingModeUnknown => 'أخرى';

  @override
  String get campaignSizeS => 'صغيرة (S)';

  @override
  String get campaignSizeM => 'متوسطة (M)';

  @override
  String get campaignSizeL => 'كبيرة (L)';

  @override
  String get campaignSizeUnknown => 'أخرى';

  @override
  String get creatorsTitle => 'المبدعون';

  @override
  String get creatorsSearchHint => 'ابحث عن اسم أو مدينة…';

  @override
  String get creatorsFilters => 'عوامل التصفية';

  @override
  String creatorsFiltersActive(int count) {
    return 'عوامل التصفية ($count)';
  }

  @override
  String get creatorsFiltersTitle => 'تصفية المبدعين';

  @override
  String get creatorsFiltersApply => 'تطبيق';

  @override
  String get creatorsFiltersReset => 'إعادة التعيين';

  @override
  String get creatorsFilterRole => 'المهنة';

  @override
  String get creatorsFilterTier => 'فئة الأسعار';

  @override
  String get creatorsFilterCountry => 'البلد (رمز ISO، مثل TN)';

  @override
  String get creatorsFilterRateMin => 'الحد الأدنى للسعر';

  @override
  String get creatorsFilterRateMax => 'الحد الأقصى للسعر';

  @override
  String get creatorsFilterAvailableOnly => 'المتاحون فقط';

  @override
  String get creatorsFilterDates => 'متاح خلال فترة';

  @override
  String get creatorsFilterDatesPick => 'اختيار التواريخ';

  @override
  String get creatorsFilterDatesClear => 'مسح التواريخ';

  @override
  String get creatorsSort => 'ترتيب حسب';

  @override
  String get creatorsSortBestRated => 'الأعلى تقييمًا';

  @override
  String get creatorsSortRateAscending => 'السعر تصاعديًا';

  @override
  String get creatorsSortRateDescending => 'السعر تنازليًا';

  @override
  String get creatorsSortExperience => 'الخبرة';

  @override
  String creatorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مبدع',
      many: '$count مبدعًا',
      few: '$count مبدعين',
      two: 'مبدعان',
      one: 'مبدع واحد',
      zero: 'لا يوجد مبدعون',
    );
    return '$_temp0';
  }

  @override
  String get creatorsEmptyTitle => 'لا يوجد مبدع مطابق';

  @override
  String get creatorsEmptyHint => 'وسّع معاييرك أو أعد تعيين عوامل التصفية.';

  @override
  String get creatorsLoadMoreError => 'تعذّر تحميل المزيد.';

  @override
  String get creatorsAvailable => 'متاح';

  @override
  String get creatorsUnavailable => 'غير متاح';

  @override
  String get creatorsNoRating => 'لا توجد تقييمات بعد';

  @override
  String creatorsRatingValue(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييم',
      many: '$count تقييمًا',
      few: '$count تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
    );
    return '$rating ($_temp0)';
  }

  @override
  String creatorsRatingSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييم',
      many: '$count تقييمًا',
      few: '$count تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
    );
    return 'التقييم $rating من 5، $_temp0';
  }

  @override
  String get creatorPublicTitle => 'ملف المبدع';

  @override
  String get creatorPublicAbout => 'نبذة';

  @override
  String creatorPublicExperience(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years سنة من الخبرة',
      many: '$years سنة من الخبرة',
      few: '$years سنوات من الخبرة',
      two: 'سنتان من الخبرة',
      one: 'سنة واحدة من الخبرة',
      zero: 'أقل من سنة من الخبرة',
    );
    return '$_temp0';
  }

  @override
  String get creatorPublicSecondaryRoles => 'مهن أخرى';

  @override
  String get creatorPublicPortfolio => 'معرض الأعمال';

  @override
  String get creatorPublicPortfolioEmpty => 'لا توجد وسائط حاليًا.';

  @override
  String get creatorPublicWebsite => 'موقع خارجي';

  @override
  String get creatorPublicNotFound => 'هذا الملف غير موجود أو لم يُعتمد بعد.';

  @override
  String get mediaPlayVideo => 'تشغيل الفيديو';

  @override
  String mediaOpenImage(String title) {
    return 'تكبير الصورة $title';
  }

  @override
  String get mediaClose => 'إغلاق الوسائط';

  @override
  String get mediaVideoError => 'تعذّر تشغيل هذا الفيديو.';

  @override
  String get reportAction => 'إبلاغ';

  @override
  String get reportTitle => 'الإبلاغ عن هذا المحتوى';

  @override
  String get reportReason => 'السبب';

  @override
  String get reportDetails => 'تفاصيل (اختياري)';

  @override
  String get reportSend => 'إرسال البلاغ';

  @override
  String get reportSent => 'شكرًا، تم إرسال بلاغك إلى فريق الإشراف.';

  @override
  String get errorAlreadyReported => 'لقد أبلغت عن هذا المحتوى من قبل.';

  @override
  String get errorOwnContent => 'لا يمكنك الإبلاغ عن المحتوى الخاص بك.';

  @override
  String get settingsMyProfile => 'ملفي الشخصي';

  @override
  String get commonContinue => 'متابعة';

  @override
  String get briefNewTitle => 'إنتاج جديد';

  @override
  String get briefEditTitle => 'طلبي';

  @override
  String get briefExit => 'خروج';

  @override
  String get briefDraftSaved =>
      'تم حفظ المسودة: يمكنك استئنافها من الصفحة الرئيسية.';

  @override
  String briefStepProgress(int current, int total) {
    return 'السؤال $current من $total';
  }

  @override
  String get briefSuggestions => 'أفكار للإجابة';

  @override
  String get briefTypeTitle => 'ما نوع الإنتاج؟';

  @override
  String get briefTypeHint =>
      'اختر من الكتالوج. لن يمكن تغيير هذا الاختيار لهذا الطلب.';

  @override
  String get briefTypeEmpty => 'لا يوجد أي نوع إنتاج متاح.';

  @override
  String get briefObjectiveTitle => 'ما الهدف؟';

  @override
  String get briefObjectiveHint => 'اذكر ما ينبغي أن يحققه هذا الإنتاج.';

  @override
  String get fieldBriefObjective => 'الهدف';

  @override
  String get briefObjective1 => 'إطلاق منتج جديد';

  @override
  String get briefObjective2 => 'تغذية شبكاتنا الاجتماعية';

  @override
  String get briefObjective3 => 'توضيح حملة موسمية';

  @override
  String get briefObjective4 => 'إثراء كتالوج متجرنا الإلكتروني';

  @override
  String get briefObjective5 => 'زيادة الشهرة';

  @override
  String get briefStyleTitle => 'ما الأسلوب البصري؟';

  @override
  String get briefStyleHint => 'الأجواء والمراجع والنبرة المطلوبة.';

  @override
  String get fieldBriefStyle => 'الأسلوب';

  @override
  String get briefStyle1 => 'بسيط وأنيق';

  @override
  String get briefStyle2 => 'عفوي وطبيعي';

  @override
  String get briefStyle3 => 'فاخر وراقٍ';

  @override
  String get briefStyle4 => 'خام وأصيل';

  @override
  String get briefStyle5 => 'ملوّن ومرح';

  @override
  String get briefLocationTitle => 'أين يتم الإنتاج؟';

  @override
  String get briefLocationHint =>
      'مدينة أو استوديو أو في الخارج… نقترح موقعك المعتاد.';

  @override
  String get fieldBriefLocation => 'المكان';

  @override
  String get briefDatesTitle => 'متى؟';

  @override
  String get briefDatesHint => 'الفترة المرغوبة للإنتاج. نقترح بعد أسبوعين.';

  @override
  String briefDatesRange(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String get briefDatesPick => 'تعديل الفترة';

  @override
  String get briefBudgetTitle => 'ما الميزانية؟';

  @override
  String get briefBudgetHint =>
      'الميزانية الإجمالية للفريق كله. تساعد الفئة في اختيار المبدعين.';

  @override
  String get briefCampaignSize => 'حجم الحملة';

  @override
  String get briefBudgetTier => 'فئة الأسعار';

  @override
  String get fieldBudgetAmount => 'الميزانية الإجمالية';

  @override
  String get briefRecapTitle => 'الملخّص';

  @override
  String get briefRecapType => 'الإنتاج';

  @override
  String get briefRecapObjective => 'الهدف';

  @override
  String get briefRecapStyle => 'الأسلوب';

  @override
  String get briefRecapLocation => 'المكان';

  @override
  String get briefRecapDates => 'التواريخ';

  @override
  String get briefRecapTier => 'الفئة';

  @override
  String get briefRecapSize => 'الحجم';

  @override
  String get briefRecapBudget => 'الميزانية';

  @override
  String get briefRecapEdit => 'تعديل';

  @override
  String get briefModeTitle => 'كيف تريد تكوين الفريق؟';

  @override
  String get briefModeBuildHint => 'تختار كل مبدع بنفسك.';

  @override
  String get briefModeSuggestHint => 'نقترح عليك فرقًا، فريقًا لكل فئة.';

  @override
  String get briefModeCuratedHint => 'يعدّ فريقنا اقتراحًا حسب الطلب.';

  @override
  String get briefSubmitSuggest => 'عرض الاقتراحات';

  @override
  String get briefSubmitBuild => 'تكوين فريقي';

  @override
  String get briefSubmitCurated => 'إرسال الطلب';

  @override
  String get briefFixTitle => 'يجب تصحيحه قبل المتابعة';

  @override
  String get briefFixAction => 'تصحيح';

  @override
  String get briefViolationDatesInconsistent =>
      'يجب أن يأتي تاريخ النهاية بعد تاريخ البداية.';

  @override
  String get briefViolationDateInPast =>
      'لا يمكن أن يكون تاريخ البداية في الماضي.';

  @override
  String get briefViolationBudgetTooLow =>
      'الميزانية منخفضة جدًا لهذا النوع من الإنتاج وهذه الفئة. ارفعها أو اختر فئة أكثر اقتصادًا.';

  @override
  String get briefViolationBudgetTooHigh =>
      'الميزانية مرتفعة جدًا لهذا الحجم من الحملات: اختر حجمًا أكبر.';

  @override
  String get briefViolationModeNotAllowed =>
      'نمط الحجز هذا غير متاح لهذا النوع من الإنتاج.';

  @override
  String get briefViolationSizeNotApplicable =>
      'حجم الحملة لا ينطبق على هذا النوع من الإنتاج.';

  @override
  String get briefViolationTypeUnavailable => 'نوع الإنتاج هذا لم يعد متاحًا.';

  @override
  String get briefStatusDraft => 'مسودة';

  @override
  String get briefStatusSubmitted => 'تم الإرسال';

  @override
  String get briefStatusMatched => 'الاقتراحات جاهزة';

  @override
  String get briefStatusBooked => 'تم الحجز';

  @override
  String get briefStatusCancelled => 'ملغى';

  @override
  String get briefStatusUnknown => 'حالة غير معروفة';

  @override
  String get errorBriefInvalid => 'يحتوي الطلب على إجابات تحتاج إلى تصحيح.';

  @override
  String get errorBriefNotEditable => 'لم يعد هذا الطلب قابلًا للتعديل.';

  @override
  String get errorBriefNotReady => 'هذا الطلب غير جاهز لهذا الإجراء.';

  @override
  String get errorBookingModeMismatch => 'يستخدم هذا الطلب نمط حجز آخر.';

  @override
  String get errorProposalAlreadySelected =>
      'تم اختيار اقتراح لهذا الطلب بالفعل.';

  @override
  String get errorProposalNotSelected => 'اختر هذا الاقتراح أولًا.';

  @override
  String get errorCreatorNotPayable =>
      'لم يُكمل أحد مبدعي هذا الفريق إعداد مدفوعاته: لا يمكن دعوته.';

  @override
  String get errorCampaignTeamUnavailable =>
      'تعذّر تكوين فريق هذه الحملة حاليًا.';

  @override
  String get errorTeamSize => 'يضم الفريق من 1 إلى 8 مبدعين.';

  @override
  String get errorDuplicateMember =>
      'هذا المبدع موجود بالفعل في الفريق بهذا الدور.';

  @override
  String get errorRoleNotOffered => 'هذا المبدع لا يقدّم هذا الدور.';

  @override
  String get errorCreatorUnavailable => 'هذا المبدع غير متاح أو لم يُعتمد بعد.';

  @override
  String get errorTeamInvalid => 'لا يمكن حفظ هذا الفريق كما هو.';

  @override
  String get errorOperationInProgress =>
      'هذه العملية جارية بالفعل: انتظر قليلًا ثم أعد المحاولة.';

  @override
  String get proposalsTitle => 'الاقتراحات';

  @override
  String proposalsBudget(String budget) {
    return 'ميزانيتك: $budget';
  }

  @override
  String get proposalsAlreadyBooked => 'تم اختيار اقتراح: تم إنشاء الحجز.';

  @override
  String get proposalsEmptyTitle => 'لا يوجد فريق يناسب ميزانيتك وتواريخك';

  @override
  String get proposalsEmptyHint =>
      'لا يوجد عدد كافٍ من المبدعين المعتمدين والمتاحين والجاهزين للدفع لهذا الطلب. أنشئ طلبًا بميزانية أو تواريخ أوسع.';

  @override
  String get proposalsEmptyCurated => 'اقتراحك حسب الطلب قيد الإعداد';

  @override
  String get proposalsEmptyCuratedHint =>
      'يختار فريقنا مبدعي طلبك. عُد إلى هنا لاكتشافه.';

  @override
  String get proposalsRefresh => 'تحديث';

  @override
  String get proposalChosen => 'تم اختياره';

  @override
  String get proposalRejected => 'غير مقبول';

  @override
  String get proposalTier => 'الفئة';

  @override
  String get proposalTotal => 'السعر الإجمالي';

  @override
  String get proposalDescription => 'الوصف';

  @override
  String get proposalTeam => 'الفريق';

  @override
  String get proposalDeliverables => 'المخرجات';

  @override
  String get proposalChoose => 'اختيار هذا الفريق';

  @override
  String get proposalChooseCampaign => 'اختيار هذا الاقتراح';

  @override
  String get proposalConfirmTitle => 'تأكيد هذا الاختيار؟';

  @override
  String get proposalConfirmBody =>
      'سيتم دعوة المبدعين ويمكنهم القبول أو الرفض. لا يُطلب أي دفع الآن: يُفتح الدفع عندما يقبل الجميع.';

  @override
  String proposalConfirmTotal(String total) {
    return 'السعر الإجمالي: $total';
  }

  @override
  String get proposalConfirm => 'تأكيد';

  @override
  String get buildTitle => 'تكوين فريقي';

  @override
  String get buildBasket => 'فريقي';

  @override
  String get buildBasketEmpty => 'أضف مبدعين من القائمة.';

  @override
  String get buildBudget => 'الميزانية';

  @override
  String get buildTotal => 'الإجمالي';

  @override
  String get buildRemaining => 'المتبقي من الميزانية';

  @override
  String get buildWithin => 'ضمن الميزانية';

  @override
  String get buildOver => 'تجاوز الميزانية';

  @override
  String get buildSyncing => 'جارٍ تحديث الإجمالي…';

  @override
  String get buildAdded => 'في الفريق';

  @override
  String buildAddNamed(String name) {
    return 'إضافة $name';
  }

  @override
  String buildRemove(String name) {
    return 'إزالة $name';
  }

  @override
  String get buildRolePick => 'لأي دور؟';

  @override
  String get buildFull => 'الفريق مكتمل: 8 مبدعين كحد أقصى.';

  @override
  String get buildValidate => 'اعتماد فريقي';

  @override
  String buildBasketSummary(int count, String total) {
    return 'الفريق ($count) · $total';
  }

  @override
  String get buildOpenBasket => 'عرض الفريق';

  @override
  String get bookingTitle => 'الحجز';

  @override
  String get bookingTotal => 'الإجمالي';

  @override
  String get bookingTeam => 'الفريق';

  @override
  String bookingAnswerBefore(String date) {
    return 'الرد قبل $date';
  }

  @override
  String get bookingStatusPending => 'في انتظار المبدعين';

  @override
  String get bookingStatusConfirmed => 'مؤكَّد';

  @override
  String get bookingStatusInProgress => 'قيد الإنتاج';

  @override
  String get bookingStatusDelivered => 'تم التسليم';

  @override
  String get bookingStatusCompleted => 'مكتمل';

  @override
  String get bookingStatusDisputed => 'قيد النزاع';

  @override
  String get bookingStatusCancelled => 'ملغى';

  @override
  String get bookingStatusUnknown => 'حالة غير معروفة';

  @override
  String get inviteStatusInvited => 'تمت الدعوة';

  @override
  String get inviteStatusAccepted => 'قبل';

  @override
  String get inviteStatusDeclined => 'رفض';

  @override
  String get inviteStatusExpired => 'منتهية';

  @override
  String get inviteStatusUnknown => 'غير معروف';

  @override
  String get brandHomeTitle => 'إنتاجاتي';

  @override
  String get brandHomeNewProduction => 'إنتاج جديد';

  @override
  String get brandHomeEmpty => 'لا توجد إنتاجات حاليًا';

  @override
  String get brandHomeEmptyHint =>
      'أنشئ طلبك الأول: خمسة أسئلة في أقل من دقيقتين.';

  @override
  String get brandHomeUntitledProduction => 'إنتاج';

  @override
  String get brandHomeResume => 'استئناف';

  @override
  String get brandHomeSeeProposals => 'عرض الاقتراحات';

  @override
  String get brandHomeOpen => 'فتح';

  @override
  String get brandHomeLoadMore => 'عرض المزيد';

  @override
  String get catalogStartBrief => 'إنشاء طلب بهذا النوع';

  @override
  String get navBookings => 'الحجوزات';

  @override
  String get navMessages => 'الرسائل';

  @override
  String get navMissions => 'المهام';

  @override
  String get bookingsTitle => 'حجوزاتي';

  @override
  String get missionsTitle => 'مهامي';

  @override
  String get bookingsFilterAll => 'الكل';

  @override
  String get bookingsEmpty => 'لا توجد حجوزات';

  @override
  String get bookingsEmptyBrand => 'ستظهر حجوزاتك هنا بمجرد اختيارك لفريق.';

  @override
  String get bookingsEmptyCreator =>
      'ستظهر مهامك هنا عندما تدعوك علامة تجارية.';

  @override
  String get bookingsEmptyFiltered => 'لا توجد حجوزات بهذه الحالة.';

  @override
  String get brandHomeBrowseCatalog => 'تصفّح الكتالوج';

  @override
  String bookingCreatedOn(String date) {
    return 'أُنشئ في $date';
  }

  @override
  String bookingShootOn(String date) {
    return 'الخدمة في $date';
  }

  @override
  String bookingMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مبدع',
      many: '$count مبدعًا',
      few: '$count مبدعين',
      two: 'مبدعان',
      one: 'مبدع واحد',
    );
    return '$_temp0';
  }

  @override
  String bookingPlatformFee(String amount) {
    return 'رسوم المنصة: $amount';
  }

  @override
  String bookingMemberYou(String name) {
    return '$name (أنت)';
  }

  @override
  String get bookingMemberReplaced => 'تم الاستبدال';

  @override
  String get bookingOpenChat => 'فتح المحادثة';

  @override
  String get bookingHistory => 'السجل';

  @override
  String get bookingHistoryEmpty => 'لا يوجد تغيير في الحالة حتى الآن.';

  @override
  String bookingHistoryChange(String from, String to) {
    return '$from ← $to';
  }

  @override
  String get bookingCancel => 'إلغاء الحجز';

  @override
  String get bookingCancelTitle => 'إلغاء هذا الحجز؟';

  @override
  String get bookingCancelBody => 'ستُلغى الدعوات المعلّقة. هذا الإجراء نهائي.';

  @override
  String get bookingCancelReason => 'السبب (اختياري)';

  @override
  String get bookingCancelKeep => 'الإبقاء';

  @override
  String get bookingCancelConfirm => 'نعم، إلغاء';

  @override
  String get bookingNotePendingBrand =>
      'بعض الأدوار لم تُشغَل بعد: نبحث عن بديل.';

  @override
  String get bookingNoteWaiting => 'في انتظار رد المبدعين المدعوين.';

  @override
  String get bookingNoteAllAccepted =>
      'قبل جميع المبدعين. يمكنك الآن الدفع: تبقى الأموال في حساب الضمان حتى اعتماد التسليم.';

  @override
  String get bookingNotePendingCreator => 'لقد رددت على هذه الدعوة من قبل.';

  @override
  String get bookingNoteConfirmed => 'تم تأكيد الحجز: المحادثة مفتوحة.';

  @override
  String get bookingNoteCancelled => 'تم إلغاء هذا الحجز.';

  @override
  String get bookingNoteDisputed => 'هناك نزاع جارٍ على هذا الحجز.';

  @override
  String get invitationsTitle => 'الدعوات';

  @override
  String get invitationsEmpty => 'لا توجد دعوات معلّقة';

  @override
  String get invitationsEmptyHint => 'سيتم إعلامك عندما تدعوك علامة تجارية.';

  @override
  String invitationsPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دعوة معلّقة',
      many: '$count دعوة معلّقة',
      few: '$count دعوات معلّقة',
      two: 'دعوتان معلّقتان',
      one: 'دعوة واحدة معلّقة',
    );
    return '$_temp0';
  }

  @override
  String get invitationsSeeAll => 'عرض دعواتي';

  @override
  String get invitationReceived => 'دعوة مستلمة';

  @override
  String get invitationAccept => 'قبول';

  @override
  String get invitationDecline => 'رفض';

  @override
  String get invitationAcceptTitle => 'قبول الدعوة؟';

  @override
  String invitationAcceptBody(String role) {
    return 'تلتزم بالعمل بصفة $role. ستُبلَّغ العلامة التجارية بذلك.';
  }

  @override
  String get invitationDeclineTitle => 'رفض الدعوة؟';

  @override
  String invitationDeclineBody(String role) {
    return 'تتخلى عن العمل بصفة $role. سيُبحث عن مبدع آخر لهذا الدور.';
  }

  @override
  String get chatListTitle => 'الرسائل';

  @override
  String get chatListEmpty => 'لا توجد محادثات';

  @override
  String get chatListEmptyHint => 'تُفتح المحادثة عند تأكيد الحجز.';

  @override
  String get chatTitle => 'المحادثة';

  @override
  String get chatTitleBooking => 'الحجز';

  @override
  String get chatTitleCampaign => 'الحملة';

  @override
  String get chatNoMessageYet => 'لا توجد رسائل حتى الآن';

  @override
  String chatUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة غير مقروءة',
      many: '$count رسالة غير مقروءة',
      few: '$count رسائل غير مقروءة',
      two: 'رسالتان غير مقروءتين',
      one: 'رسالة واحدة غير مقروءة',
    );
    return '$_temp0';
  }

  @override
  String get chatEmpty => 'لا توجد رسائل';

  @override
  String get chatEmptyHint => 'اكتب أول رسالة.';

  @override
  String get chatMessageHint => 'رسالتك';

  @override
  String get chatSend => 'إرسال';

  @override
  String get chatSending => 'جارٍ الإرسال…';

  @override
  String get chatAttach => 'إرفاق ملف';

  @override
  String get chatAttachment => 'مرفق';

  @override
  String get chatAttachmentOpen => 'فتح المرفق';

  @override
  String get chatAttachmentScanning => 'جارٍ فحص الملف…';

  @override
  String get chatAttachmentBlocked => 'تم حظر الملف بسبب الفحص الأمني';

  @override
  String get chatMessageRemoved => 'تم إزالة الرسالة من قبل الإشراف';

  @override
  String get chatRead => 'مقروءة';

  @override
  String get chatReportMessage => 'الإبلاغ عن هذه الرسالة';

  @override
  String get chatDiscard => 'حذف';

  @override
  String get chatLoadOlder => 'عرض الرسائل السابقة';

  @override
  String get chatConnecting => 'جارٍ الاتصال…';

  @override
  String get chatOffline =>
      'غير متصل: تتم إعادة الاتصال. ستُحمَّل الرسائل الفائتة من جديد.';

  @override
  String get chatNotAvailable => 'المحادثة لم تُفتح بعد لهذا الحجز.';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsEmpty => 'لا توجد إشعارات';

  @override
  String get notificationsEmptyHint =>
      'تظهر هنا الدعوات والرسائل وتحديثات حجوزاتك.';

  @override
  String get notificationsMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String notificationsBellUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الإشعارات، $count إشعار غير مقروء',
      many: 'الإشعارات، $count إشعارًا غير مقروء',
      few: 'الإشعارات، $count إشعارات غير مقروءة',
      two: 'الإشعارات، إشعاران غير مقروءين',
      one: 'الإشعارات، إشعار واحد غير مقروء',
    );
    return '$_temp0';
  }

  @override
  String get notificationUnread => 'غير مقروء';

  @override
  String get notificationUntitled => 'إشعار';

  @override
  String get errorInviteExpired => 'انتهت صلاحية هذه الدعوة.';

  @override
  String get errorBookingNotPending => 'لم يعد هذا الحجز في انتظار رد.';

  @override
  String get errorFileNotScanned =>
      'هذا الملف قيد الفحص؛ أعد المحاولة بعد قليل.';

  @override
  String get errorFileRejected => 'تم رفض هذا الملف بسبب الفحص الأمني.';

  @override
  String get payTitle => 'دفع آمن';

  @override
  String get payEscrowExplain =>
      'يوضع دفعك في حساب الضمان: لا يُدفع للمبدعين إلا بعد اعتماد التسليم.';

  @override
  String payAction(String total) {
    return 'ادفع $total';
  }

  @override
  String get payActionNoAmount => 'الدفع إلى حساب الضمان';

  @override
  String get payResume => 'استئناف الدفع';

  @override
  String get payRecheck => 'التحقق من الدفع';

  @override
  String get payConfirming => 'جارٍ تأكيد الدفع…';

  @override
  String get payCanceled => 'تم إلغاء الدفع. لم يُخصم أي مبلغ.';

  @override
  String get payFailed => 'فشل الدفع. يمكنك إعادة المحاولة.';

  @override
  String get payTimedOut =>
      'التأكيد يستغرق وقتًا أطول من المتوقع. تحقق مرة أخرى بعد قليل: لا تدفع مرة ثانية.';

  @override
  String get payUnsupported =>
      'الدفع غير متاح على الويب. ادفع من تطبيق الهاتف.';

  @override
  String get payConfirmTitle => 'تأكيد الدفع';

  @override
  String payConfirmAmount(String total) {
    return 'الإجمالي: $total';
  }

  @override
  String payConfirmFee(String fee) {
    return 'منها رسوم الخدمة: $fee';
  }

  @override
  String get payConfirmBody =>
      'تُحفظ الأموال في حساب الضمان وتُحرَّر للمبدعين بعد اعتماد التسليم.';

  @override
  String get payConfirmAction => 'دفع';

  @override
  String get paymentTitle => 'الدفع';

  @override
  String get paymentAmount => 'المبلغ المدفوع';

  @override
  String get paymentFee => 'رسوم الخدمة';

  @override
  String get paymentEscrowBalance => 'رصيد الضمان';

  @override
  String get paymentPaidOn => 'تاريخ الدفع';

  @override
  String get paymentShares => 'حصص المبدعين';

  @override
  String get paymentYourShare => 'حصتك';

  @override
  String paymentReleasedOn(String date) {
    return 'حُرِّرت في $date';
  }

  @override
  String get paymentRefunds => 'المبالغ المستردة';

  @override
  String get paymentStatusPending => 'في الانتظار';

  @override
  String get paymentStatusEscrowed => 'في حساب الضمان';

  @override
  String get paymentStatusPartiallyReleased => 'محرَّر جزئيًا';

  @override
  String get paymentStatusReleased => 'محرَّر';

  @override
  String get paymentStatusRefunded => 'مستردّ';

  @override
  String get paymentStatusFailed => 'فشل';

  @override
  String get paymentStatusUnknown => 'حالة غير معروفة';

  @override
  String get splitStatusPending => 'في حساب الضمان';

  @override
  String get splitStatusReleased => 'محرَّرة';

  @override
  String get splitStatusRefunded => 'مستردّة';

  @override
  String get refundStatusPending => 'قيد التنفيذ';

  @override
  String get refundStatusSucceeded => 'تم';

  @override
  String get refundStatusFailed => 'فشل';

  @override
  String get payoutTitle => 'حساب الدفع';

  @override
  String get payoutHeadline => 'استلام مدفوعاتك';

  @override
  String get payoutReadyBody => 'حسابك جاهز: يمكن تحويل أرباحك.';

  @override
  String get payoutNotReadyBody =>
      'أعدّ حساب الدفع لتتم دعوتك إلى إنتاجات وتستلم أرباحك.';

  @override
  String get payoutCheckDetails => 'المعلومات المرسلة';

  @override
  String get payoutCheckCharges => 'تم التحقق من الحساب';

  @override
  String get payoutCheckPayouts => 'التحويلات مفعّلة';

  @override
  String get payoutStart => 'إعداد حسابي';

  @override
  String get payoutContinue => 'متابعة الإعداد';

  @override
  String get payoutRefresh => 'تحديث';

  @override
  String get payoutOpened =>
      'فُتحت صفحة الإعداد. عُد إلى هنا بعدها لتحديث الحالة.';

  @override
  String get payoutStatusNotStarted => 'غير معدّ';

  @override
  String get payoutStatusPending => 'قيد التنفيذ';

  @override
  String get payoutStatusComplete => 'نشط';

  @override
  String get payoutStatusRestricted => 'مقيَّد';

  @override
  String get payoutBannerTitle => 'حساب الدفع يحتاج إلى إعداد';

  @override
  String get payoutBannerBody =>
      'بدون حساب دفع نشط، لا يمكن دعوتك ولا الدفع لك.';

  @override
  String get payoutBannerAction => 'إعداد';

  @override
  String get errorPaymentAlreadyProcessed => 'تم هذا الدفع بالفعل.';

  @override
  String get errorBookingNotReadyForPayment =>
      'يجب أن يقبل جميع المبدعين قبل الدفع.';

  @override
  String get errorPaymentsNotConfigured =>
      'لم تُعدّ المدفوعات بعد. أعد المحاولة لاحقًا.';

  @override
  String get errorPaymentProviderUnavailable =>
      'خدمة الدفع غير متاحة مؤقتًا. أعد المحاولة بعد قليل.';

  @override
  String get errorPaymentRejected => 'تم رفض الدفع. تحقق من وسيلة الدفع.';

  @override
  String get errorPayoutAccountNotReady => 'حساب الدفع لأحد المبدعين غير جاهز.';

  @override
  String get errorNoPayment => 'لا يوجد أي دفع لهذا الحجز.';

  @override
  String get errorFundsFrozen => 'الأموال مجمّدة أثناء النزاع.';

  @override
  String get deliveryTitle => 'التسليمات';

  @override
  String get deliveryNone => 'لا توجد تسليمات حتى الآن.';

  @override
  String get deliveryStatusPending => 'بانتظار التسليم';

  @override
  String get deliveryStatusUnderReview => 'قيد المراجعة';

  @override
  String get deliveryStatusApproved => 'معتمد';

  @override
  String get deliveryStatusRevision => 'مطلوب تعديل';

  @override
  String get deliveryStatusUnknown => 'حالة غير معروفة';

  @override
  String get deliverableDraft => 'مسودة';

  @override
  String get deliverableFinal => 'نهائي';

  @override
  String get deliverableRaw => 'خام';

  @override
  String get deliverableUnknown => 'ملف';

  @override
  String deliverySummaryBrand(int approved, int total) {
    return '$approved من $total تسليمات معتمدة';
  }

  @override
  String deliverySummaryToReview(int count) {
    return '$count بانتظار المراجعة';
  }

  @override
  String get deliveryViewAll => 'عرض التسليمات';

  @override
  String deliverySubmittedOn(String date) {
    return 'سُلِّم في $date';
  }

  @override
  String deliveryRevisionCount(int used, int max) {
    return 'التعديلات المستخدمة: $used من $max';
  }

  @override
  String deliveryYourComment(String comment) {
    return 'طلبك: $comment';
  }

  @override
  String get deliveryNoVisibleFile => 'لا يوجد ملف مرئي حاليًا.';

  @override
  String get deliveryWaitingCreator => 'بانتظار تسليم المبدع.';

  @override
  String get deliveryScanPending =>
      'الملفات قيد الفحص: ستتاح الموافقة فور التأكد من سلامتها.';

  @override
  String get deliveryRevisionLimit =>
      'تم بلوغ حد التعديلات: وافق أو تفاوض مع المبدع أو أبلغ عن مشكلة.';

  @override
  String get deliveryApprove => 'موافقة';

  @override
  String get deliveryApproveTitle => 'الموافقة على هذا التسليم؟';

  @override
  String deliveryApproveBody(String name) {
    return 'تعتمد عمل $name. ستُحرَّر له حصته من الدفع وهذا الإجراء نهائي.';
  }

  @override
  String get deliveryRequestRevision => 'طلب تعديل';

  @override
  String get deliveryRevisionTitle => 'طلب تعديل';

  @override
  String get deliveryRevisionHint => 'ما الذي يجب تغييره';

  @override
  String get deliveryRevisionRequired => 'اشرح ما الذي يجب تغييره.';

  @override
  String get deliveryRevisionSend => 'إرسال الطلب';

  @override
  String deliveryFileOpen(String type) {
    return 'فتح الملف $type';
  }

  @override
  String get deliveryFileScanning => 'جارٍ فحص الملف…';

  @override
  String get deliveryFileBlocked => 'تم حظر الملف: لم يجتز الفحص.';

  @override
  String get deliverTitle => 'تسليمي';

  @override
  String get deliverMyDelivery => 'التسليم';

  @override
  String get deliverNone => 'لا يُنتظر أي تسليم حاليًا.';

  @override
  String get deliverAction => 'تسليم ملفاتي';

  @override
  String get deliverViewMine => 'عرض تسليمي';

  @override
  String get deliverTypesHelp =>
      'مسودة: لإبداء الرأي. نهائي: التسليم الأخير. خام: الملفات المصدرية، تراها العلامة التجارية بعد تحرير حصتك. أضف مسودة أو ملفًا نهائيًا واحدًا على الأقل.';

  @override
  String get deliverAddFiles => 'إضافة ملفات';

  @override
  String get deliverRemove => 'إزالة الملف';

  @override
  String get deliverUploaded => 'تم الإرسال';

  @override
  String get deliverWaitUploads => 'انتظر انتهاء الإرسال قبل التقديم.';

  @override
  String get deliverNeedsReviewable =>
      'أضف ملفًا واحدًا على الأقل من نوع مسودة أو نهائي: لا يمكن مراجعة الملفات الخام وحدها.';

  @override
  String deliverTooMany(int max) {
    return '$max ملفًا كحد أقصى في كل تسليم.';
  }

  @override
  String get deliverSubmit => 'تقديم التسليم';

  @override
  String get deliverSubmitTitle => 'تقديم التسليم؟';

  @override
  String get deliverSubmitBody =>
      'ستتمكن العلامة التجارية من مراجعة ملفاتك. لن تتمكن من إضافة المزيد قبل ردها.';

  @override
  String get deliverUnderReview => 'تسليمك قيد المراجعة لدى العلامة التجارية.';

  @override
  String get deliverApproved => 'تمت الموافقة على تسليمك.';

  @override
  String get deliverRevisionAsked => 'تطلب العلامة التجارية تعديلًا';

  @override
  String get reviewTitle => 'إضافة تقييم';

  @override
  String get reviewOpenAction => 'إضافة تقييم';

  @override
  String get reviewBrand => 'العلامة التجارية';

  @override
  String get reviewBrandIntro => 'قيّم مبدعي هذا الإنتاج.';

  @override
  String get reviewCreatorIntro => 'قيّم تعاونك مع العلامة التجارية.';

  @override
  String reviewStars(int count) {
    return '$count من 5';
  }

  @override
  String get reviewRatingRequired => 'اختر تقييمًا من 1 إلى 5.';

  @override
  String get reviewComment => 'تعليق (اختياري)';

  @override
  String get reviewSend => 'إرسال التقييم';

  @override
  String get reviewDone => 'تم إرسال التقييم، شكرًا.';

  @override
  String get reviewAlready => 'لقد قيّمت من قبل.';

  @override
  String get disputeOpenAction => 'الإبلاغ عن مشكلة';

  @override
  String get disputeTitle => 'فتح نزاع';

  @override
  String get disputeBody =>
      'يجمّد النزاع الأموال حتى يصدر فريق YouGC قراره. حاول أولًا التحدث عن الأمر في المحادثة.';

  @override
  String get disputeReason => 'صف المشكلة';

  @override
  String get disputeReasonRequired => 'صف المشكلة لفتح نزاع.';

  @override
  String get disputeSubmit => 'فتح النزاع';

  @override
  String get disputeBack => 'رجوع';

  @override
  String get errorDeliveryNotOpen => 'لم يعد هذا التسليم يقبل ملفات.';

  @override
  String get errorBookingNotActive => 'لم يعد هذا الحجز نشطًا.';

  @override
  String get errorNothingToReview =>
      'أضف ملفًا واحدًا على الأقل من نوع مسودة أو نهائي.';

  @override
  String get errorRevisionLimit => 'تم بلوغ عدد التعديلات المشمولة.';

  @override
  String get errorFileAlreadySubmitted => 'تم إرسال هذا الملف بالفعل.';

  @override
  String get errorDisputeAlreadyOpen => 'يوجد نزاع مفتوح بالفعل على هذا الحجز.';

  @override
  String get errorBookingNotCompleted =>
      'هذا الإجراء متاح فقط بعد اكتمال الحجز (التقييمات، الإكراميات).';

  @override
  String get errorReviewAlreadyPosted => 'لقد قيّمت من قبل.';

  @override
  String get ugcObjectiveAwareness => 'الشهرة';

  @override
  String get ugcObjectiveAwarenessHint =>
      'التعريف بالعلامة التجارية لأكبر عدد ممكن.';

  @override
  String get ugcObjectiveUgcCreation => 'إنشاء المحتوى';

  @override
  String get ugcObjectiveUgcCreationHint =>
      'الحصول على فيديوهات أصيلة لإعادة استخدامها في إعلاناتك.';

  @override
  String get ugcObjectiveConversions => 'المبيعات';

  @override
  String get ugcObjectiveConversionsHint => 'جلب الزيارات والمشتريات.';

  @override
  String get ugcObjectiveEvent => 'فعالية';

  @override
  String get ugcObjectiveEventHint =>
      'الإعلان عن إطلاق أو افتتاح أو فعالية أو تغطيتها.';

  @override
  String get ugcObjectiveSeeding => 'إرسال المنتجات';

  @override
  String get ugcObjectiveSeedingHint =>
      'إرسال منتجاتك إلى مبدعين يتحدثون عنها.';

  @override
  String get ugcObjectiveUnknown => 'هدف غير معروف';

  @override
  String get ugcStatusSetup => 'قيد الإعداد';

  @override
  String get ugcStatusMatching => 'اختيار المبدعين';

  @override
  String get ugcStatusActive => 'جارية';

  @override
  String get ugcStatusReviewing => 'اعتماد المحتوى';

  @override
  String get ugcStatusCompleted => 'مكتملة';

  @override
  String get ugcStatusCancelled => 'ملغاة';

  @override
  String get ugcStatusUnknown => 'حالة غير معروفة';

  @override
  String get ugcCreatorPending => 'تم إرسال العرض';

  @override
  String get ugcCreatorAccepted => 'تم القبول';

  @override
  String get ugcCreatorDeclined => 'تم الرفض';

  @override
  String get ugcCreatorReplaced => 'تم الاستبدال';

  @override
  String get ugcCreatorDelivered => 'تم تسليم المحتوى';

  @override
  String get ugcCreatorPaid => 'تم الدفع';

  @override
  String get ugcCreatorRemoved => 'تمت الإزالة';

  @override
  String get ugcCreatorUnknown => 'حالة غير معروفة';

  @override
  String get ugcDeliverablePending => 'بانتظار الاعتماد';

  @override
  String get ugcDeliverableRevision => 'مطلوب تعديل';

  @override
  String get ugcDeliverableApproved => 'معتمد';

  @override
  String get ugcWizardTitleNew => 'حملة UGC جديدة';

  @override
  String get ugcWizardTitleEdit => 'تعديل الحملة';

  @override
  String get ugcWizardExit => 'الخروج من المساعد';

  @override
  String ugcWizardProgress(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get ugcWizardBack => 'رجوع';

  @override
  String get ugcWizardContinue => 'متابعة';

  @override
  String get ugcCreate => 'إنشاء الحملة';

  @override
  String get ugcSave => 'حفظ';

  @override
  String get ugcAdd => 'إضافة';

  @override
  String get ugcStepObjectiveTitle => 'ما هدفك؟';

  @override
  String get ugcStepObjectiveHint => 'سمِّ الحملة واختر ما تريد تحقيقه.';

  @override
  String get ugcFieldName => 'اسم الحملة';

  @override
  String get ugcStepProductTitle => 'ما المنتج الذي تبرزه؟';

  @override
  String get ugcStepProductHint => 'سيقرأ المبدعون هذا الوصف.';

  @override
  String get ugcFieldProductType => 'نوع المنتج';

  @override
  String get ugcFieldProductDescription => 'الوصف (اختياري)';

  @override
  String get ugcFieldShips => 'أرسل المنتج إلى المبدعين';

  @override
  String get ugcFieldShipsHint => 'يفعّل تتبع الشحن والاستلام.';

  @override
  String get ugcStepPlatformsTitle => 'أين سيتم النشر؟';

  @override
  String get ugcStepPlatformsHint => 'اختر شبكة واحدة على الأقل.';

  @override
  String get ugcFieldFormats => 'الصيغ';

  @override
  String get ugcFormatAdd => 'إضافة صيغة';

  @override
  String get ugcStepToneTitle => 'النبرة والبلدان المستهدفة';

  @override
  String get ugcStepToneHint => 'اختياري: يساعد في إيجاد المبدعين المناسبين.';

  @override
  String get ugcFieldTone => 'النبرة';

  @override
  String get ugcFieldCountries => 'البلدان المستهدفة';

  @override
  String get ugcStepDatesTitle => 'التواريخ';

  @override
  String get ugcStepDatesHint => 'اختياري: فترة النشر المرغوبة.';

  @override
  String ugcDatesRange(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String get ugcDatesNone => 'بدون تواريخ';

  @override
  String get ugcDatesPick => 'اختيار الفترة';

  @override
  String get ugcDatesClear => 'إزالة التواريخ';

  @override
  String get ugcStepSizeTitle => 'ما حجم الحملة؟';

  @override
  String get ugcStepSizeHint =>
      'حدّد مقدارًا واحدًا فقط: يحسب الخادم المقدارين الآخرين.';

  @override
  String get ugcSizeCreators => 'عدد المبدعين';

  @override
  String get ugcSizeBudget => 'الميزانية الإجمالية';

  @override
  String get ugcSizeReach => 'الوصول المستهدف';

  @override
  String get ugcEstimate => 'تقدير';

  @override
  String get ugcPlanTitle => 'الخطة المقدَّرة';

  @override
  String get ugcPlanCreators => 'المبدعون';

  @override
  String get ugcPlanBudget => 'الميزانية';

  @override
  String get ugcPlanReach => 'الوصول المقدَّر';

  @override
  String get ugcPlanAvgPrice => 'متوسط السعر لكل فيديو';

  @override
  String get ugcPlanAvgViews => 'متوسط المشاهدات لكل فيديو';

  @override
  String get ugcPlanPool => 'تقدير مبني على مبدعي المنصة.';

  @override
  String get ugcPlanDefault =>
      'تقدير إرشادي: عدد قليل من المبدعين مطابق حتى الآن.';

  @override
  String get ugcStepRecapTitle => 'الملخّص';

  @override
  String get ugcStepRecapHint =>
      'تحقق قبل الإنشاء. يمكنك التعديل ما دامت الحملة لم تنطلق.';

  @override
  String get ugcRecapObjective => 'الهدف';

  @override
  String get ugcCampaignsTitle => 'حملاتي UGC';

  @override
  String get ugcCampaignNew => 'حملة UGC جديدة';

  @override
  String get ugcCampaignsEmpty => 'لا توجد حملات';

  @override
  String get ugcCampaignsEmptyHint =>
      'أطلق حملة لتحصل على فيديوهات من المبدعين.';

  @override
  String get ugcCampaignUnnamed => 'حملة بلا اسم';

  @override
  String get ugcCampaignTitle => 'الحملة';

  @override
  String get ugcCampaignOpen => 'عرض الحملة';

  @override
  String ugcCreatorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مبدع',
      many: '$count مبدعًا',
      few: '$count مبدعين',
      two: 'مبدعان',
      one: 'مبدع واحد',
    );
    return '$_temp0';
  }

  @override
  String get ugcStepEditAnswers => 'تعديل إجاباتي';

  @override
  String get ugcStatCommitted => 'المبلغ الملتزم به';

  @override
  String get ugcStatEscrowed => 'أموال في حساب الضمان';

  @override
  String get ugcStatReleased => 'المحرَّر للمبدعين';

  @override
  String get ugcStatTargetReach => 'الوصول المستهدف';

  @override
  String get ugcStatOffersQueued => 'عروض بانتظار الإرسال';

  @override
  String get ugcStatOffersSent => 'العروض المرسلة';

  @override
  String get ugcStatToReview => 'محتوى بانتظار الاعتماد';

  @override
  String ugcStatProgress(int percent) {
    return '$percent %';
  }

  @override
  String get ugcCreatorsTitle => 'المبدعون';

  @override
  String get ugcCreatorsEmpty => 'لا يوجد مبدعون حاليًا.';

  @override
  String ugcDeadline(String date) {
    return 'الموعد النهائي: $date';
  }

  @override
  String get ugcHistoryTitle => 'السجل';

  @override
  String ugcHistoryChange(String from, String to) {
    return '$from ← $to';
  }

  @override
  String get ugcCancel => 'إلغاء الحملة';

  @override
  String get ugcCancelTitle => 'إلغاء هذه الحملة؟';

  @override
  String get ugcCancelBody =>
      'تُسحب العروض الجارية. يردّ الخادم الإيداع، إن وُجد، بعد خصم رسوم المعالجة.';

  @override
  String get ugcCancelReason => 'السبب (اختياري)';

  @override
  String get ugcCancelConfirm => 'إلغاء الحملة';

  @override
  String get ugcOffersTitle => 'إرسال العروض';

  @override
  String get ugcOffersBody =>
      'يتلقى المبدعون المختارون عروضهم؛ وتُرسل على دفعات حتى لا يُرهَق المبدعون.';

  @override
  String ugcOffersQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عرض بانتظار الإرسال',
      many: '$count عرضًا بانتظار الإرسال',
      few: '$count عروض بانتظار الإرسال',
      two: 'عرضان بانتظار الإرسال',
      one: 'عرض واحد بانتظار الإرسال',
    );
    return '$_temp0';
  }

  @override
  String get ugcOffersSend => 'إرسال العروض';

  @override
  String get ugcPayWaiting =>
      'سيصبح الدفع ممكنًا بمجرد قبول مبدع واحد على الأقل لعرضه.';

  @override
  String get ugcBriefTitle => 'ملخّص الحملة';

  @override
  String get ugcBriefIntro =>
      'الملخّص هو ما يقرؤه المبدعون قبل القبول. دع الذكاء الاصطناعي يكتبه انطلاقًا من إجاباتك ثم عدّله.';

  @override
  String get ugcBriefGenerate => 'إنشاء بالذكاء الاصطناعي';

  @override
  String get ugcBriefWrite => 'أكتبه بنفسي';

  @override
  String get ugcBriefRegenerate => 'إعادة الإنشاء بالذكاء الاصطناعي';

  @override
  String get ugcBriefRegenerateTitle => 'إعادة إنشاء الملخّص؟';

  @override
  String get ugcBriefRegenerateBody => 'سيُستبدل الملخّص الحالي بنسخة جديدة.';

  @override
  String get ugcBriefByAi => 'كتبه الذكاء الاصطناعي، وقابل للتعديل.';

  @override
  String get ugcBriefManual => 'كتبته أنت.';

  @override
  String get ugcBriefLocked => 'أُرسلت العروض: لم يعد الملخّص قابلًا للتعديل.';

  @override
  String get ugcBriefText => 'نص الملخّص';

  @override
  String get ugcBriefGuidelines => 'التعليمات';

  @override
  String get ugcBriefDeliverables => 'المحتوى المطلوب';

  @override
  String get ugcBriefAddDeliverable => 'إضافة محتوى';

  @override
  String get ugcBriefRemoveDeliverable => 'إزالة هذا المحتوى';

  @override
  String get ugcBriefFormat => 'الصيغة (مثل فيديو عمودي)';

  @override
  String get ugcBriefCount => 'العدد';

  @override
  String get ugcBriefDuration => 'المدة (بالثواني)';

  @override
  String get ugcBriefSaved => 'تم حفظ الملخّص.';

  @override
  String get ugcBriefContinue => 'المتابعة إلى الاختيار';

  @override
  String get ugcShortlistTitle => 'اختيار المبدعين';

  @override
  String ugcShortlistTarget(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مبدع',
      many: '$count مبدعًا',
      few: '$count مبدعين',
      two: 'مبدعان',
      one: 'مبدع واحد',
    );
    return 'الهدف: $_temp0';
  }

  @override
  String get ugcShortlistByAi =>
      'ترتيب بالذكاء الاصطناعي حسب الملاءمة لعلامتك التجارية.';

  @override
  String get ugcShortlistByRules => 'ترتيب حسب الملاءمة لعلامتك التجارية.';

  @override
  String get ugcShortlistDone => 'تم تأكيد الاختيار بالفعل.';

  @override
  String get ugcShortlistEmpty => 'لا يوجد مبدعون متاحون';

  @override
  String get ugcShortlistEmptyHint =>
      'عدّل معاييرك (الشبكات، البلدان) لتوسيع البحث.';

  @override
  String ugcShortlistConfirm(int count) {
    return 'تأكيد اختياري ($count)';
  }

  @override
  String get ugcShortlistAuto => 'اختيار الأفضل تلقائيًا';

  @override
  String ugcAvgViews(String views) {
    return '$views مشاهدة في المتوسط';
  }

  @override
  String ugcEngagement(String rate) {
    return '$rate تفاعل';
  }

  @override
  String ugcPricePerVideo(String price) {
    return '$price لكل فيديو';
  }

  @override
  String ugcBrandFit(String score) {
    return 'الملاءمة مع العلامة التجارية: $score';
  }

  @override
  String get ugcContentsTitle => 'المحتوى';

  @override
  String get ugcContentsNone => 'لا يوجد محتوى مرفوع حاليًا.';

  @override
  String get ugcContentsNoneYet => 'لم ترفع أي شيء بعد.';

  @override
  String get ugcApproveTitle => 'الموافقة على هذا المحتوى؟';

  @override
  String get ugcApproveDraftBody =>
      'سيتمكن المبدع من رفع النسخة النهائية. لا يُدفع أي شيء في هذه المرحلة.';

  @override
  String get ugcUploadTitle => 'رفع محتوى';

  @override
  String get ugcUploadHint =>
      'مسودة للاعتماد، ثم نسخة نهائية. تبقى الملفات الخام مخفية عن العلامة التجارية حتى تحرير حصتك.';

  @override
  String get ugcUploadPick => 'اختيار ملف';

  @override
  String get ugcUploading => 'جارٍ الإرسال';

  @override
  String get ugcUploadDone => 'تم رفع المحتوى.';

  @override
  String get ugcInsightsTitle => 'النتائج';

  @override
  String get ugcInsightsOverview => 'نظرة عامة';

  @override
  String get ugcInsightsEmpty => 'لم تُدخَل أي إحصاءات حتى الآن.';

  @override
  String get ugcInsightsEstimated =>
      'تكلفة الألف ظهور وقيمة الوسائط وعائد الاستثمار تقديرات من الخادم.';

  @override
  String get ugcInsightsRanking => 'ترتيب المبدعين';

  @override
  String get ugcInsightReporting => 'المبدعون الذين أدخلوا نتائجهم';

  @override
  String ugcInsightReportingValue(int reporting, int total) {
    return '$reporting من $total';
  }

  @override
  String get ugcInsightViews => 'المشاهدات';

  @override
  String get ugcInsightLikes => 'الإعجابات';

  @override
  String get ugcInsightComments => 'التعليقات';

  @override
  String get ugcInsightShares => 'المشاركات';

  @override
  String get ugcInsightSaves => 'الحفظ';

  @override
  String get ugcInsightEngagement => 'التفاعل';

  @override
  String get ugcInsightSpend => 'الإنفاق المصرَّح به';

  @override
  String get ugcInsightCpm => 'تكلفة الألف ظهور';

  @override
  String get ugcInsightBenchmarkCpm => 'تكلفة الألف ظهور المرجعية';

  @override
  String get ugcInsightMediaValue => 'القيمة الإعلامية المقدَّرة';

  @override
  String get ugcInsightRoi => 'عائد الاستثمار المقدَّر';

  @override
  String get ugcInsightReachAchieved => 'الوصول المحقَّق';

  @override
  String ugcInsightViewsCount(String count) {
    return '$count مشاهدة';
  }

  @override
  String ugcInsightCpmValue(String value) {
    return 'تكلفة الألف ظهور $value';
  }

  @override
  String get ugcInsightRecord => 'إدخال الإحصاءات';

  @override
  String get ugcInsightHistory => 'سجل الإحصاءات';

  @override
  String get ugcInsightFormTitle => 'إحصاءات المحتوى المنشور';

  @override
  String get ugcInsightFormHint => 'أدخل رابط المنشور وأرقامه الحالية.';

  @override
  String get ugcInsightPostUrl => 'رابط المنشور';

  @override
  String get ugcInsightSave => 'حفظ';

  @override
  String get ugcReportTitle => 'تقرير الحملة';

  @override
  String get ugcReportPdf => 'تنزيل PDF';

  @override
  String get ugcReportCsv => 'تنزيل CSV';

  @override
  String get ugcReportSaved => 'تم حفظ التقرير.';

  @override
  String get ugcOffersMineTitle => 'عروض حملاتي';

  @override
  String get ugcOffersEmpty => 'لا توجد عروض';

  @override
  String get ugcOffersEmptyHint =>
      'أكمل ملف UGC الخاص بك لتتلقى عروضًا من العلامات التجارية.';

  @override
  String get ugcOfferTitle => 'عرض حملة';

  @override
  String get ugcOfferNotFound => 'هذا العرض غير موجود.';

  @override
  String get ugcOfferBrand => 'العلامة التجارية';

  @override
  String get ugcOfferPrice => 'أجرك';

  @override
  String get ugcOfferDeadline => 'التسليم قبل';

  @override
  String get ugcOfferExpires => 'العرض ساري حتى';

  @override
  String ugcOfferExpiresOn(String date) {
    return 'ساري حتى $date';
  }

  @override
  String get ugcOfferShips => 'سترسل لك العلامة التجارية المنتج.';

  @override
  String get ugcOfferAccept => 'قبول العرض';

  @override
  String get ugcOfferDecline => 'رفض';

  @override
  String get ugcOfferDeclineTitle => 'رفض هذا العرض؟';

  @override
  String get ugcOfferDeclineBody =>
      'هذا القرار نهائي: ستعرض العلامة التجارية الدور على مبدع آخر.';

  @override
  String get ugcProfileTitle => 'ملف UGC';

  @override
  String get ugcProfileLinkHint => 'الشبكة والجمهور وسعر الفيديو';

  @override
  String get ugcProfileIntro =>
      'تُستخدم هذه المعلومات لاقتراح الحملات المناسبة لك. تحسب المنصة فئتك ودرجاتك.';

  @override
  String get ugcProfileHandle => 'معرّف الحساب';

  @override
  String get ugcProfileAvgViews => 'متوسط المشاهدات لكل فيديو';

  @override
  String get ugcProfileEngagement => 'معدل التفاعل (%)';

  @override
  String get ugcProfileEngagementHint => 'مثلًا 4.5';

  @override
  String get ugcProfileFrequency => 'المنشورات في الأسبوع (اختياري)';

  @override
  String get ugcProfilePrice => 'سعر الفيديو';

  @override
  String get ugcProfileAcceptsPaid => 'أقبل المهام المدفوعة';

  @override
  String get ugcProfileAcceptsGifted => 'أقبل المنتجات المجانية';

  @override
  String get ugcProfileAcceptsGiftedHint => 'إرسال منتج مقابل محتوى.';

  @override
  String get ugcProfileCategories => 'الفئات (5 كحد أقصى)';

  @override
  String get ugcProfileTags => 'الأساليب والصيغ (15 كحد أقصى)';

  @override
  String get ugcProfileSaved => 'تم حفظ ملف UGC.';

  @override
  String ugcProfileTier(String tier) {
    return 'الفئة: $tier';
  }

  @override
  String ugcProfileScore(String score) {
    return 'درجة الأداء: $score';
  }

  @override
  String ugcProfileReliability(String score) {
    return 'الموثوقية: $score';
  }

  @override
  String ugcProfileDeliveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return 'متوسط مدة التسليم: $_temp0';
  }

  @override
  String get errorCampaignNotEditable => 'لم تعد الحملة قابلة للتعديل.';

  @override
  String get errorCampaignNotMatching =>
      'الحملة ليست في مرحلة اختيار المبدعين.';

  @override
  String get errorCampaignNotActive => 'الحملة غير نشطة.';

  @override
  String get errorCampaignNotReadyForPayment =>
      'لم يقبل أي مبدع بعد: الدفع غير ممكن.';

  @override
  String get errorCreatorsOutOfRange => 'عدد المبدعين خارج الحدود المسموح بها.';

  @override
  String get errorUgcBudgetExceeded => 'ستتجاوز الميزانية الحد.';

  @override
  String get errorBriefRequired => 'اكتب الملخّص أو أنشئه قبل المتابعة.';

  @override
  String get errorShortlistInvalid =>
      'لم يعد هذا الاختيار صالحًا: أحد المبدعين لم يعد متاحًا.';

  @override
  String get errorShortlistAlreadyComplete => 'تم تأكيد الاختيار بالفعل.';

  @override
  String get errorNotEnoughCreators =>
      'لا يوجد عدد كافٍ من المبدعين المتاحين لهذه الحملة.';

  @override
  String get errorOfferNotOpen => 'لم يعد هذا العرض مفتوحًا.';

  @override
  String get errorOfferExpired => 'انتهت صلاحية هذا العرض.';

  @override
  String get errorNotDeliverable => 'هذا العرض لا يقبل محتوى حاليًا.';

  @override
  String get errorDraftAfterFinal => 'لا يمكن رفع مسودة بعد النسخة النهائية.';

  @override
  String get errorDraftNotApproved => 'يجب اعتماد المسودة قبل النسخة النهائية.';

  @override
  String get errorDeliverableNotOpen => 'هذا المحتوى لا ينتظر نسخة جديدة.';

  @override
  String get errorRawNotReviewed => 'لا يتم اعتماد الملفات الخام.';

  @override
  String get errorProductNotReceived => 'ستتمكن من التسليم بعد استلام المنتج.';

  @override
  String get errorInconsistentMetrics => 'هذه الأرقام غير متسقة: تحقق منها.';

  @override
  String get errorContentNotPublished => 'المحتوى لم يُنشر بعد.';

  @override
  String get errorUgcProfileInvalid =>
      'ملف غير صالح: فئة أو أسلوب أو جمهور غير معروف.';

  @override
  String get shippingTitle => 'شحن المنتج';

  @override
  String get shippingStatusToShip => 'بانتظار الشحن';

  @override
  String get shippingStatusShipped => 'تم الشحن';

  @override
  String get shippingStatusDelivered => 'تم التسليم';

  @override
  String get shippingStatusReceived => 'تم الاستلام';

  @override
  String get shippingStatusLost => 'مفقود';

  @override
  String get shippingAddressLabel => 'عنوان التسليم';

  @override
  String get shippingAddressHint =>
      'الاسم، الشارع، الرمز البريدي، المدينة، البلد';

  @override
  String get shippingAddressPrivacy => 'لا يرى عنوانك سوى العلامة التجارية.';

  @override
  String get shippingAddressSave => 'حفظ عنواني';

  @override
  String get shippingAddressSaved => 'تم حفظ العنوان.';

  @override
  String get shippingAddressRequired => 'أدخل عنوانك.';

  @override
  String get shippingWaitingAddress => 'لم يحدد المبدع عنوانه بعد.';

  @override
  String get shippingWaitingProduct => 'ستشحن لك العلامة التجارية المنتج.';

  @override
  String get shippingCarrier => 'شركة الشحن';

  @override
  String get shippingTracking => 'رقم التتبع';

  @override
  String get shippingFieldsRequired => 'أدخل شركة الشحن ورقم التتبع.';

  @override
  String get shippingShipAction => 'وضع علامة «تم الشحن»';

  @override
  String get shippingMarkDelivered => 'وضع علامة «تم التسليم»';

  @override
  String get shippingMarkLost => 'الإبلاغ عن فقدان الطرد';

  @override
  String get shippingLostTitle => 'الإبلاغ عن فقدان الطرد؟';

  @override
  String get shippingLostBody => 'سيُعلَّم الطرد كمفقود لهذا المبدع.';

  @override
  String get shippingReceivedAction => 'استلمت المنتج';

  @override
  String get shippingReceivedHint => 'تبدأ مهلة التسليم عند تأكيد الاستلام.';

  @override
  String get shippingLostCreator =>
      'تم الإبلاغ عن فقدان الطرد. راسل العلامة التجارية عبر المراسلة.';

  @override
  String shippingTrackingLine(String carrier, String tracking) {
    return '$carrier · تتبع $tracking';
  }

  @override
  String shippingShippedOn(String date) {
    return 'شُحن في $date';
  }

  @override
  String shippingReceivedOn(String date) {
    return 'استُلم في $date';
  }

  @override
  String get shippingUploadLocked => 'يُفتح رفع المحتوى بعد استلام المنتج.';

  @override
  String get errorAddressMissing => 'لم يحدد المبدع عنوانه بعد.';

  @override
  String get errorShippingClosed => 'أُغلق الشحن: لم يعد قابلًا للتعديل.';

  @override
  String get errorShippingNotAvailable => 'خطوة الشحن هذه غير ممكنة حاليًا.';

  @override
  String get errorNoShippingRequired => 'هذه الحملة لا تتضمن شحن منتج.';

  @override
  String get navAdminPayments => 'المدفوعات';

  @override
  String get navAdminDisputes => 'النزاعات';

  @override
  String get navAdminMore => 'المزيد';

  @override
  String get adminFilterAll => 'الكل';

  @override
  String get adminReasonRequired => 'اذكر السبب.';

  @override
  String get adminDashboardUsers => 'المستخدمون';

  @override
  String get adminDashboardPendingCreators => 'مبدعون بانتظار الاعتماد';

  @override
  String get adminDashboardOpenDisputes => 'نزاعات مفتوحة';

  @override
  String get adminDashboardEscrowed => 'أموال في حساب الضمان';

  @override
  String get adminDashboardReleased => 'أموال محوَّلة';

  @override
  String get adminDashboardRevenue => 'إيرادات المنصة';

  @override
  String get adminDashboardRefunded => 'المبالغ المستردة';

  @override
  String get adminDashboardBookings => 'الحجوزات حسب الحالة';

  @override
  String get adminDashboardPayments => 'المدفوعات حسب الحالة';

  @override
  String adminCount(String label, int count) {
    return '$label: $count';
  }

  @override
  String get adminCreatorsEmpty => 'لا يوجد مبدعون في هذه الحالة.';

  @override
  String get adminCreatorApprove => 'اعتماد';

  @override
  String get adminCreatorReject => 'رفض';

  @override
  String get adminCreatorApproveTitle => 'اعتماد هذا المبدع؟';

  @override
  String get adminCreatorApproveBody => 'سيتمكن من تلقي الدعوات والعروض.';

  @override
  String get adminCreatorRejectTitle => 'رفض هذا المبدع؟';

  @override
  String get adminCreatorRejectReason => 'سبب الرفض';

  @override
  String adminCreatorSubtitle(String username, String role) {
    return '@$username · $role';
  }

  @override
  String get adminPaymentsEmpty => 'لا توجد مدفوعات.';

  @override
  String adminPaymentBooking(String id) {
    return 'الحجز $id';
  }

  @override
  String get adminPaymentAmount => 'المبلغ';

  @override
  String get adminPaymentFee => 'رسوم المنصة';

  @override
  String get adminPaymentBalance => 'المتبقي في حساب الضمان';

  @override
  String adminPaymentPaidOn(String date) {
    return 'دُفع في $date';
  }

  @override
  String get adminRefundAction => 'استرداد';

  @override
  String get adminRefundTitle => 'استرداد المبلغ للعلامة التجارية';

  @override
  String get adminRefundBody =>
      'بدون مبلغ، يُسترد كل ما بقي في حساب الضمان. يتحقق الخادم من الرصيد.';

  @override
  String get adminRefundAmount => 'المبلغ (اختياري)';

  @override
  String get adminRefundAmountInvalid => 'مبلغ غير صالح.';

  @override
  String get adminRefundReason => 'السبب (اختياري)';

  @override
  String get adminRefundConfirm => 'تأكيد الاسترداد';

  @override
  String adminRefundResult(String status, String amount) {
    return 'الاسترداد $status: $amount';
  }

  @override
  String get adminDisputesEmpty => 'لا توجد نزاعات.';

  @override
  String get adminDisputeFilterOpen => 'قيد النظر';

  @override
  String get adminDisputeFilterResolved => 'تم الحسم';

  @override
  String get adminDisputeStatusOpen => 'مفتوح';

  @override
  String get adminDisputeStatusReview => 'قيد الفحص';

  @override
  String get adminDisputeStatusBrand => 'حُسم: العلامة التجارية';

  @override
  String get adminDisputeStatusCreator => 'حُسم: المبدع';

  @override
  String get adminDisputeStatusSplit => 'مقسَّم';

  @override
  String get adminDisputeTake => 'تولّي النزاع';

  @override
  String get adminDisputeResolve => 'حسم';

  @override
  String get adminDisputeResolveTitle => 'حسم النزاع';

  @override
  String get adminDisputeDecisionBrand => 'رد الأموال للعلامة التجارية';

  @override
  String get adminDisputeDecisionCreator => 'تحرير الأموال للمبدع';

  @override
  String get adminDisputeDecisionSplit => 'التقسيم بين الطرفين';

  @override
  String get adminDisputeShare => 'حصة العلامة التجارية (%)';

  @override
  String get adminDisputeShareHint => 'بين 0.01 و99.99؛ والباقي للمبدع.';

  @override
  String get adminDisputeShareInvalid => 'حصة غير صالحة (من 0.01 إلى 99.99).';

  @override
  String get adminDisputeResolution => 'قرار معلَّل';

  @override
  String get adminDisputeWarning =>
      'قرار نهائي: يردّ الخادم الأموال أو يحرّرها.';

  @override
  String get adminDisputeConfirm => 'تأكيد القرار';

  @override
  String adminDisputeReasonLine(String reason) {
    return 'السبب: $reason';
  }

  @override
  String adminDisputeResolutionLine(String text) {
    return 'القرار: $text';
  }

  @override
  String get adminDisputeTargetCampaign => 'حملة UGC';

  @override
  String get adminRemoveCreator => 'إزالة المبدع واسترداد المبلغ';

  @override
  String get adminRemoveTitle => 'إزالة هذا المبدع من الحملة؟';

  @override
  String get adminRemoveBody =>
      'تُرد حصته كاملة للعلامة التجارية دون رسوم. إجراء نهائي.';

  @override
  String get adminRemoveReason => 'سبب الإزالة';

  @override
  String get adminRemoveConfirm => 'إزالة واسترداد';

  @override
  String adminRemoveResult(String status, String amount) {
    return 'تمت إزالة المبدع. الاسترداد $status: $amount';
  }

  @override
  String get adminMoreTitle => 'المزيد';

  @override
  String get adminMoreCurated => 'طلبات حسب الطلب';

  @override
  String get adminMoreCuratedHint => 'تكوين فريق لطلب بنمط «حسب الطلب».';

  @override
  String get adminMoreCatalog => 'نطاقات الأسعار';

  @override
  String get adminMoreCatalogHint => 'الأسعار حسب الدور وفئة الميزانية.';

  @override
  String get adminMoreSettings => 'إعدادات العمل';

  @override
  String get adminMoreSettingsHint => 'العمولة والمهل والحدود…';

  @override
  String get adminMoreReports => 'البلاغات';

  @override
  String get adminMoreReportsHint => 'الرسائل ومعارض الأعمال المُبلَّغ عنها.';

  @override
  String get adminMoreFiles => 'الملفات';

  @override
  String get adminMoreFilesHint => 'حالة الفحص ضد الفيروسات.';

  @override
  String get adminMoreAudit => 'سجل التدقيق';

  @override
  String get adminMoreAuditHint => 'الإجراءات الحساسة، للقراءة فقط.';

  @override
  String get adminCuratedTitle => 'طلبات حسب الطلب';

  @override
  String get adminCuratedEmpty => 'لا توجد طلبات للمعالجة.';

  @override
  String get adminCuratedCreate => 'تكوين فريق';

  @override
  String get adminTeamTitle => 'فريق حسب الطلب';

  @override
  String get adminTeamName => 'اسم الفريق';

  @override
  String get adminTeamNameRequired => 'سمِّ الفريق.';

  @override
  String get adminTeamDescription => 'الوصف';

  @override
  String get adminTeamMoodboard => 'رابط لوحة الإلهام';

  @override
  String get adminTeamMembers => 'الأعضاء';

  @override
  String get adminTeamNoMembers => 'لا يوجد أعضاء حاليًا.';

  @override
  String get adminTeamNeedMembers => 'أضف مبدعًا واحدًا على الأقل.';

  @override
  String get adminTeamAddMember => 'إضافة مبدع';

  @override
  String get adminTeamPickTitle => 'اختيار مبدع';

  @override
  String get adminTeamPickEmpty => 'لا يوجد مبدع معتمد.';

  @override
  String get adminTeamRemoveMember => 'إزالة هذا العضو';

  @override
  String get adminTeamSave => 'إنشاء الفريق';

  @override
  String get adminTeamCreated => 'تم إنشاء الفريق.';

  @override
  String get adminCatalogTitle => 'نطاقات الأسعار';

  @override
  String get adminCatalogHint => 'نطاق واحد لكل دور ولكل فئة ميزانية.';

  @override
  String get adminCatalogMin => 'الحد الأدنى';

  @override
  String get adminCatalogMax => 'الحد الأقصى';

  @override
  String get adminCatalogSave => 'حفظ هذا الدور';

  @override
  String get adminCatalogSaved => 'تم حفظ النطاقات.';

  @override
  String get adminCatalogInvalid =>
      'تحقق من المبالغ: يجب ألا يتجاوز الحد الأدنى الحد الأقصى.';

  @override
  String get adminSettingsTitle => 'إعدادات العمل';

  @override
  String get adminSettingsHint =>
      'لا يعرض الخادم القيم الحالية: أدخل القيمة الجديدة. يُدقَّق كل تعديل.';

  @override
  String get adminSettingKey => 'الإعداد';

  @override
  String get adminSettingOther => 'إعداد آخر (المفتاح بدقة)';

  @override
  String get adminSettingOtherKey => 'مفتاح الإعداد';

  @override
  String get adminSettingValue => 'القيمة الجديدة';

  @override
  String get adminSettingValueRequired => 'أدخل قيمة.';

  @override
  String get adminSettingKeyRequired => 'أدخل مفتاح الإعداد.';

  @override
  String get adminSettingSave => 'حفظ الإعداد';

  @override
  String adminSettingSaved(String key, String value) {
    return 'تم حفظ الإعداد «$key»: $value.';
  }

  @override
  String get adminSettingInviteExpiry => 'مدة صلاحية الدعوة (بالساعات)';

  @override
  String get adminSettingMaxRevisions => 'الحد الأقصى للتعديلات لكل مخرَج';

  @override
  String get adminSettingAutoApprove => 'الموافقة التلقائية (بالأيام)';

  @override
  String get adminSettingPlatformFee => 'عمولة المنصة (%)';

  @override
  String get adminSettingCancellationFee => 'رسوم معالجة الإلغاء (%)';

  @override
  String get adminSettingDeadlineReminder =>
      'التذكير قبل الموعد النهائي (بالساعات)';

  @override
  String get adminSettingLoginAttempts => 'محاولات تسجيل الدخول قبل الحظر';

  @override
  String get adminSettingLoginLock => 'مدة الحظر (بالدقائق)';

  @override
  String get adminSettingBulkOffers => 'العروض المرسلة في الدقيقة';

  @override
  String get adminSettingAiEnabled =>
      'تفعيل مساعد الذكاء الاصطناعي (true أو false)';

  @override
  String get adminReportsTitle => 'البلاغات';

  @override
  String get adminReportsEmpty => 'لا توجد بلاغات.';

  @override
  String get adminReportStatusOpen => 'مفتوح';

  @override
  String get adminReportStatusActioned => 'تمت المعالجة';

  @override
  String get adminReportStatusDismissed => 'مرفوض';

  @override
  String get adminReportTargetMessage => 'رسالة';

  @override
  String get adminReportTargetPortfolio => 'عنصر من معرض الأعمال';

  @override
  String get adminReportDismiss => 'رفض';

  @override
  String get adminReportRemove => 'إزالة المحتوى';

  @override
  String get adminReportDismissTitle => 'رفض هذا البلاغ؟';

  @override
  String get adminReportRemoveTitle => 'إزالة المحتوى المُبلَّغ عنه؟';

  @override
  String get adminReportNote => 'ملاحظة';

  @override
  String get adminReportNoteRequired => 'السبب إلزامي لإزالة محتوى.';

  @override
  String adminReportNoteLine(String note) {
    return 'ملاحظة: $note';
  }

  @override
  String get adminFilesTitle => 'الملفات';

  @override
  String get adminFilesEmpty => 'لا توجد ملفات.';

  @override
  String get adminFileScanPending => 'في الانتظار';

  @override
  String get adminFileScanClean => 'سليم';

  @override
  String get adminFileScanInfected => 'مصاب';

  @override
  String get adminFileScanError => 'خطأ في الفحص';

  @override
  String get adminFileRescan => 'إعادة الفحص';

  @override
  String get adminFilePurposePortfolio => 'معرض الأعمال';

  @override
  String get adminFilePurposeDelivery => 'التسليم';

  @override
  String get adminFilePurposeUgc => 'محتوى UGC';

  @override
  String get adminFilePurposeChat => 'المراسلة';

  @override
  String get adminFilePurposeProject => 'المشروع';

  @override
  String adminFileSizeKb(String value) {
    return '$value ك.ب';
  }

  @override
  String adminFileSizeMb(String value) {
    return '$value م.ب';
  }

  @override
  String adminFileAttempts(int count) {
    return 'محاولات الفحص: $count';
  }

  @override
  String get adminAuditTitle => 'سجل التدقيق';

  @override
  String get adminAuditEmpty => 'لا توجد مدخلات.';

  @override
  String get adminAuditEntityType => 'نوع الكيان';

  @override
  String get adminAuditEntityId => 'معرّف الكيان';

  @override
  String get adminAuditFilter => 'تصفية';

  @override
  String get adminAuditClear => 'مسح التصفية';

  @override
  String get adminAuditBefore => 'قبل';

  @override
  String get adminAuditAfter => 'بعد';

  @override
  String adminAuditActor(String id) {
    return 'الفاعل $id';
  }

  @override
  String get errorNothingInEscrow => 'لم يبقَ شيء في حساب الضمان لاستردّه.';

  @override
  String get errorRefundExceedsBalance =>
      'المبلغ يتجاوز ما تبقى في حساب الضمان.';

  @override
  String get errorRefundFailed => 'فشل الاسترداد لدى مزوّد الدفع.';

  @override
  String get errorPaymentNotRefundable => 'لا يمكن استرداد هذا الدفع.';

  @override
  String get errorPaymentRefunded => 'تم استرداد هذا الدفع بالفعل.';

  @override
  String get errorDisputeResolved => 'تم حسم هذا النزاع بالفعل.';

  @override
  String get errorDisputeUnderReview => 'هذا النزاع قيد المعالجة بالفعل.';

  @override
  String get errorReportAlreadyResolved => 'تمت معالجة هذا البلاغ بالفعل.';

  @override
  String get errorContentRemoved => 'تمت إزالة هذا المحتوى بالفعل.';

  @override
  String get errorUgcCreatorRefunded => 'تم استرداد مبلغ هذا المبدع بالفعل.';

  @override
  String get errorAlreadyRemoved => 'أُزيل هذا المبدع من الحملة بالفعل.';

  @override
  String get errorInvalidArgument => 'الطلب غير صالح.';

  @override
  String get settingsPreferences => 'العرض';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageSystem => 'لغة النظام';

  @override
  String get settingsLanguageFr => 'Français';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsThemeSystem => 'النظام';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsMyAccount => 'معلوماتي';

  @override
  String get settingsMyAccountHint => 'الاسم الأول واللقب والهاتف.';

  @override
  String get settingsData => 'بياناتي';

  @override
  String get settingsExport => 'تنزيل بياناتي';

  @override
  String get settingsExportHint => 'ملف JSON يحتوي على جميع بياناتك الشخصية.';

  @override
  String get settingsExportDone => 'تم حفظ الملف.';

  @override
  String get settingsDanger => 'منطقة حساسة';

  @override
  String get settingsDelete => 'حذف حسابي';

  @override
  String get settingsDeleteTitle => 'حذف حسابك؟';

  @override
  String get settingsDeleteBody =>
      'سيُجهَّل حسابك: إجراء نهائي. يُرفض ما دامت هناك حجوزات أو حملات أو أموال جارية.';

  @override
  String get settingsDeletePassword => 'كلمة المرور للتأكيد';

  @override
  String get settingsDeleteConfirm => 'حذف نهائي';

  @override
  String get settingsDeleteBlocked => 'الحذف غير ممكن حاليًا:';

  @override
  String get accountObligationBookings => 'هناك حجوزات جارية.';

  @override
  String get accountObligationCampaigns => 'هناك حملات جارية.';

  @override
  String get accountObligationFunds => 'ما زالت هناك أموال في حساب الضمان.';

  @override
  String get accountObligationUnknown => 'هناك التزام جارٍ.';

  @override
  String get accountTitle => 'معلوماتي';

  @override
  String get accountFirstName => 'الاسم الأول';

  @override
  String get accountLastName => 'اللقب';

  @override
  String get accountPhone => 'الهاتف';

  @override
  String get accountSaved => 'تم حفظ المعلومات.';

  @override
  String get errorInvalidPassword => 'كلمة المرور غير صحيحة.';

  @override
  String get notifPrefsTitle => 'الإشعارات';

  @override
  String get notifPrefsIntro =>
      'اختر كيف تريد أن يتم تنبيهك لكل نوع من الأحداث. تصلك رسائل البريد الإلكتروني والإشعارات الفورية حتى عندما يكون التطبيق مغلقًا.';

  @override
  String get notifGroupMessages => 'الرسائل';

  @override
  String get notifGroupMessagesHint => 'رسالة جديدة في محادثة.';

  @override
  String get notifGroupBookings => 'الحجوزات';

  @override
  String get notifGroupBookingsHint =>
      'الدعوات وردود الفريق والتأكيد والإلغاء وتذكيرات المواعيد النهائية.';

  @override
  String get notifGroupDeliveries => 'التسليمات';

  @override
  String get notifGroupDeliveriesHint =>
      'ملفات للمراجعة أو معتمدة أو تحتاج إلى تعديل.';

  @override
  String get notifGroupPayments => 'المدفوعات';

  @override
  String get notifGroupPaymentsHint => 'أموال محرَّرة أو مستردّة.';

  @override
  String get notifGroupCampaigns => 'حملات UGC';

  @override
  String get notifGroupCampaignsHint =>
      'العروض والتفعيل وشحن المنتج والمحتوى الذي يحتاج إلى مراجعة.';

  @override
  String get notifGroupDisputes => 'النزاعات والتقييمات';

  @override
  String get notifGroupDisputesHint =>
      'فتح نزاع والقرار فيه والتقييمات المستلمة.';

  @override
  String get notifGroupAccount => 'الحساب والإشراف';

  @override
  String get notifGroupAccountHint =>
      'التحقق من الملف والملفات المرفوضة والبلاغات المعالجة والشبكة الاجتماعية التي تحتاج إلى إعادة ربط.';

  @override
  String get notifChannelInApp => 'داخل التطبيق';

  @override
  String get notifChannelEmail => 'بالبريد الإلكتروني';

  @override
  String get notifChannelPush => 'إشعار فوري';

  @override
  String get settingsNotifications => 'الإشعارات';

  @override
  String get settingsNotificationsHint =>
      'اختر ما تريد استلامه داخل التطبيق أو بالبريد الإلكتروني أو كإشعار فوري.';

  @override
  String get disputeCampaignBody =>
      'يجمّد النزاع حصة هذا المبدع حتى يصدر فريق YouGC قراره. يواصل بقية مبدعي الحملة عملهم. حاول أولًا التحدث عن الأمر في المحادثة.';

  @override
  String get disputeOpened => 'تم فتح النزاع. سيدرسه فريق YouGC.';

  @override
  String get myReportsTitle => 'بلاغاتي';

  @override
  String get myReportsIntro =>
      'المحتويات التي أبلغت عنها. يدرسها فريق الإشراف ويقرر.';

  @override
  String get myReportsEmpty => 'لم تبلغ عن أي شيء.';

  @override
  String myReportsSentOn(String date) {
    return 'أُرسل في $date';
  }

  @override
  String get myReportsStatusOpen => 'قيد الدراسة';

  @override
  String get myReportsStatusActioned => 'تم اتخاذ إجراء';

  @override
  String get myReportsStatusDismissed => 'بلا إجراء';

  @override
  String get settingsMyReports => 'بلاغاتي';

  @override
  String get settingsMyReportsHint =>
      'تعرّف على مآل المحتويات التي أبلغت عنها.';

  @override
  String get earningsTitle => 'أرباحي';

  @override
  String get earningsLinkHint =>
      'المبلغ المستلم وما في حساب الضمان والعمولة، مهمة بمهمة.';

  @override
  String get earningsIntro =>
      'تُحجز الحصة بمجرد أن تدفع العلامة التجارية، ثم تُصرف عند اعتماد المحتوى. المبالغ تأتي من الخادم.';

  @override
  String get earningsEmpty =>
      'لا أرباح حتى الآن: تظهر حصة بمجرد أن تدفع علامة تجارية مقابل مهمة.';

  @override
  String get earningsTotalReleased => 'المستلم حتى الآن (الصافي)';

  @override
  String get earningsTotalInEscrow => 'محجوز، قادم';

  @override
  String get earningsTotalFees => 'العمولة المقتطعة';

  @override
  String get earningsTotalRefunded => 'أُعيد للعلامة التجارية';

  @override
  String get earningsShares => 'حصصي';

  @override
  String get earningsMission => 'مهمة';

  @override
  String earningsCampaign(String name) {
    return 'حملة: $name';
  }

  @override
  String earningsShareAmount(String amount) {
    return 'الحصة: $amount';
  }

  @override
  String earningsShareFee(String amount) {
    return 'العمولة: $amount';
  }

  @override
  String earningsShareNet(String amount) {
    return 'الصافي المستلم: $amount';
  }

  @override
  String earningsReleasedOn(String date) {
    return 'صُرفت في $date';
  }

  @override
  String get disputeHistoryTitle => 'النزاعات';

  @override
  String get disputeInProgress =>
      'هناك نزاع جارٍ: تبقى الأموال مجمّدة حتى يصدر فريق YouGC قراره.';

  @override
  String disputeOpenedOn(String date) {
    return 'فُتح النزاع في $date';
  }

  @override
  String disputeDecision(String text) {
    return 'القرار: $text';
  }

  @override
  String get reviewsGivenTitle => 'التقييمات التي قدّمتها';

  @override
  String get reviewsReceivedTitle => 'التقييمات المستلمة';

  @override
  String reviewsRating(int rating) {
    return '$rating/5';
  }

  @override
  String get brandHeroSubtitle =>
      'طلبات وفرق مبدعين وحملات UGC: أطلق محتواك القادم في دقائق.';

  @override
  String get brandHomeUgcHint => 'احصل على محتوى من 10 إلى 120 مبدعًا';

  @override
  String get brandHomeCatalogHint => 'اكتشف أنواع الإنتاج وأسعارها';

  @override
  String get creatorHeroSubtitle => 'دعواتك ومهامك وأرباحك، في مكان واحد.';

  @override
  String get creatorHomeEarningsHint =>
      'تابع ما دُفع وما هو قيد الانتظار وما حُرِّر';

  @override
  String get creatorHomeMissionsHint => 'حجوزاتك الحالية والسابقة';

  @override
  String get creatorHomeOffersHint => 'الحملات التي اختارتك';

  @override
  String get settingsLanguageAr => 'العربية';

  @override
  String get adminHeroSubtitle =>
      'نظرة عامة: المبدعون بانتظار الاعتماد والنزاعات وحركة الأموال في المنصة.';

  @override
  String get marketUnknownStatus => 'غير معروف';

  @override
  String get marketFilterAll => 'الكل';

  @override
  String get marketAnyRole => 'كل المهن';

  @override
  String get marketSearchHint => 'البحث بكلمة مفتاحية';

  @override
  String get marketSearchAction => 'بدء البحث';

  @override
  String get marketDateClear => 'مسح التاريخ';

  @override
  String get marketOpenBooking => 'عرض الحجز';

  @override
  String marketFromPrice(String price) {
    return 'ابتداءً من $price';
  }

  @override
  String marketDeliveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'التسليم خلال $days يوم',
      many: 'التسليم خلال $days يومًا',
      few: 'التسليم خلال $days أيام',
      two: 'التسليم خلال يومين',
      one: 'التسليم خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String marketRevisions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مراجعة',
      many: '$count مراجعةً',
      few: '$count مراجعات',
      two: 'مراجعتان',
      one: 'مراجعة واحدة',
      zero: 'بدون مراجعات',
    );
    return '$_temp0';
  }

  @override
  String get jobStatusOpen => 'مفتوحة';

  @override
  String get jobStatusClosed => 'مغلقة أمام الترشّحات';

  @override
  String get jobStatusFilled => 'تم شغلها';

  @override
  String get jobStatusCancelled => 'ملغاة';

  @override
  String get brandJobsTitle => 'مهامي';

  @override
  String get brandHomeJobsHint => 'انشر مهمة واختر من بين الترشّحات.';

  @override
  String get brandJobsEmpty => 'لا توجد مهام منشورة';

  @override
  String get brandJobsEmptyHint =>
      'صِف حاجتك: يقترح عليك المبدعون سعرهم ومدّة التنفيذ.';

  @override
  String get jobNew => 'نشر مهمة';

  @override
  String get jobFormNewTitle => 'مهمة جديدة';

  @override
  String get jobFormEditTitle => 'تعديل المهمة';

  @override
  String get jobFieldTitle => 'عنوان المهمة';

  @override
  String get jobFieldDescription => 'وصف الحاجة';

  @override
  String get jobFieldDescriptionHint =>
      'المخرجات المتوقعة، الأسلوب، المراجع، القيود…';

  @override
  String get jobFieldRole => 'المهنة المطلوبة';

  @override
  String get jobFieldCategory => 'نوع الإنتاج';

  @override
  String get jobFieldBudgetMin => 'الحد الأدنى للميزانية';

  @override
  String get jobFieldBudgetMax => 'الحد الأقصى للميزانية';

  @override
  String get jobFieldLocation => 'المكان';

  @override
  String get jobFieldRemote => 'ممكنة عن بُعد';

  @override
  String get jobFieldApplyUntil => 'الترشّح حتى';

  @override
  String get jobFieldDueDate => 'التسليم المطلوب في';

  @override
  String get jobPublish => 'نشر';

  @override
  String get jobSaved => 'تم حفظ المهمة.';

  @override
  String get jobDetailTitle => 'المهمة';

  @override
  String get jobNotFound => 'تعذّر العثور على هذه المهمة.';

  @override
  String get jobNotOpen => 'لم تعد هذه المهمة تقبل ترشّحات.';

  @override
  String jobBudgetLine(String range) {
    return 'الميزانية: $range';
  }

  @override
  String jobApplyUntilLine(String date) {
    return 'الترشّح حتى $date';
  }

  @override
  String get jobRemote => 'ممكنة عن بُعد';

  @override
  String jobApplicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ترشّح',
      many: '$count ترشّحًا',
      few: '$count ترشّحات',
      two: 'ترشّحان',
      one: 'ترشّح واحد',
      zero: 'لا توجد ترشّحات',
    );
    return '$_temp0';
  }

  @override
  String jobApplicationsTitle(int count) {
    return 'الترشّحات ($count)';
  }

  @override
  String get jobApplicationsEmpty => 'لا توجد ترشّحات حتى الآن.';

  @override
  String get jobEdit => 'تعديل';

  @override
  String get jobClose => 'إغلاق باب الترشّح';

  @override
  String get jobReopen => 'إعادة الفتح';

  @override
  String get jobCancel => 'إلغاء المهمة';

  @override
  String get jobCloseConfirmTitle => 'إغلاق باب الترشّح؟';

  @override
  String get jobCloseConfirmBody =>
      'لن يتمكّن أي مبدع من الترشّح بعد الآن. يمكنك إعادة فتحها لاحقًا.';

  @override
  String get jobCancelConfirmTitle => 'إلغاء المهمة؟';

  @override
  String get jobCancelConfirmBody =>
      'تختفي المهمة من نتائج البحث ويُبلَّغ المترشّحون. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get jobBoardTitle => 'مهام متاحة';

  @override
  String get creatorHomeJobsHint =>
      'تقدّم إلى المهام التي تنشرها العلامات التجارية.';

  @override
  String get jobBoardEmpty => 'لا توجد مهام مطابقة';

  @override
  String get jobBoardEmptyHint => 'جرّب مهنة أو كلمة أخرى، أو عُد لاحقًا.';

  @override
  String get applicationStatusSubmitted => 'مُرسَلة';

  @override
  String get applicationStatusShortlisted => 'في القائمة المختصرة';

  @override
  String get applicationStatusAccepted => 'مقبولة';

  @override
  String get applicationStatusRejected => 'غير مقبولة';

  @override
  String get applicationStatusWithdrawn => 'مسحوبة';

  @override
  String get applicationSortReceived => 'الأحدث';

  @override
  String get applicationSortPrice => 'الأقل سعرًا';

  @override
  String get applicationSortDelay => 'الأسرع تسليمًا';

  @override
  String get applicationShortlist => 'إضافة إلى القائمة المختصرة';

  @override
  String get applicationReject => 'رفض';

  @override
  String get applicationHire => 'اختيار';

  @override
  String get applicationHireConfirmTitle => 'اختيار هذا المبدع؟';

  @override
  String get applicationHireConfirmBody =>
      'يُنشأ حجز بالسعر المقترح تدفعه بعد ذلك في حساب الضمان. تُغلق المهمة ويُرفض بقية المترشّحين.';

  @override
  String get applicationRejectConfirmTitle => 'رفض هذا الترشّح؟';

  @override
  String get applicationRejectConfirmBody =>
      'يُبلَّغ المبدع بذلك. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get applicationMine => 'ترشّحي';

  @override
  String get applicationWithdraw => 'سحب ترشّحي';

  @override
  String get applicationWithdrawConfirmTitle => 'سحب ترشّحك؟';

  @override
  String get applicationWithdrawConfirmBody =>
      'لن تراه العلامة التجارية بعد الآن. لن تتمكّن من الترشّح لهذه المهمة مرة أخرى.';

  @override
  String get applyTitle => 'التقدّم للمهمة';

  @override
  String get applyHint =>
      'اقترح سعرك ومدّة التنفيذ، وبيّن لماذا أنت الشخص المناسب.';

  @override
  String get applyFieldPrice => 'سعرك';

  @override
  String get applyFieldDays => 'المدّة (بالأيام)';

  @override
  String get applyFieldMessage => 'رسالة إلى العلامة التجارية';

  @override
  String get applySubmit => 'إرسال ترشّحي';

  @override
  String get applySent => 'تم إرسال الترشّح.';

  @override
  String get myApplicationsTitle => 'ترشّحاتي';

  @override
  String get myApplicationsEmpty => 'لا توجد ترشّحات';

  @override
  String get myApplicationsEmptyHint => 'تظهر هنا المهام التي تتقدّم إليها.';

  @override
  String get gigStatusDraft => 'مسودة';

  @override
  String get gigStatusActive => 'منشور';

  @override
  String get gigStatusPaused => 'متوقّف مؤقتًا';

  @override
  String get gigStatusArchived => 'مؤرشف';

  @override
  String get gigTierBasic => 'أساسية';

  @override
  String get gigTierStandard => 'قياسية';

  @override
  String get gigTierPremium => 'مميّزة';

  @override
  String get gigsBrowseTitle => 'خدمات بسعر ثابت';

  @override
  String get brandHomeGigsHint => 'اطلب خدمة بسعر ثابت بنقرة واحدة.';

  @override
  String get gigsBrowseEmpty => 'لا توجد خدمات حاليًا';

  @override
  String get gigsBrowseEmptyHint => 'جرّب مهنة أو كلمة أخرى، أو عُد لاحقًا.';

  @override
  String get gigsMineTitle => 'خدماتي';

  @override
  String get creatorHomeGigsHint => 'اعرض خدمات بسعر ثابت مع باقاتها.';

  @override
  String get gigsMineEmpty => 'لا توجد خدمات';

  @override
  String get gigsMineEmptyHint =>
      'أنشئ خدمة: تطلبها العلامات التجارية دون تفاوض.';

  @override
  String get gigNew => 'خدمة جديدة';

  @override
  String get gigDetailTitle => 'الخدمة';

  @override
  String get gigNotFound => 'تعذّر العثور على هذه الخدمة.';

  @override
  String gigOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلب',
      many: '$count طلبًا',
      few: '$count طلبات',
      two: 'طلبان',
      one: 'طلب واحد',
    );
    return '$_temp0';
  }

  @override
  String get gigFormNewTitle => 'خدمة جديدة';

  @override
  String get gigFormEditTitle => 'تعديل الخدمة';

  @override
  String get gigFieldTitle => 'عنوان الخدمة';

  @override
  String get gigFieldDescription => 'الوصف';

  @override
  String get gigFieldDescriptionHint => 'ما تسلّمه، وأسلوب عملك، وما هو مشمول.';

  @override
  String get gigFieldRole => 'المهنة';

  @override
  String get gigFieldCategory => 'نوع الإنتاج';

  @override
  String get gigPackagesTitle => 'الباقات';

  @override
  String get gigPackagesHint =>
      'اعرض من باقة إلى ثلاث باقات. لكل باقة سعرها ومدّتها وعدد مراجعاتها.';

  @override
  String get gigPackagesRequired => 'فعّل باقة واحدة على الأقل.';

  @override
  String get gigPackageName => 'اسم الباقة';

  @override
  String get gigPackageDescription => 'ما تتضمّنه الباقة';

  @override
  String get gigPackagePrice => 'السعر';

  @override
  String get gigPackageDays => 'المدّة (أيام)';

  @override
  String get gigPackageRevisions => 'المراجعات';

  @override
  String get gigSaved => 'تم حفظ الخدمة.';

  @override
  String get gigEdit => 'تعديل';

  @override
  String get gigPublish => 'نشر';

  @override
  String get gigPause => 'إيقاف مؤقت';

  @override
  String get gigArchive => 'أرشفة';

  @override
  String get gigArchiveConfirmTitle => 'أرشفة هذه الخدمة؟';

  @override
  String get gigArchiveConfirmBody =>
      'لن تُعرض بعد الآن ولا يمكن تعديلها. لا تتأثر الطلبات الجارية.';

  @override
  String get gigNotOrderable => 'هذه الخدمة غير متاحة للطلب.';

  @override
  String get gigChoosePackage => 'اختر باقة لتتمكّن من الطلب.';

  @override
  String get gigOrder => 'اطلب الآن';

  @override
  String get gigOrderRequirements => 'تعليماتك';

  @override
  String get gigOrderRequirementsHint =>
      'المنتج، الأسلوب، المراجع، مواعيد خاصة…';

  @override
  String get gigOrderConfirmTitle => 'طلب هذه الباقة؟';

  @override
  String gigOrderConfirmBody(String name, String price) {
    return 'تُطلب باقة «$name» بمبلغ $price. يُنشأ حجز تدفعه بعد ذلك في حساب الضمان.';
  }

  @override
  String get creatorPublicGigs => 'خدمات بسعر ثابت';

  @override
  String get quoteStatusRequested => 'مطلوب';

  @override
  String get quoteStatusOffered => 'تم تقديم عرض';

  @override
  String get quoteStatusAccepted => 'مقبول';

  @override
  String get quoteStatusDeclined => 'مرفوض';

  @override
  String get quoteStatusWithdrawn => 'مسحوب';

  @override
  String get quoteStatusExpired => 'انتهى العرض';

  @override
  String get quotesTitle => 'عروض الأسعار';

  @override
  String get brandHomeQuotesHint =>
      'اطلب من مبدع عرضًا مخصّصًا وتفاوض في المحادثة.';

  @override
  String get creatorHomeQuotesHint =>
      'ردّ على طلبات عروض الأسعار من العلامات التجارية.';

  @override
  String get quotesEmpty => 'لا توجد عروض أسعار';

  @override
  String get quotesEmptyHintBrand => 'افتح ملف مبدع واطلب منه عرض سعر.';

  @override
  String get quotesEmptyHintCreator =>
      'تظهر هنا طلبات عروض الأسعار من العلامات التجارية.';

  @override
  String quoteValidUntil(String date) {
    return 'العرض ساري حتى $date';
  }

  @override
  String get quoteDetailTitle => 'عرض السعر';

  @override
  String get quoteNotFound => 'تعذّر العثور على عرض السعر هذا.';

  @override
  String get quoteRequestAction => 'طلب عرض سعر';

  @override
  String get quoteRequestTitle => 'طلب عرض سعر';

  @override
  String quoteRequestFor(String name) {
    return 'طلب عرض سعر من $name';
  }

  @override
  String get quoteRequestHint =>
      'صِف حاجتك. يردّ المبدع بعرض، ويمكنكما مناقشته في المحادثة.';

  @override
  String get quoteFieldTitle => 'الموضوع';

  @override
  String get quoteFieldDescription => 'حاجتك';

  @override
  String get quoteFieldBudget => 'الميزانية التقريبية';

  @override
  String get quoteFieldBudgetHint => 'يساعد المبدع على تقدير عرضه.';

  @override
  String get quoteRequestSend => 'إرسال الطلب';

  @override
  String get quoteRequestSent => 'تم إرسال الطلب.';

  @override
  String quoteBudgetHintLine(String budget) {
    return 'الميزانية التقريبية: $budget';
  }

  @override
  String get quoteOfferTitle => 'عرض المبدع';

  @override
  String get quoteExpiredNote => 'انتهت صلاحية هذا العرض: اطلب عرضًا جديدًا.';

  @override
  String get quoteWaitingForOffer =>
      'بانتظار عرض المبدع. سيصلك إشعار عند وصوله.';

  @override
  String get quoteOpenChat => 'فتح المحادثة';

  @override
  String get quoteAccept => 'قبول العرض';

  @override
  String get quoteAcceptConfirmTitle => 'قبول هذا العرض؟';

  @override
  String quoteAcceptConfirmBody(String price) {
    return 'يُنشأ حجز بسعر $price. تدفعه بعد ذلك في حساب الضمان.';
  }

  @override
  String get quoteDecline => 'رفض';

  @override
  String get quoteDeclineConfirmTitle => 'رفض عرض السعر هذا؟';

  @override
  String get quoteDeclineConfirmBody =>
      'يُبلَّغ الطرف الآخر. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get quoteDeclineCreatorConfirmBody =>
      'تُبلَّغ العلامة التجارية. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get quoteWithdraw => 'سحب الطلب';

  @override
  String get quoteWithdrawConfirmTitle => 'سحب هذا الطلب؟';

  @override
  String get quoteWithdrawConfirmBody =>
      'يُبلَّغ المبدع بذلك. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get quoteOfferFormTitle => 'عرضك';

  @override
  String get quoteOfferEditTitle => 'تعديل عرضك';

  @override
  String get quoteOfferMessage => 'رسالة';

  @override
  String get quoteOfferValidDays => 'مدّة صلاحية العرض (أيام)';

  @override
  String get quoteOfferValidDaysHint => 'من يوم إلى 30 يومًا.';

  @override
  String get quoteOfferSend => 'إرسال العرض';

  @override
  String get quoteOfferResend => 'إرسال العرض الجديد';

  @override
  String get quoteOfferSent => 'تم إرسال العرض.';

  @override
  String get chatTitleQuote => 'عرض سعر';

  @override
  String get notifGroupMarketplace => 'المهام والخدمات وعروض الأسعار';

  @override
  String get notifGroupMarketplaceHint =>
      'الترشّحات وطلبات الخدمات وتبادل عروض الأسعار.';

  @override
  String get errorJobNotOpen => 'لم تعد هذه المهمة تقبل ترشّحات.';

  @override
  String get errorJobNotEditable => 'لم يعد بالإمكان تعديل هذه المهمة.';

  @override
  String get errorJobNotHiring => 'هذه المهمة مشغولة أو ملغاة بالفعل.';

  @override
  String get errorAlreadyApplied => 'لقد ترشّحت لهذه المهمة بالفعل.';

  @override
  String get errorApplicationNotOpen => 'لم يعد هذا الترشّح قيد الدراسة.';

  @override
  String get errorRoleMismatch =>
      'ملفك لا يتضمّن المهنة التي تطلبها هذه المهمة.';

  @override
  String get errorGigNotAvailable => 'لم تعد هذه الخدمة متاحة للطلب.';

  @override
  String get errorGigArchived => 'لا يمكن تعديل خدمة مؤرشفة.';

  @override
  String get errorQuoteExpired =>
      'انتهت صلاحية هذا العرض: اطلب من المبدع عرضًا جديدًا.';

  @override
  String get errorQuoteNotOffered => 'لا يوجد عرض لقبوله في عرض السعر هذا.';

  @override
  String get agencyTitle => 'وكالتي';

  @override
  String get creatorHomeAgencyHint => 'الفريق وحصص الإيرادات والدعوات';

  @override
  String get agencyNoneTitle => 'ليست لديك وكالة بعد';

  @override
  String get agencyNoneBody =>
      'أنشئ وكالة لتجمع مبدعين آخرين. يبقى الحجز باسمك، ويُدفع لكل عضو بشكل منفصل حسب الحصة التي تحددها.';

  @override
  String get agencyFieldName => 'اسم الوكالة';

  @override
  String get agencyFieldDescription => 'نبذة عن الوكالة';

  @override
  String get agencyCreate => 'إنشاء وكالتي';

  @override
  String get agencyCreated => 'تم إنشاء الوكالة';

  @override
  String get agencyInvitationsTitle => 'الدعوات الواردة';

  @override
  String agencyInvitationBy(String name) {
    return 'وكالة $name';
  }

  @override
  String get agencyAccept => 'انضمام';

  @override
  String get agencyDecline => 'رفض';

  @override
  String get agencyJoined => 'لقد انضممت إلى الوكالة';

  @override
  String agencyYourShare(String share) {
    return 'حصتك من الإيرادات: $share';
  }

  @override
  String get agencyOwnerBadge => 'المالك';

  @override
  String get agencyManagerBadge => 'مسؤول الحساب';

  @override
  String get agencyInvitedBadge => 'مدعو';

  @override
  String get agencyMembersTitle => 'الأعضاء';

  @override
  String agencyMemberShare(String share) {
    return '$share من الإيرادات';
  }

  @override
  String get agencyInviteMember => 'دعوة مبدع';

  @override
  String get agencyInviteTitle => 'الدعوة إلى الوكالة';

  @override
  String get agencyInviteAction => 'دعوة';

  @override
  String get agencyInviteSent => 'تم إرسال الدعوة';

  @override
  String get agencyEditProfile => 'تعديل الملف';

  @override
  String get agencyEditTitle => 'ملف الوكالة';

  @override
  String get agencyFieldManager => 'مسؤول الحساب';

  @override
  String get agencyNoManager => 'لا أحد';

  @override
  String get agencySaved => 'تم حفظ الوكالة';

  @override
  String get agencySharesTitle => 'توزيع الإيرادات';

  @override
  String get agencySharesEdit => 'تعديل التوزيع';

  @override
  String get agencySharesHint =>
      'يُدفع لكل عضو بشكل منفصل في حساب الدفع الخاص به، وتُحتسب العمولة على حصته وحده. لا يشمل التغيير إلا الحجوزات المقبلة، أما الحجوزات القائمة فتحتفظ بنسبها.';

  @override
  String agencyShareField(String name) {
    return 'حصة $name (%)';
  }

  @override
  String agencySharesTotal(String total) {
    return 'المجموع: $total';
  }

  @override
  String get agencySharesNeedFull => 'يجب أن يكون المجموع 100% بالضبط.';

  @override
  String get agencySharesInvalid =>
      'أدخل نسبة صحيحة (خانتان عشريتان على الأكثر).';

  @override
  String get agencySharesSaved => 'تم حفظ التوزيع';

  @override
  String get agencyRemoveMember => 'إزالة';

  @override
  String get agencyRemoveConfirmTitle => 'إزالة هذا العضو؟';

  @override
  String get agencyRemoveConfirmBody =>
      'تعود حصته إلى المالك. تحتفظ الحجوزات القائمة بنسبها.';

  @override
  String get agencyCancelInvite => 'إلغاء الدعوة';

  @override
  String get agencyLeave => 'مغادرة الوكالة';

  @override
  String get agencyLeaveConfirmTitle => 'مغادرة الوكالة؟';

  @override
  String get agencyLeaveConfirmBody =>
      'تعود حصتك إلى المالك. ستظل الحجوزات القائمة تدفع لك حصتك الأصلية.';

  @override
  String get agencyLeft => 'لقد غادرت الوكالة';

  @override
  String get agencyPayoutsTitle => 'مدفوعات الوكالة';

  @override
  String get agencyPayoutsLink => 'عرض مدفوعاتي من الوكالة';

  @override
  String get agencyPayoutsEmpty => 'لا توجد مدفوعات بعد';

  @override
  String get agencyPayoutsEmptyHint =>
      'سترى هنا ما تتلقاه عند تحرير حجز تابع للوكالة.';

  @override
  String agencyPayoutNet(String amount) {
    return 'المستلم: $amount';
  }

  @override
  String agencyPayoutGross(String amount) {
    return 'الحصة الإجمالية: $amount';
  }

  @override
  String agencyPayoutFee(String amount) {
    return 'العمولة: $amount';
  }

  @override
  String get agencyPublicTitle => 'الوكالة';

  @override
  String agencyManagerLabel(String name) {
    return 'مسؤول الحساب: $name';
  }

  @override
  String get agencyOwnerOnlyHint => 'المالك وحده يعدّل الوكالة.';

  @override
  String get errorAlreadyInAgency =>
      'ينتمي هذا المبدع إلى وكالة بالفعل (أو لديك وكالة).';

  @override
  String get errorAlreadyInvited => 'هذا المبدع مدعو بالفعل.';

  @override
  String get errorAgencySharesInvalid =>
      'يجب أن يشمل التوزيع كل الأعضاء النشطين وأن يبلغ 100%.';

  @override
  String get errorAgencyMemberNotPayable =>
      'عضو لديه حصة لم يُكمل إعداد حساب الدفع.';

  @override
  String get errorAgencyOwnerCannotLeave => 'لا يمكن للمالك مغادرة الوكالة.';

  @override
  String get errorCurrencyNotSupported =>
      'هذه العملة غير مدعومة (الدينار التونسي أو اليورو).';

  @override
  String get errorAmountPrecisionInvalid =>
      'عدد خانات هذا المبلغ العشرية أكبر مما تسمح به عملته (3 للدينار، 2 لليورو).';

  @override
  String get errorAccountManagerNotMember =>
      'يجب أن يكون مسؤول الحساب عضواً نشطاً في الوكالة.';

  @override
  String get agencyInvitationsEmpty => 'لا توجد دعوات حتى الآن';

  @override
  String get reviewsTitle => 'التقييمات';

  @override
  String get reviewsEmpty => 'لا توجد تقييمات حتى الآن';

  @override
  String get reviewsLoadMore => 'عرض المزيد من التقييمات';

  @override
  String get reviewsLoadMoreFailed => 'تعذّر تحميل المزيد من التقييمات.';

  @override
  String reviewStarsLabel(int rating) {
    return '$rating من 5 نجوم';
  }

  @override
  String get reviewReplyHeading => 'الرد';

  @override
  String get reviewReplyAction => 'ردّ';

  @override
  String get reviewReplyTitle => 'الرد على هذا التقييم';

  @override
  String get reviewReplyBody => 'سيكون ردّك علنيًا ولا يمكن تعديله بعد نشره.';

  @override
  String get reviewReplyLabel => 'ردّك';

  @override
  String get reviewReplySend => 'نشر الرد';

  @override
  String get reviewReplyRequired => 'اكتب ردّك.';

  @override
  String get reviewReplied => 'تم نشر الرد.';

  @override
  String get errorReviewAlreadyReplied => 'لقد ردَدتَ على هذا التقييم من قبل.';

  @override
  String get badgeVerified => 'موثّق';

  @override
  String get badgeTopCreator => 'مبدع متميّز';

  @override
  String get badgeFastResponder => 'سريع الرد';

  @override
  String get badgeReliable => 'موثوق';

  @override
  String get badgeVerifiedHint =>
      'تم التحقق من الهوية والملف الشخصي من قبل الفريق.';

  @override
  String get badgeTopCreatorHint => 'تقييمات ممتازة وعدة مهام منجزة.';

  @override
  String get badgeFastResponderHint =>
      'يردّ على الدعوات في أقل من يوم في المتوسط.';

  @override
  String get badgeReliableHint => 'تنتهي تقريبًا جميع مهامه دون نزاع.';

  @override
  String get enrichSkills => 'المهارات';

  @override
  String get enrichLanguages => 'اللغات المحكية';

  @override
  String get enrichSectors => 'القطاعات';

  @override
  String get enrichIntroVideo => 'مشاهدة فيديو التعريف';

  @override
  String enrichTurnaround(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return 'المدة المعتادة: $_temp0';
  }

  @override
  String get enrichReliability => 'الموثوقية';

  @override
  String get enrichReliabilityNone => 'لا يوجد سجل مهام بعد.';

  @override
  String enrichSuccessRate(int percent) {
    return 'نسبة النجاح: $percent٪';
  }

  @override
  String enrichResponseTime(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ساعة',
      many: '$hours ساعة',
      few: '$hours ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
      zero: 'أقل من ساعة',
    );
    return 'متوسط وقت الرد: $_temp0';
  }

  @override
  String enrichCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة منجزة',
      many: '$count مهمة منجزة',
      few: '$count مهام منجزة',
      two: 'مهمتان منجزتان',
      one: 'مهمة منجزة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get enrichCertifications => 'الشهادات';

  @override
  String get enrichCaseStudies => 'دراسات الحالة';

  @override
  String enrichClient(String name) {
    return 'العميل: $name';
  }

  @override
  String get enrichChallenge => 'التحدي';

  @override
  String get enrichSolution => 'المنهج';

  @override
  String get enrichResult => 'النتيجة';

  @override
  String get enrichCaseLink => 'عرض المشروع';

  @override
  String get enrichLink => 'المهارات والمراجع';

  @override
  String get enrichLinkHint => 'المهارات واللغات والشهادات ودراسات الحالة';

  @override
  String get enrichEditTitle => 'المهارات والمراجع';

  @override
  String get enrichBasicsTitle => 'نبذة عن عملك';

  @override
  String get enrichSkillsField => 'المهارات';

  @override
  String get enrichSkillsHelp => 'مفصولة بفواصل (20 كحد أقصى)';

  @override
  String get enrichLanguagesField => 'اللغات المحكية';

  @override
  String get enrichSectorsField => 'القطاعات (8 كحد أقصى)';

  @override
  String get enrichVideoField => 'فيديو التعريف (رابط)';

  @override
  String get enrichTurnaroundField => 'المدة المعتادة (بالأيام)';

  @override
  String get enrichCertAdd => 'إضافة شهادة';

  @override
  String get enrichCertName => 'اسم الشهادة';

  @override
  String get enrichCertIssuer => 'الجهة المانحة';

  @override
  String get enrichCertYear => 'السنة';

  @override
  String get enrichCertUrl => 'رابط الشهادة';

  @override
  String get enrichCertsEmpty => 'لا توجد شهادات حتى الآن.';

  @override
  String get enrichCaseAdd => 'إضافة دراسة حالة';

  @override
  String get enrichCaseEdit => 'تعديل دراسة الحالة';

  @override
  String get enrichCaseTitleField => 'العنوان';

  @override
  String get enrichCaseClientField => 'العميل';

  @override
  String get enrichCaseChallengeField => 'السياق والتحدي';

  @override
  String get enrichCaseSolutionField => 'ما قمت به';

  @override
  String get enrichCaseResultField => 'النتيجة المحققة';

  @override
  String get enrichCaseLinkField => 'رابط المشروع';

  @override
  String get enrichCasesEmpty => 'لا توجد دراسات حالة حتى الآن.';

  @override
  String get enrichDeleteTitle => 'إزالة هذا العنصر؟';

  @override
  String get enrichDeleteBody => 'سيختفي من ملفك الشخصي العام.';

  @override
  String get errorCertificationLimitReached =>
      'لقد بلغت الحد الأقصى وهو 10 شهادات.';

  @override
  String get errorCaseStudyLimitReached =>
      'لقد بلغت الحد الأقصى وهو 10 دراسات حالة.';

  @override
  String get sectorFashion => 'الموضة';

  @override
  String get sectorBeauty => 'التجميل';

  @override
  String get sectorFood => 'الأغذية والمشروبات';

  @override
  String get sectorTech => 'التكنولوجيا';

  @override
  String get sectorTravel => 'السفر والسياحة';

  @override
  String get sectorSport => 'الرياضة';

  @override
  String get sectorHealth => 'الصحة والعافية';

  @override
  String get sectorHome => 'المنزل والديكور';

  @override
  String get sectorAutomotive => 'السيارات';

  @override
  String get sectorFinance => 'المالية';

  @override
  String get sectorEducation => 'التعليم';

  @override
  String get sectorEntertainment => 'الترفيه';

  @override
  String get sectorRealEstate => 'العقارات';

  @override
  String get sectorNonprofit => 'الجمعيات';

  @override
  String get sectorOther => 'أخرى';

  @override
  String get spokenLanguageFr => 'الفرنسية';

  @override
  String get spokenLanguageAr => 'العربية';

  @override
  String get spokenLanguageEn => 'الإنجليزية';

  @override
  String get spokenLanguageEs => 'الإسبانية';

  @override
  String get spokenLanguageDe => 'الألمانية';

  @override
  String get spokenLanguageIt => 'الإيطالية';

  @override
  String get spokenLanguageTr => 'التركية';

  @override
  String get spokenLanguagePt => 'البرتغالية';

  @override
  String get spokenLanguageRu => 'الروسية';

  @override
  String get spokenLanguageZh => 'الصينية';

  @override
  String get brandPublicTitle => 'ملف العلامة التجارية';

  @override
  String get brandPublicStats => 'بالأرقام';

  @override
  String brandPublicPublishedJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة منشورة',
      many: '$count مهمة منشورة',
      few: '$count مهام منشورة',
      two: 'مهمتان منشورتان',
      one: 'مهمة منشورة واحدة',
    );
    return '$_temp0';
  }

  @override
  String brandPublicFilledJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة مشغولة',
      many: '$count مهمة مشغولة',
      few: '$count مهام مشغولة',
      two: 'مهمتان مشغولتان',
      one: 'مهمة مشغولة واحدة',
    );
    return '$_temp0';
  }

  @override
  String brandPublicCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حجز منجز',
      many: '$count حجزًا منجزًا',
      few: '$count حجوزات منجزة',
      two: 'حجزان منجزان',
      one: 'حجز منجز واحد',
    );
    return '$_temp0';
  }

  @override
  String brandPublicPaymentDelay(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'خلال $hours ساعة',
      many: 'خلال $hours ساعة',
      few: 'خلال $hours ساعات',
      two: 'خلال ساعتين',
      one: 'خلال ساعة واحدة',
      zero: 'خلال أقل من ساعة',
    );
    return 'يدفع في المتوسط $_temp0 من الحجز';
  }

  @override
  String get brandPublicNoPayment => 'لا توجد مدفوعات بعد: لا مدة لعرضها.';

  @override
  String get brandPublicJobs => 'المهام المنشورة';

  @override
  String get brandPublicJobsEmpty => 'لا توجد مهام عامة حاليًا.';

  @override
  String get brandPublicJobsMore => 'عرض المزيد من المهام';

  @override
  String get brandPublicNotFound => 'العلامة التجارية غير موجودة.';

  @override
  String get brandPublicLink => 'عرض العلامة التجارية';

  @override
  String get creatorsFilterSkill => 'مهارة أو كلمة مفتاحية';

  @override
  String get creatorsFilterLanguage => 'اللغة المحكية';

  @override
  String get creatorsFilterSector => 'قطاع الخبرة';

  @override
  String get creatorsFilterTurnaround => 'أقصى مدة معتادة (بالأيام)';

  @override
  String get creatorsFilterMinRating => 'الحد الأدنى للتقييم';

  @override
  String creatorsFilterRatingAtLeast(String rating) {
    return '$rating فأكثر';
  }

  @override
  String get collectionsTitle => 'مبدعوني';

  @override
  String get collectionsLinkHint =>
      'المفضلون والقوائم والمشاهدون مؤخرًا والتوصيات';

  @override
  String get collectionsTabForYou => 'لك';

  @override
  String get collectionsTabFavorites => 'المفضلة';

  @override
  String get collectionsTabLists => 'القوائم';

  @override
  String get collectionsTabRecent => 'الأخيرة';

  @override
  String get collectionsForYouHint =>
      'مبدعون موثّقون ومتاحون وبتقييمات جيدة في المجالات التي تهمك.';

  @override
  String get collectionsForYouEmpty => 'لا توجد توصيات بعد.';

  @override
  String get collectionsFavoritesEmpty =>
      'لا يوجد مفضّل بعد. اضغط على القلب في أي ملف لإضافته.';

  @override
  String get collectionsRecentEmpty => 'لم تطّلع على أي ملف مؤخرًا.';

  @override
  String get collectionsListsEmpty =>
      'لا توجد قوائم. أنشئ واحدة لتجميع المبدعين.';

  @override
  String get collectionsListEmptyMembers => 'هذه القائمة فارغة.';

  @override
  String get collectionsNewList => 'قائمة جديدة';

  @override
  String get collectionsListName => 'اسم القائمة';

  @override
  String get collectionsCreate => 'إنشاء';

  @override
  String get collectionsRename => 'إعادة تسمية';

  @override
  String get collectionsDeleteListTitle => 'حذف هذه القائمة؟';

  @override
  String get collectionsDeleteListBody => 'تُحذف القائمة فقط وليس المبدعون.';

  @override
  String collectionsListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مبدع',
      many: '$count مبدعًا',
      few: '$count مبدعين',
      two: 'مبدعان',
      one: 'مبدع واحد',
      zero: 'لا مبدعين',
    );
    return '$_temp0';
  }

  @override
  String get favoriteAdd => 'إضافة إلى المفضلة';

  @override
  String get favoriteRemove => 'إزالة من المفضلة';

  @override
  String get favoriteAdded => 'تمت الإضافة إلى المفضلة.';

  @override
  String get favoriteRemoved => 'تمت الإزالة من المفضلة.';

  @override
  String get listAddTo => 'إضافة إلى قائمة';

  @override
  String get listAddToTitle => 'اختر قائمة';

  @override
  String listAdded(String name) {
    return 'تمت الإضافة إلى «$name».';
  }

  @override
  String get listRemoveCreator => 'إزالة من القائمة';

  @override
  String get listPickEmpty => 'لا توجد قوائم حاليًا: أنشئ واحدة.';

  @override
  String get errorFavoriteLimitReached => 'لقد بلغت الحد الأقصى وهو 500 مفضّل.';

  @override
  String get errorListLimitReached => 'لقد بلغت الحد الأقصى وهو 20 قائمة.';

  @override
  String get errorListNameTaken => 'لديك قائمة بهذا الاسم بالفعل.';

  @override
  String get errorListFull =>
      'تحتوي هذه القائمة بالفعل على 200 مبدع (الحد الأقصى).';

  @override
  String get errorListNameRequired => 'أعطِ القائمة اسمًا.';

  @override
  String get creatorsFilterBadge => 'شارة الثقة';

  @override
  String get projectTitle => 'لوحة المشروع';

  @override
  String get projectOpenAction => 'لوحة المشروع';

  @override
  String get projectOpenHint => 'المراحل والمهام والموافقة';

  @override
  String get projectClosedNotice => 'الحجز مغلق: اللوحة للقراءة فقط.';

  @override
  String get projectMilestones => 'المراحل';

  @override
  String get projectTasks => 'المهام';

  @override
  String get projectMilestonesEmptyBrand =>
      'لا توجد مراحل. أضف مراحل لتأطير المشروع ومتابعة الموافقة عليه.';

  @override
  String get projectMilestonesEmptyCreator =>
      'لم تضف العلامة التجارية أي مرحلة بعد.';

  @override
  String get projectTasksEmpty => 'لا توجد مهام حاليًا.';

  @override
  String projectApprovedCount(int approved, int total) {
    return 'تمت الموافقة على $approved من $total مراحل';
  }

  @override
  String get projectAddMilestone => 'إضافة مرحلة';

  @override
  String get projectEditMilestone => 'تعديل المرحلة';

  @override
  String get projectMilestoneTitleField => 'عنوان المرحلة';

  @override
  String get projectDescriptionField => 'الوصف';

  @override
  String get projectDueDateField => 'الموعد النهائي';

  @override
  String projectDueOn(String date) {
    return 'الموعد النهائي: $date';
  }

  @override
  String get projectNoDueDate => 'بدون موعد نهائي';

  @override
  String get projectOverdue => 'متأخر';

  @override
  String get projectStatusPlanned => 'مخطط';

  @override
  String get projectStatusInProgress => 'قيد التنفيذ';

  @override
  String get projectStatusSubmitted => 'بانتظار المراجعة';

  @override
  String get projectStatusChangesRequested => 'مطلوب تعديلات';

  @override
  String get projectStatusApproved => 'تمت الموافقة';

  @override
  String get projectStart => 'ابدأ';

  @override
  String get projectSubmit => 'تسليم للموافقة';

  @override
  String get projectSubmitTitle => 'تسليم هذه المرحلة';

  @override
  String get projectNoteOptional => 'رسالة (اختيارية)';

  @override
  String get projectApprove => 'موافقة';

  @override
  String get projectApproveTitle => 'الموافقة على هذه المرحلة؟';

  @override
  String get projectApproveBody => 'ستُقفل المرحلة: لا تعديلات بعد ذلك.';

  @override
  String get projectRequestChanges => 'طلب تعديلات';

  @override
  String get projectChangesLabel => 'ما الذي يجب تغييره';

  @override
  String get projectChangesRequired => 'اشرح ما الذي يجب تغييره.';

  @override
  String get projectDeleteMilestoneTitle => 'حذف هذه المرحلة؟';

  @override
  String get projectDeleteMilestoneBody => 'تبقى مهامها بدون مرحلة.';

  @override
  String get projectThread => 'نقاش الموافقة';

  @override
  String get projectThreadEmpty => 'لا توجد رسائل بعد.';

  @override
  String get projectCommentLabel => 'تعليقك';

  @override
  String get projectCommentSend => 'إرسال';

  @override
  String projectEventSubmitted(String name) {
    return 'سلّم $name المرحلة';
  }

  @override
  String projectEventApproved(String name) {
    return 'وافق $name على المرحلة';
  }

  @override
  String projectEventChanges(String name) {
    return 'طلب $name تعديلات';
  }

  @override
  String projectEventComment(String name) {
    return 'علّق $name';
  }

  @override
  String get projectAddTask => 'إضافة مهمة';

  @override
  String get projectEditTask => 'تعديل المهمة';

  @override
  String get projectTaskTitleField => 'عنوان المهمة';

  @override
  String get projectTaskAssignee => 'المسؤول';

  @override
  String get projectTaskNobody => 'لا أحد';

  @override
  String get projectTaskMilestone => 'المرحلة';

  @override
  String get projectTaskNoMilestone => 'بدون مرحلة';

  @override
  String get projectTaskTodo => 'للإنجاز';

  @override
  String get projectTaskDoing => 'قيد التنفيذ';

  @override
  String get projectTaskDone => 'منجزة';

  @override
  String get projectTaskStatus => 'حالة المهمة';

  @override
  String projectTaskAssignedTo(String name) {
    return 'مسندة إلى $name';
  }

  @override
  String get projectTaskUnassigned => 'بدون مسؤول';

  @override
  String projectTaskProgress(int done, int total) {
    return 'أُنجزت $done من $total مهام';
  }

  @override
  String get projectDeleteTaskTitle => 'حذف هذه المهمة؟';

  @override
  String get errorProjectClosed => 'الحجز مغلق: لا يمكن تعديل اللوحة بعد الآن.';

  @override
  String get errorMilestoneLocked =>
      'تمت الموافقة على هذه المرحلة: لا يمكن تعديلها بعد الآن.';

  @override
  String get errorInvalidMilestoneState =>
      'لم يعد هذا الإجراء ينطبق على حالة المرحلة. أعد تحميل الصفحة.';

  @override
  String get errorProjectForbidden => 'لا يحق لك القيام بذلك في هذا المشروع.';

  @override
  String get errorAssigneeNotInTeam =>
      'لا يمكن إسناد المهمة إلا إلى عضو مقبول في الفريق.';

  @override
  String get errorMilestoneLimitReached => 'تم بلوغ الحد الأقصى وهو 30 مرحلة.';

  @override
  String get errorTaskLimitReached => 'تم بلوغ الحد الأقصى وهو 200 مهمة.';

  @override
  String get notifGroupProject => 'المشروع';

  @override
  String get notifGroupProjectHint =>
      'المراحل المسلَّمة أو الموافق عليها والمهام المسندة وتذكيرات المواعيد.';

  @override
  String get projectFilesTitle => 'ملفات المشروع';

  @override
  String get projectFilesOpen => 'الملفات المشتركة';

  @override
  String get projectFilesOpenHint => 'النسخ والتعليقات على الفيديو';

  @override
  String get projectFilesEmpty => 'لا توجد ملفات مشتركة بعد.';

  @override
  String get projectFileAdd => 'إضافة ملف';

  @override
  String get projectFileNameField => 'اسم الملف';

  @override
  String get projectFileNoteField => 'ملاحظة حول هذه النسخة (اختيارية)';

  @override
  String get projectFileUploading => 'جارٍ الرفع…';

  @override
  String projectFileVersionLabel(int n) {
    return 'النسخة $n';
  }

  @override
  String projectFileVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نسخة',
      many: '$count نسخة',
      few: '$count نسخ',
      two: 'نسختان',
      one: 'نسخة واحدة',
    );
    return '$_temp0';
  }

  @override
  String projectFileUploadedBy(String name) {
    return 'رفعه $name';
  }

  @override
  String get projectFileAddVersion => 'إضافة نسخة';

  @override
  String get projectFileDelete => 'حذف الملف';

  @override
  String get projectFileDeleteTitle => 'حذف هذا الملف؟';

  @override
  String get projectFileDeleteBody => 'ستُحذف جميع نسخه وتعليقاتها.';

  @override
  String get projectFileScanPending =>
      'الفحص ضد الفيروسات جارٍ: الملف غير متاح بعد.';

  @override
  String get projectFileScanRejected =>
      'تم رفض هذا الملف بواسطة الفحص ضد الفيروسات.';

  @override
  String get projectFileOpenExternal => 'فتح الملف';

  @override
  String projectFileOpenComments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعليق للمعالجة',
      many: '$count تعليقًا للمعالجة',
      few: '$count تعليقات للمعالجة',
      two: 'تعليقان للمعالجة',
      one: 'تعليق واحد للمعالجة',
      zero: 'لا تعليقات للمعالجة',
    );
    return '$_temp0';
  }

  @override
  String get fileCommentsTitle => 'التعليقات';

  @override
  String get fileCommentsEmpty => 'لا توجد تعليقات على هذه النسخة.';

  @override
  String get fileCommentLabel => 'تعليقك';

  @override
  String get fileCommentSend => 'نشر';

  @override
  String fileCommentAtTime(String time) {
    return 'إرفاق الموضع الحالي ($time)';
  }

  @override
  String fileCommentJump(String time) {
    return 'الانتقال إلى $time';
  }

  @override
  String get fileCommentResolve => 'وضع علامة «تم الحل»';

  @override
  String get fileCommentReopen => 'إعادة فتح';

  @override
  String get fileCommentResolved => 'تم الحل';

  @override
  String get fileCommentDelete => 'حذف التعليق';

  @override
  String get mediaPlayerPlay => 'تشغيل';

  @override
  String get mediaPlayerPause => 'إيقاف مؤقت';

  @override
  String get mediaPlayerPosition => 'موضع التشغيل';

  @override
  String get errorProjectFileNameTaken =>
      'يوجد ملف بهذا الاسم: أضف نسخة جديدة إليه بدلًا من ذلك.';

  @override
  String get errorProjectFileLimitReached => 'تم بلوغ الحد الأقصى وهو 100 ملف.';

  @override
  String get errorProjectFileVersionLimitReached =>
      'تم بلوغ الحد الأقصى وهو 50 نسخة لهذا الملف.';

  @override
  String get errorTimecodeNotApplicable =>
      'لا يمكن إضافة موضع إلا على فيديو أو صوت.';

  @override
  String get errorCommentLimitReached =>
      'تم بلوغ الحد الأقصى وهو 200 تعليق لهذه النسخة.';

  @override
  String get errorForeignStorageKey => 'لم ترفع هذا الملف لهذا المشروع.';

  @override
  String get contractsTitle => 'العقود';

  @override
  String get contractsOpen => 'العقود';

  @override
  String get contractsOpenHint => 'ترخيص حقوق الاستخدام';

  @override
  String get contractsEmptyBrand =>
      'لا توجد عقود. جهّز عقدًا لكل مبدع ستستخدم محتواه.';

  @override
  String get contractsEmptyCreator =>
      'لم تقترح عليك العلامة التجارية عقدًا بعد.';

  @override
  String get contractNew => 'عقد جديد';

  @override
  String contractVersion(int n) {
    return 'النسخة $n';
  }

  @override
  String get contractStatusDraft => 'مسودة';

  @override
  String get contractStatusProposed => 'بانتظار التوقيع';

  @override
  String get contractStatusSigned => 'موقّع';

  @override
  String get contractStatusDeclined => 'مرفوض';

  @override
  String get contractStatusWithdrawn => 'مسحوب';

  @override
  String get contractSignedByBrand => 'وقّعته العلامة التجارية';

  @override
  String get contractSignedByCreator => 'وقّعه المبدع';

  @override
  String get contractSignaturesTitle => 'التوقيعات';

  @override
  String get contractNoSignature => 'لا توجد توقيعات بعد.';

  @override
  String get contractRoleBrand => 'العلامة التجارية';

  @override
  String get contractRoleCreator => 'المبدع';

  @override
  String contractSignatureLine(String role, String name, String date) {
    return '$role: $name، بتاريخ $date';
  }

  @override
  String get contractFingerprint => 'بصمة المحتوى الموقّع (SHA-256)';

  @override
  String get contractFingerprintHelp => 'تثبت أن النص لم يتغير منذ التوقيع.';

  @override
  String get contractTerms => 'الشروط';

  @override
  String get contractScopes => 'الوسائط';

  @override
  String get contractTerritory => 'النطاق الجغرافي';

  @override
  String get contractWorldwide => 'العالم بأسره';

  @override
  String get contractDuration => 'مدة الاستخدام';

  @override
  String get contractPerpetual => 'بدون حد زمني';

  @override
  String contractMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n شهر',
      many: '$n شهرًا',
      few: '$n أشهر',
      two: 'شهران',
      one: 'شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String get contractExclusivity => 'الحصرية';

  @override
  String get contractNoExclusivity => 'لا شيء';

  @override
  String get contractFee => 'الأجر';

  @override
  String get contractText => 'نص العقد';

  @override
  String get contractEdit => 'تعديل';

  @override
  String get contractDelete => 'حذف المسودة';

  @override
  String get contractDeleteTitle => 'حذف هذه المسودة؟';

  @override
  String get contractSignAndPropose => 'وقّع واقترح';

  @override
  String get contractProposeTitle => 'توقيع هذا العقد واقتراحه';

  @override
  String get contractProposeBody => 'سيُجمَّد النص: أي تعديل يتطلب نسخة جديدة.';

  @override
  String get contractWithdraw => 'سحب الاقتراح';

  @override
  String get contractWithdrawTitle => 'سحب هذا الاقتراح؟';

  @override
  String get contractWithdrawBody =>
      'لن يتمكن المبدع من توقيعه؛ يمكنك تجهيز نسخة جديدة.';

  @override
  String get contractSign => 'توقيع العقد';

  @override
  String get contractSignTitle => 'توقيع هذا العقد';

  @override
  String get contractSignBody =>
      'سيُسجَّل اسمك والتاريخ وبصمة النص. هذا قبول إلكتروني بسيط وليس توقيعًا إلكترونيًا مؤهلًا.';

  @override
  String get contractSignedNameField => 'اسمك الكامل';

  @override
  String get contractAcceptCheckbox => 'قرأت العقد وأوافق عليه.';

  @override
  String get contractAcceptRequired => 'ضع علامة في المربع للموافقة.';

  @override
  String get contractDecline => 'رفض';

  @override
  String get contractDeclineTitle => 'رفض هذا العقد';

  @override
  String get contractDeclineReason => 'سبب الرفض';

  @override
  String get contractDeclineRequired => 'اشرح سبب الرفض.';

  @override
  String contractDeclinedReason(String reason) {
    return 'سبب الرفض: $reason';
  }

  @override
  String get contractPdf => 'تنزيل ملف PDF';

  @override
  String get contractPdfSaved => 'تم حفظ ملف PDF.';

  @override
  String get contractFormNewTitle => 'عقد جديد';

  @override
  String get contractFormEditTitle => 'تعديل المسودة';

  @override
  String get contractFieldCreator => 'المبدع';

  @override
  String get contractFieldTemplate => 'النموذج';

  @override
  String get contractFieldScopes => 'وسائط الاستخدام';

  @override
  String get contractFieldTerritory =>
      'الدول المعنية (رموز من حرفين، مفصولة بفواصل)';

  @override
  String get contractWorldwideSwitch => 'العالم بأسره';

  @override
  String get contractPerpetualSwitch => 'بدون حد زمني';

  @override
  String get contractFieldMonths => 'المدة (بالأشهر)';

  @override
  String get contractFieldExclusivityMonths => 'الحصرية (بالأشهر، 0 = لا شيء)';

  @override
  String get contractFieldExclusivityNote => 'تفاصيل الحصرية';

  @override
  String get contractScopesRequired => 'اختر وسيطًا واحدًا على الأقل.';

  @override
  String get contractCountryInvalid =>
      'رموز دول غير صالحة: حرفان كبيران مفصولان بفواصل.';

  @override
  String get contractNoTemplates => 'لا توجد نماذج عقود متاحة حاليًا.';

  @override
  String get contractNoCreators => 'لم يقبل أي مبدع من الفريق بعد.';

  @override
  String get contractCreateDraft => 'إنشاء المسودة';

  @override
  String get contractScopeSocial => 'وسائل التواصل الاجتماعي';

  @override
  String get contractScopeWebsite => 'الموقع الإلكتروني';

  @override
  String get contractScopePaidAds => 'الإعلانات المدفوعة عبر الإنترنت';

  @override
  String get contractScopePrint => 'المطبوعات';

  @override
  String get contractScopeTv => 'التلفزيون والسينما';

  @override
  String get contractScopeEmail => 'التسويق عبر البريد الإلكتروني';

  @override
  String get contractScopeInStore => 'نقاط البيع';

  @override
  String get errorContractAlreadyExists =>
      'يوجد عقد جارٍ لهذا المبدع: اسحبه أو أنهِه أولًا.';

  @override
  String get errorContractAlreadySigned => 'عقد هذا المبدع موقّع بالفعل.';

  @override
  String get errorInvalidContractState =>
      'لم يعد هذا الإجراء ينطبق على حالة العقد. أعد تحميل الصفحة.';

  @override
  String get errorContractTampered =>
      'تغيّر محتوى العقد منذ اقتراحه: لا يمكن توقيعه.';

  @override
  String get errorAcceptanceRequired => 'يجب أن تقبل العقد صراحةً لتوقيعه.';

  @override
  String get errorCreatorNotInTeam =>
      'لا يمكن إبرام عقد إلا مع مبدع من الفريق قبِل المشاركة.';

  @override
  String get errorUsageDurationRequired =>
      'حدّد مدة بالأشهر أو اختر «بدون حد زمني».';

  @override
  String get errorDuplicateTerritory => 'تم ذكر دولة مرتين.';

  @override
  String get meetingsTitle => 'الاجتماعات';

  @override
  String get meetingsOpen => 'الاجتماعات';

  @override
  String get meetingsEmpty => 'لا توجد اجتماعات مخطط لها.';

  @override
  String get meetingAdd => 'تخطيط اجتماع';

  @override
  String get meetingEditTitle => 'تعديل الاجتماع';

  @override
  String get meetingFieldTitle => 'العنوان';

  @override
  String get meetingFieldDescription => 'الوصف';

  @override
  String get meetingFieldDate => 'التاريخ';

  @override
  String get meetingFieldTime => 'الساعة';

  @override
  String get meetingFieldDuration => 'المدة (بالدقائق)';

  @override
  String get meetingFieldGuests => 'المدعوون';

  @override
  String get meetingFieldLink => 'رابط الفيديو (اختياري)';

  @override
  String get meetingLinkHelp => 'بدون رابط، يُنشأ لك غرفة فيديو.';

  @override
  String get meetingBrandAlwaysInvited => 'العلامة التجارية مدعوة دائمًا.';

  @override
  String get meetingPickDate => 'اختر التاريخ';

  @override
  String get meetingPickTime => 'اختر الساعة';

  @override
  String get meetingJoin => 'الانضمام إلى مكالمة الفيديو';

  @override
  String get meetingAddToCalendar => 'إضافة إلى أجندتي';

  @override
  String get meetingIcsSaved => 'تم حفظ ملف الأجندة.';

  @override
  String get meetingAccept => 'قبول';

  @override
  String get meetingDecline => 'رفض';

  @override
  String get meetingCancel => 'إلغاء الاجتماع';

  @override
  String get meetingCancelTitle => 'إلغاء هذا الاجتماع؟';

  @override
  String get meetingCancelBody => 'سيتم إبلاغ المدعوين.';

  @override
  String get meetingCancelled => 'ملغى';

  @override
  String meetingMyResponse(String response) {
    return 'ردّك: $response';
  }

  @override
  String get meetingResponseInvited => 'لم تُجب بعد';

  @override
  String get meetingResponseAccepted => 'سأحضر';

  @override
  String get meetingResponseDeclined => 'لن أحضر';

  @override
  String meetingOrganizedBy(String name) {
    return 'نظّمه $name';
  }

  @override
  String meetingWhen(String date, String time, int minutes) {
    return '$date الساعة $time · $minutes دقيقة';
  }

  @override
  String get meetingUpcoming => 'القادمة';

  @override
  String get meetingPast => 'السابقة';

  @override
  String get errorMeetingInThePast => 'يجب أن يبدأ الاجتماع في المستقبل.';

  @override
  String get errorMeetingTooFar => 'لا يمكن تخطيط اجتماع قبل أكثر من سنة.';

  @override
  String get errorAttendeeNotInTeam =>
      'لا يمكن دعوة سوى أعضاء الفريق الذين قبلوا.';

  @override
  String get errorMeetingNeedsGuests => 'ادعُ مشاركًا آخر على الأقل.';

  @override
  String get errorMeetingCancelled => 'تم إلغاء هذا الاجتماع.';

  @override
  String get errorMeetingLimitReached => 'تم بلوغ الحد الأقصى وهو 100 اجتماع.';

  @override
  String get calendarTitle => 'التقويم';

  @override
  String get calendarOpen => 'تقويم المشروع';

  @override
  String get agendaTitle => 'أجندتي';

  @override
  String get agendaHint =>
      'الاجتماعات والمواعيد النهائية والتصوير في جميع مشاريعك';

  @override
  String get calendarEmpty => 'لا شيء مخطط هذا الشهر.';

  @override
  String get calendarPrevious => 'الشهر السابق';

  @override
  String get calendarNext => 'الشهر التالي';

  @override
  String get calendarKindMeeting => 'اجتماع';

  @override
  String get calendarKindMilestone => 'موعد مرحلة';

  @override
  String get calendarKindTask => 'موعد مهمة';

  @override
  String get calendarKindShoot => 'تصوير';

  @override
  String get calendarAllDay => 'طوال اليوم';

  @override
  String calendarItemTime(String time, int minutes) {
    return '$time · $minutes دقيقة';
  }

  @override
  String calendarDayHeader(String date) {
    return '$date';
  }

  @override
  String get fileVersionDelete => 'حذف هذه النسخة';

  @override
  String fileVersionDeleteTitle(int n) {
    return 'حذف النسخة $n؟';
  }

  @override
  String get fileVersionDeleteBody => 'ستُحذف تعليقاتها. تبقى النسخ الأخرى.';

  @override
  String get fileCommentPageField => 'صفحة PDF (اختياري)';

  @override
  String fileCommentPageChip(int n) {
    return 'الصفحة $n';
  }

  @override
  String get fileCommentPinChip => 'علامة على الصورة';

  @override
  String get fileCommentPinHint => 'المس الصورة لوضع علامة.';

  @override
  String get fileCommentPinClear => 'إزالة العلامة';

  @override
  String get fileCommentPinPlaced => 'سيوضع التعليق على العلامة.';

  @override
  String get fileImageLoadError => 'تعذّر تحميل الصورة.';

  @override
  String get errorLastVersion =>
      'هذه هي النسخة الوحيدة: احذف الملف بدلًا من ذلك.';

  @override
  String get errorPageNotApplicable => 'لا يمكن إضافة صفحة إلا على ملف PDF.';

  @override
  String get errorPinNotApplicable => 'لا يمكن وضع علامة إلا على صورة.';

  @override
  String get errorPinIncomplete => 'العلامة غير مكتملة: المس الصورة مرة أخرى.';

  @override
  String get errorOnePositionOnly =>
      'للتعليق موضع واحد فقط: ثانية أو صفحة أو علامة.';

  @override
  String meetingConflicts(String names) {
    return 'مشغول في هذا الوقت: $names';
  }

  @override
  String get calendarViewMonth => 'شهر';

  @override
  String get calendarViewWeek => 'أسبوع';

  @override
  String get calendarPreviousWeek => 'الأسبوع السابق';

  @override
  String get calendarNextWeek => 'الأسبوع التالي';

  @override
  String calendarWeekRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get calendarEmptyWeek => 'لا شيء مخطط هذا الأسبوع.';

  @override
  String get projectViewList => 'قائمة';

  @override
  String get projectViewBoard => 'لوحة';

  @override
  String get projectBoardDropHint =>
      'اسحب مهمة من عمود إلى آخر لتغيير حالتها، أو المس حالتها.';

  @override
  String get adminTemplatesTitle => 'نماذج العقود';

  @override
  String get adminTemplatesHint => 'نص عقود التنازل عن الحقوق';

  @override
  String get adminTemplatesEmpty => 'لا توجد نماذج عقود.';

  @override
  String get adminTemplateNew => 'نموذج جديد';

  @override
  String get adminTemplateEdit => 'تعديل النموذج';

  @override
  String get adminTemplateCode => 'الرمز (أحرف كبيرة و _)';

  @override
  String get adminTemplateLanguage => 'اللغة';

  @override
  String get adminTemplateTitleField => 'عنوان العقد';

  @override
  String get adminTemplateBody => 'نص العقد';

  @override
  String get adminTemplateActive => 'متاح للعلامات التجارية';

  @override
  String get adminTemplateInactive => 'غير نشط';

  @override
  String get adminTemplateVariables =>
      'المتغيرات المتاحة (اكتبها بين قوسين مزدوجين)';

  @override
  String get adminTemplateDeleteTitle => 'حذف هذا النموذج؟';

  @override
  String get adminTemplateDeleteBody =>
      'تحتفظ العقود المقترحة أو الموقّعة بنصها.';

  @override
  String get errorTemplateUnknownVariable =>
      'يحتوي النص على متغير غير معروف: تحقق من المتغيرات بين القوسين المزدوجين.';

  @override
  String get errorTemplateAlreadyExists => 'يوجد نموذج بهذا الرمز بهذه اللغة.';

  @override
  String get projectBoardColumnEmpty => 'لا توجد مهام';

  @override
  String projectTaskDragHandle(String title) {
    return 'اسحب $title';
  }

  @override
  String get calendarDayFree => 'لا شيء مخطط';

  @override
  String get fieldTooShort => 'النص قصير جدًا.';

  @override
  String get invoicesTitle => 'مستنداتي';

  @override
  String get invoicesLinkHint => 'فواتير العمولة وكشوف الدفع.';

  @override
  String get invoicesIntro =>
      'كل دفعة يتم تحريرها تُنتج كشفًا؛ وعند تفعيل الفوترة تُصدر فاتورة بعمولة المنصة. المبالغ مصدرها الخادم.';

  @override
  String get invoicesEmpty => 'لا توجد مستندات بعد.';

  @override
  String get invoicesFilterAll => 'الكل';

  @override
  String get invoicesFilterInvoices => 'الفواتير';

  @override
  String get invoicesFilterStatements => 'الكشوف';

  @override
  String get invoiceKindInvoice => 'فاتورة عمولة';

  @override
  String get invoiceKindStatement => 'كشف دفع';

  @override
  String invoiceIssuedOn(String date) {
    return 'صدرت في $date';
  }

  @override
  String get invoiceGross => 'مبلغ الحصة';

  @override
  String get invoiceCommissionHt => 'العمولة دون احتساب الأداء';

  @override
  String invoiceVatLine(String percent) {
    return 'الأداء على القيمة المضافة ($percent٪)';
  }

  @override
  String get invoiceCommissionTtc => 'العمولة بعد احتساب الأداء';

  @override
  String get invoiceCommissionWithheld => 'العمولة المقتطعة';

  @override
  String get invoiceNetPaid => 'الصافي المدفوع';

  @override
  String get invoiceRecipient => 'المستلم';

  @override
  String get invoiceStatementNote => 'هذا الكشف ليس وثيقة جبائية.';

  @override
  String get invoicePdf => 'تنزيل ملف PDF';

  @override
  String get invoicePdfSaved => 'تم حفظ الملف.';

  @override
  String get billingTitle => 'هوية الفوترة';

  @override
  String get billingLinkHint =>
      'الاسم القانوني والمعرّف الجبائي والعنوان الظاهرة على مستنداتك.';

  @override
  String get billingIntro =>
      'تظهر هذه المعلومات على كشوفك وفواتيرك. المستند الذي صدر لا يتغيّر أبدًا.';

  @override
  String get billingMissing => 'أدخل هوية الفوترة لتظهر على مستنداتك القادمة.';

  @override
  String get billingLegalName => 'الاسم القانوني أو اسم الشركة';

  @override
  String get billingTaxId => 'المعرّف الجبائي (اختياري)';

  @override
  String get billingAddress => 'العنوان';

  @override
  String get billingCountry => 'البلد (رمز من حرفين، مثل TN)';

  @override
  String get adminInvoicesTitle => 'الفواتير والكشوف';

  @override
  String get adminInvoicesHint => 'كل المستندات الصادرة بترقيم متسلسل.';

  @override
  String get adminSettingInvoicingEnabled => 'تفعيل الفوترة (true أو false)';

  @override
  String get adminSettingInvoiceVat => 'الأداء المطبّق على العمولة (٪)';

  @override
  String get adminSettingInvoiceIssuerName =>
      'الفوترة: الاسم القانوني للمُصدِر';

  @override
  String get adminSettingInvoiceIssuerTaxId =>
      'الفوترة: المعرّف الجبائي للمُصدِر';

  @override
  String get adminSettingInvoiceIssuerAddress => 'الفوترة: عنوان المُصدِر';

  @override
  String get errorInvoicingNotConfigured =>
      'أدخل الاسم القانوني والمعرّف الجبائي وعنوان المُصدِر قبل تفعيل الفوترة.';

  @override
  String get errorPayoutProviderMismatch =>
      'حساب استلام المبدع لدى مزوّد دفع غير الذي حصّل هذه الدفعة. تبقى الأموال في الضمان: يرجى التواصل مع الدعم.';

  @override
  String get invoicesFilterCertificates => 'الشهادات';

  @override
  String get invoiceKindCertificate => 'شهادة الاقتطاع من المورد';

  @override
  String invoiceWithholdingLine(String percent) {
    return 'الاقتطاع من المورد ($percent٪)';
  }

  @override
  String get invoiceCertificateNote =>
      'اقتطاع تم من مبلغ دفعتك: تقوم المنصة بتسديده إلى الإدارة الجبائية.';

  @override
  String get earningsTotalWithheld => 'الاقتطاع من المورد';

  @override
  String earningsShareWithheld(String amount) {
    return 'الاقتطاع من المورد: $amount';
  }

  @override
  String agencyPayoutWithheld(String amount) {
    return 'الاقتطاع من المورد: $amount';
  }

  @override
  String get adminCreatorExempt => 'الإعفاء من الاقتطاع';

  @override
  String get adminCreatorExemptTitle => 'الإعفاء من الاقتطاع من المورد؟';

  @override
  String get adminCreatorExemptBody =>
      'لن يخضع هذا المبدع للاقتطاع من المورد في دفعاته القادمة. الحصص التي تم تحريرها لا تتغير. لا يُمنح إلا بوثيقة داعمة.';

  @override
  String get adminCreatorUnexempt => 'إعادة الاقتطاع';

  @override
  String get adminCreatorUnexemptTitle => 'إعادة الاقتطاع من المورد؟';

  @override
  String get adminCreatorUnexemptBody =>
      'ستخضع دفعات هذا المبدع القادمة للاقتطاع من المورد مجددًا.';

  @override
  String get adminCreatorExemptBadge => 'معفى من الاقتطاع';

  @override
  String get adminSettingWithholdingEnabled =>
      'تفعيل الاقتطاع من المورد (true أو false)';

  @override
  String get adminSettingWithholdingPercent => 'الاقتطاع من المورد: النسبة (٪)';

  @override
  String get adminSettingWithholdingBase =>
      'الاقتطاع من المورد: الأساس (NET أو GROSS)';

  @override
  String get errorWithholdingNotConfigured =>
      'حدّد أولًا نسبة اقتطاع أكبر من 0؛ وعطّل الاقتطاع قبل إعادة النسبة إلى 0.';

  @override
  String get errorWithholdingNeedsInvoicing =>
      'يتطلب الاقتطاع من المورد تفعيل الفوترة: فعّل الفوترة أولًا ولا تعطّلها ما دام الاقتطاع مفعّلًا.';

  @override
  String get walletTitle => 'محفظتي';

  @override
  String get walletLinkHint => 'الرصيد والحساب البنكي وطلبات السحب';

  @override
  String get walletIntro =>
      'اختر طريقة قبض مستحقاتك: تلقائيًا على حساب Stripe الخاص بك، أو في هذه المحفظة التي تسحبها بتحويل بنكي.';

  @override
  String get walletBalanceTitle => 'الرصيد';

  @override
  String get walletNoBalance => 'لا يوجد أي مبلغ حتى الآن.';

  @override
  String walletBalanceAvailable(String amount) {
    return 'المتاح: $amount';
  }

  @override
  String walletPending(String amount) {
    return 'منها $amount قيد السحب';
  }

  @override
  String get walletModeTitle => 'طريقة القبض';

  @override
  String get walletModeStripe => 'حساب Stripe';

  @override
  String get walletModeWallet => 'المحفظة';

  @override
  String get walletModeStripeHint =>
      'تُحوَّل حصصك تلقائيًا إلى حساب Stripe فور الإفراج عنها.';

  @override
  String get walletModeWalletHint =>
      'تُضاف حصصك إلى رصيدك. تطلب سحبًا ثم يرسل لك فريق YouGC تحويلًا بنكيًا.';

  @override
  String get walletStripeNotReady =>
      'للعودة إلى حساب Stripe، فعّل حساب الدفع الخاص بك أولًا.';

  @override
  String get walletBankTitle => 'الحساب البنكي';

  @override
  String get walletBankNone => 'لا يوجد حساب محفوظ.';

  @override
  String walletBankLast4(String last4) {
    return 'حساب ينتهي بـ $last4';
  }

  @override
  String get walletBankAdd => 'إضافة حسابي';

  @override
  String get walletBankEdit => 'تعديل حسابي';

  @override
  String get walletBankHolder => 'صاحب الحساب';

  @override
  String get walletBankName => 'البنك';

  @override
  String get walletBankNumber => 'رقم الحساب (RIB أو IBAN)';

  @override
  String get walletBankNumberHelp =>
      'يُحفظ مشفّرًا؛ يبقى ظاهرًا آخر 4 أرقام فقط.';

  @override
  String get walletWithdrawTitle => 'السحب';

  @override
  String get walletWithdrawHelp =>
      'اطلب سحب كل رصيدك أو جزء منه. طلب واحد في كل مرة.';

  @override
  String walletWithdrawMin(String amount) {
    return 'الحد الأدنى للسحب: $amount';
  }

  @override
  String get walletWithdrawNeedsBank => 'سجّل حسابك البنكي أولًا.';

  @override
  String get walletWithdrawAction => 'طلب سحب';

  @override
  String get walletWithdrawAmount => 'المبلغ المراد سحبه';

  @override
  String get walletWithdrawSent =>
      'تم إرسال الطلب. سيتم إشعارك فور إجراء التحويل.';

  @override
  String walletOpenBody(String amount) {
    return 'سحب بقيمة $amount في انتظار التحويل.';
  }

  @override
  String get walletCancel => 'إلغاء الطلب';

  @override
  String get walletCancelTitle => 'إلغاء هذا السحب؟';

  @override
  String get walletCancelBody => 'يعود المبلغ إلى رصيدك.';

  @override
  String get walletHistory => 'السجل';

  @override
  String get walletHistoryEntries => 'الحركات';

  @override
  String get walletHistoryWithdrawals => 'عمليات السحب';

  @override
  String get walletHistoryEntriesEmpty => 'لا توجد حركات حتى الآن.';

  @override
  String get walletHistoryWithdrawalsEmpty => 'لا توجد عمليات سحب حتى الآن.';

  @override
  String get walletEntryRelease => 'حصة مُفرَج عنها';

  @override
  String get walletEntryHold => 'سحب مطلوب';

  @override
  String get walletEntryReturn => 'مبلغ مُسترَد';

  @override
  String get walletEntryUnknown => 'حركة';

  @override
  String get withdrawalStatusRequested => 'قيد الانتظار';

  @override
  String get withdrawalStatusPaid => 'تم التحويل';

  @override
  String get withdrawalStatusRejected => 'مرفوض';

  @override
  String get withdrawalStatusCancelled => 'ملغى';

  @override
  String get withdrawalStatusUnknown => 'حالة غير معروفة';

  @override
  String withdrawalReference(String reference) {
    return 'مرجع التحويل: $reference';
  }

  @override
  String withdrawalNote(String note) {
    return 'ملاحظة: $note';
  }

  @override
  String get adminWithdrawalsTitle => 'عمليات السحب';

  @override
  String get adminWithdrawalsHint => 'تحويلات يجب إجراؤها للمبدعين';

  @override
  String get adminWithdrawalsEmpty => 'لا توجد عمليات سحب في هذه القائمة.';

  @override
  String get adminWithdrawalsExport => 'تصدير بصيغة CSV';

  @override
  String get adminWithdrawalsExportSaved =>
      'تم حفظ الملف. يظهر رقم الحساب بآخر 4 أحرف فقط.';

  @override
  String adminWithdrawalHolder(String name) {
    return 'صاحب الحساب: $name';
  }

  @override
  String adminWithdrawalBank(String name) {
    return 'البنك: $name';
  }

  @override
  String adminWithdrawalAccount(String number) {
    return 'الحساب: $number';
  }

  @override
  String get adminWithdrawalMarkPaid => 'وضع علامة «تم التحويل»';

  @override
  String get adminWithdrawalReject => 'رفض';

  @override
  String get adminWithdrawalPaidTitle => 'هل تم التحويل؟';

  @override
  String get adminWithdrawalPaidBody =>
      'أجرِ التحويل من بنكك أولًا ثم أدخل مرجعه. سيتم إشعار المبدع.';

  @override
  String get adminWithdrawalPaidReference => 'مرجع التحويل';

  @override
  String get adminWithdrawalPaidRequired => 'أدخل مرجع التحويل.';

  @override
  String get adminWithdrawalRejectTitle => 'رفض هذا السحب؟';

  @override
  String get adminWithdrawalRejectBody =>
      'يعود المبلغ إلى رصيد المبدع وسيرى سببك.';

  @override
  String get adminWithdrawalRejectReason => 'سبب الرفض';

  @override
  String get adminWithdrawalRejectRequired => 'أدخل سبب الرفض.';

  @override
  String get earningsGratuity => 'إكرامية أو مكافأة';

  @override
  String get gratuitySection => 'إكرامية أو مكافأة';

  @override
  String get gratuityBrandHint =>
      'اشكر أحد مبدعي الفريق: يستلم المبلغ فورًا دون ضمان.';

  @override
  String get gratuityCreatorHint =>
      'ما قدّمته لك العلامة فوق السعر المتفق عليه.';

  @override
  String get gratuityNone => 'لا شيء حتى الآن.';

  @override
  String get gratuityAction => 'تقديم إكرامية أو مكافأة';

  @override
  String get gratuityTitle => 'إكرامية أو مكافأة';

  @override
  String get gratuityIntro =>
      'هذه الدفعة منفصلة عن الحجز وتصل إلى المبدع فور تأكيدها. وهي نهائية.';

  @override
  String get gratuityCreator => 'المبدع';

  @override
  String get gratuityKind => 'النوع';

  @override
  String get gratuityKindTip => 'إكرامية';

  @override
  String get gratuityKindBonus => 'مكافأة';

  @override
  String get gratuityAmount => 'المبلغ';

  @override
  String get gratuityMessage => 'رسالة إلى المبدع';

  @override
  String get gratuityFinal => 'نهائي: لا يمكن استرداد الإكرامية.';

  @override
  String get gratuityPay => 'ادفع';

  @override
  String get gratuityPaid => 'شكرًا! استلم المبدع إكراميته.';

  @override
  String get gratuityConfirmTitle => 'تأكيد الدفع؟';

  @override
  String gratuityConfirmBody(String amount) {
    return 'ستدفع $amount. هذه الدفعة نهائية.';
  }

  @override
  String get gratuityConfirmAction => 'ادفع الآن';

  @override
  String get gratuityStatusPending => 'قيد الانتظار';

  @override
  String get gratuityStatusPaid => 'مدفوع';

  @override
  String get gratuityStatusFailed => 'فشل';

  @override
  String get retainersTitle => 'الالتزامات الشهرية';

  @override
  String get brandHomeRetainersHint => 'مبلغ ثابت كل شهر مع مبدع';

  @override
  String get creatorHomeRetainersHint => 'التزاماتك الشهرية مع العلامات';

  @override
  String get retainersEmptyBrand =>
      'لا توجد التزامات. اقترح واحدًا من ملف مبدع.';

  @override
  String get retainersEmptyCreator => 'لا توجد التزامات حتى الآن.';

  @override
  String get retainersFilterAll => 'الكل';

  @override
  String get retainerStatusProposed => 'مقترح';

  @override
  String get retainerStatusActive => 'نشط';

  @override
  String get retainerStatusDeclined => 'مرفوض';

  @override
  String get retainerStatusEnded => 'منتهٍ';

  @override
  String get retainerStatusUnknown => 'حالة غير معروفة';

  @override
  String retainerMonthly(String amount) {
    return '$amount شهريًا';
  }

  @override
  String retainerFrom(String date) {
    return 'ابتداءً من $date';
  }

  @override
  String retainerUntil(String date) {
    return 'حتى $date';
  }

  @override
  String retainerNext(String date) {
    return 'الشهر القادم مستحق في $date';
  }

  @override
  String retainerDelivery(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'التسليم خلال $days يوم',
      many: 'التسليم خلال $days يومًا',
      few: 'التسليم خلال $days أيام',
      two: 'التسليم خلال يومين',
      one: 'التسليم خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get retainerTitle => 'التزام شهري';

  @override
  String retainerWithCreator(String name) {
    return 'مع $name';
  }

  @override
  String retainerWithBrand(String name) {
    return 'مع $name';
  }

  @override
  String retainerEndedReason(String reason) {
    return 'انتهى: $reason';
  }

  @override
  String get retainerManualPayBrand =>
      'في كل شهر يُنشأ حجز وتدفعه بنفسك (دفع آمن بالضمان). لا يُسحب أي مبلغ تلقائيًا.';

  @override
  String get retainerManualPayCreator =>
      'في كل شهر تتلقى العلامة حجزًا للدفع؛ وتُدفع لك مستحقاتك كالمعتاد عبر الضمان.';

  @override
  String get retainerAccept => 'قبول';

  @override
  String get retainerDecline => 'رفض';

  @override
  String get retainerDeclineTitle => 'رفض هذا الالتزام؟';

  @override
  String get retainerDeclineBody => 'سيتم إشعار العلامة.';

  @override
  String get retainerWithdraw => 'سحب الاقتراح';

  @override
  String get retainerEndAction => 'إنهاء الالتزام';

  @override
  String get retainerEndTitle => 'إنهاء هذا الالتزام؟';

  @override
  String get retainerEndBody =>
      'لن تُنشأ حجوزات جديدة. تبقى الأشهر المنشأة مستحقة.';

  @override
  String get retainerEndReason => 'السبب (اختياري)';

  @override
  String get retainerCycles => 'الأشهر المنشأة';

  @override
  String get retainerNoCycle => 'لم يُنشأ أي شهر بعد.';

  @override
  String get retainerCycleBrand => 'حجز الشهر المطلوب دفعه';

  @override
  String get retainerCycleCreator => 'حجز الشهر';

  @override
  String get retainerProposeAction => 'اقتراح التزام شهري';

  @override
  String get retainerFormTitle => 'اقتراح التزام';

  @override
  String retainerFormFor(String name) {
    return 'لـ $name';
  }

  @override
  String get retainerFormHint =>
      'يقبل المبدع أو يرفض. بعد القبول يُنشأ حجز كل شهر.';

  @override
  String get retainerFieldTitle => 'العنوان';

  @override
  String get retainerFieldDescription => 'ما يُسلَّم كل شهر';

  @override
  String get retainerFieldAmount => 'المبلغ الشهري';

  @override
  String get retainerFieldDelivery => 'مدة التسليم (أيام)';

  @override
  String get retainerFieldStart => 'الشهر الأول';

  @override
  String get retainerFieldEnd => 'نهاية الالتزام';

  @override
  String get retainerStartRequired => 'اختر تاريخ البداية.';

  @override
  String get retainerPropose => 'إرسال الاقتراح';

  @override
  String get adminSettingWalletMinWithdrawal =>
      'الحد الأدنى للسحب من المحفظة (0 = بلا حد)';

  @override
  String get adminSettingGratuityCommission =>
      'عمولة على الإكراميات والمكافآت (%)';

  @override
  String get errorStripeAccountNotReady =>
      'حساب Stripe الخاص بك غير مفعّل بعد: أكمل تفعيله قبل اختياره.';

  @override
  String get errorBankAccountInvalid => 'رقم الحساب هذا غير صالح.';

  @override
  String get errorBankAccountRequired => 'سجّل حسابك البنكي أولًا.';

  @override
  String get errorWithdrawalBelowMinimum =>
      'هذا المبلغ أقل من الحد الأدنى للسحب.';

  @override
  String get errorInsufficientBalance => 'رصيدك لا يكفي لهذا المبلغ.';

  @override
  String get errorWithdrawalAlreadyOpen => 'يوجد طلب سحب قيد المعالجة بالفعل.';

  @override
  String get errorWithdrawalNotOpen => 'تمت معالجة هذا الطلب بالفعل.';

  @override
  String get errorCreatorNotInBooking => 'هذا المبدع ليس ضمن فريق هذا الحجز.';

  @override
  String get errorRetainerStartInThePast =>
      'لا يمكن أن يكون تاريخ البداية في الماضي.';

  @override
  String get errorRetainerEndInvalid => 'يجب أن تأتي النهاية بعد البداية.';

  @override
  String get errorRetainerNotEndable => 'لم يعد بالإمكان إنهاء هذا الالتزام.';

  @override
  String get errorRetainerNotProposed => 'تم الرد على هذا الاقتراح بالفعل.';

  @override
  String get retainerProposed => 'تم إرسال الاقتراح.';

  @override
  String get subscriptionTitle => 'اشتراكي';

  @override
  String get brandHomeSubscriptionHint => 'باقة لتخفيض العمولة';

  @override
  String get subscriptionIntro =>
      'تحدّد الباقة عمولة المنصّة على مدفوعاتك لمدّة شهر. تدفع شهرًا بشهر، دون أي خصم تلقائي.';

  @override
  String get subscriptionCurrentTitle => 'الباقة الحالية';

  @override
  String get subscriptionNone => 'لا توجد باقة سارية: تُطبَّق العمولة العادية.';

  @override
  String subscriptionPeriod(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String subscriptionNextPaid(String start, String end) {
    return 'الشهر التالي مدفوع مسبقًا: من $start إلى $end';
  }

  @override
  String subscriptionEffectiveRate(String percent) {
    return 'العمولة المطبّقة على مدفوعاتك: $percent٪';
  }

  @override
  String subscriptionStandardRate(String percent) {
    return 'العمولة العادية: $percent٪';
  }

  @override
  String get subscriptionPlansTitle => 'الباقات';

  @override
  String get subscriptionPlansNone => 'لا توجد باقة معروضة حاليًا.';

  @override
  String subscriptionPlanPrice(String price) {
    return '$price شهريًا';
  }

  @override
  String subscriptionPlanRate(String percent) {
    return 'العمولة: $percent٪';
  }

  @override
  String get subscriptionSubscribe => 'اشترك لمدّة شهر';

  @override
  String get subscriptionRenew => 'جدّد لمدّة شهر';

  @override
  String get subscriptionChangeLater =>
      'يمكنك تغيير الباقة عند انتهاء الفترة المدفوعة.';

  @override
  String get subscriptionConfirmTitle => 'تأكيد الدفع؟';

  @override
  String subscriptionConfirmBody(String plan, String amount) {
    return 'ستدفع $amount مقابل شهر من باقة $plan. لا يوجد خصم تلقائي: تجدّد بنفسك في نهاية الشهر.';
  }

  @override
  String get subscriptionConfirmAction => 'ادفع الآن';

  @override
  String get subscriptionPaid => 'شكرًا! باقتك مفعّلة.';

  @override
  String get subscriptionStatusPending => 'في انتظار الدفع';

  @override
  String get subscriptionStatusActive => 'سارية';

  @override
  String get subscriptionStatusFailed => 'فاشلة';

  @override
  String get subscriptionStatusExpired => 'منتهية';

  @override
  String get subscriptionStatusUnknown => 'غير معروف';

  @override
  String get adminPlansTitle => 'باقات الاشتراك';

  @override
  String get adminPlansHint =>
      'السعر الشهري والعمولة المطبّقة على العلامات المشتركة';

  @override
  String get adminPlansEmpty => 'لا توجد باقة بعد.';

  @override
  String get adminPlanNew => 'باقة جديدة';

  @override
  String get adminPlanEdit => 'تعديل الباقة';

  @override
  String get adminPlanCode => 'الرمز';

  @override
  String get adminPlanCodeRule => 'أحرف صغيرة وأرقام و - و _ فقط.';

  @override
  String get adminPlanName => 'الاسم';

  @override
  String get adminPlanDescription => 'الوصف';

  @override
  String get adminPlanPrice => 'السعر الشهري';

  @override
  String get adminPlanCommission => 'العمولة (٪)';

  @override
  String get adminPlanSort => 'ترتيب العرض';

  @override
  String get adminPlanActive => 'معروضة للعلامات';

  @override
  String get adminPlanInactive => 'معطّلة';

  @override
  String get adminPlanSaved => 'تم حفظ الباقة.';

  @override
  String get adminPlanFrozenHint =>
      'الفترات المدفوعة سابقًا تحتفظ بسعرها ونسبتها؛ تتغيّر الاشتراكات القادمة فقط.';

  @override
  String get adminSubscriptionsTitle => 'اشتراكات العلامات';

  @override
  String get adminSubscriptionsHint => 'من مشترك في أي باقة';

  @override
  String get adminSubscriptionsEmpty => 'لا يوجد اشتراك.';

  @override
  String get errorPlanCodeTaken => 'هذا الرمز مستخدم في باقة أخرى.';

  @override
  String get errorPlanNotAvailable => 'هذه الباقة لم تعد معروضة.';

  @override
  String get errorSubscriptionActive =>
      'توجد باقة سارية: يمكنك التغيير عند انتهاء الفترة المدفوعة.';

  @override
  String get errorSubscriptionAlreadyRenewed => 'الشهر التالي مدفوع بالفعل.';

  @override
  String get homeGreeting => 'مرحبًا';

  @override
  String get commonSeeAll => 'عرض الكل';

  @override
  String get brandHeroTitle => 'أطلق إنتاجك القادم';

  @override
  String get brandHomeShortcutsTitle => 'اختصارات';

  @override
  String get brandHomeCategoriesTitle => 'ماذا تريد أن تنتج؟';

  @override
  String get jobSectionNeed => 'الاحتياج';

  @override
  String get jobSectionBudget => 'الميزانية والمكان';

  @override
  String get jobSectionSchedule => 'الجدول الزمني';

  @override
  String get quoteSectionProject => 'مشروعك';

  @override
  String get quoteSectionBudget => 'الميزانية التقريبية';

  @override
  String get billingSectionIdentity => 'هوية الفوترة';

  @override
  String get billingSectionAddress => 'العنوان والبلد';

  @override
  String get gigSectionOffer => 'عرضك';

  @override
  String get profileSectionIdentity => 'الهوية';

  @override
  String get profileSectionRoles => 'المهن';

  @override
  String get profileSectionAbout => 'نبذة عنك';

  @override
  String get profileSectionRates => 'الأسعار والخبرة';

  @override
  String get brandSectionCompany => 'شركتك';

  @override
  String get brandSectionPresentation => 'التعريف';

  @override
  String get brandSectionBudget => 'الميزانية الافتراضية';

  @override
  String get adminSettingSection => 'تعديل إعداد';

  @override
  String get retainerSectionOffer => 'الاتفاق';

  @override
  String get retainerSectionTerms => 'الأجر الشهري';

  @override
  String get retainerSectionSchedule => 'الجدول الزمني';

  @override
  String get contractSectionParties => 'المبدع والنموذج';

  @override
  String get contractSectionUsage => 'الوسائط والنطاق';

  @override
  String get contractSectionDuration => 'مدة الاستخدام';

  @override
  String get contractSectionExclusivity => 'الحصرية';

  @override
  String get agencySectionIdentity => 'هوية الوكالة';

  @override
  String get agencySectionManager => 'مسؤول الحساب';

  @override
  String get ugcSectionAudience => 'الشبكة والجمهور';

  @override
  String get ugcSectionOffer => 'السعر والشروط';

  @override
  String get ugcSectionTopics => 'المجالات والمواضيع';

  @override
  String get ugcBriefSectionContent => 'الموجز';

  @override
  String get adminPlanSectionIdentity => 'الباقة';

  @override
  String get adminPlanSectionPricing => 'السعر والعمولة';

  @override
  String get adminTemplateSectionIdentity => 'التعريف';

  @override
  String get adminTemplateSectionText => 'نص العقد';

  @override
  String get adminTeamSectionIdentity => 'الفريق';

  @override
  String get gratuitySectionWho => 'لمن';

  @override
  String get gratuitySectionAmount => 'المبلغ والرسالة';

  @override
  String get creatorProfileGroupPublic => 'واجهتي';

  @override
  String get creatorProfileGroupMoney => 'أموالي';

  @override
  String get contentWelcomeTitle =>
      'اعثروا على المبدعين المناسبين. وادفعوا بكل ثقة.';

  @override
  String get contentWelcomeSubtitle =>
      'إنتاجات الصورة والفيديو وحملات المحتوى الذي ينشئه المستخدمون ومهام الاستشارة: يبقى المبلغ في الضمان إلى حين اعتماد التسليم.';

  @override
  String get contentHowTitle => 'كيف تعمل المنصة';

  @override
  String get contentStep1Title => 'صِفوا مشروعكم';

  @override
  String get contentStep1Body => 'موجز مرشَد، وتقترح المنصة مبدعين مناسبين.';

  @override
  String get contentStep2Title => 'اختاروا فريقكم';

  @override
  String get contentStep2Body =>
      'ملفات موثَّقة وتقييمات وأسعار وأوقات توفر قبل الحجز.';

  @override
  String get contentStep3Title => 'ادفعوا في الضمان';

  @override
  String get contentStep3Body => 'تُحفظ الأموال ولا تُحرَّر إلا بعد الاعتماد.';

  @override
  String get contentStep4Title => 'استلموا واعتمدوا';

  @override
  String get contentStep4Body =>
      'تُسلَّم الملفات عبر المنصة، مع إمكانية المراجعة وتقييم في النهاية.';

  @override
  String get contentForBrands => 'للعلامات التجارية';

  @override
  String get contentForCreators => 'للمبدعين';

  @override
  String get contentForCreatorsBody =>
      'احصلوا على مهام وسلِّموا ملفاتكم واقبضوا مباشرة.';

  @override
  String get contentForBrandsBody =>
      'احجزوا فريقًا أو أطلقوا حملة تضم من 10 إلى 120 مبدعًا.';

  @override
  String get contentRolesTitle => 'التخصصات';

  @override
  String get contentResourcesTitle => 'موارد';

  @override
  String get contentResourcesSubtitle =>
      'أدلة عملية للعلامات التجارية والمبدعين.';

  @override
  String get contentFaqTitle => 'الأسئلة الشائعة';

  @override
  String get contentHelpTitle => 'المساعدة';

  @override
  String get contentHelpSubtitle => 'إجابات عن الأسئلة الأكثر تكرارًا.';

  @override
  String get contentLegalTerms => 'شروط الاستخدام';

  @override
  String get contentLegalPrivacy => 'سياسة الخصوصية';

  @override
  String get contentCategoryAll => 'الكل';

  @override
  String get contentCategoryPayment => 'الدفع';

  @override
  String get contentCategoryCreators => 'المبدعون';

  @override
  String get contentCategoryBrands => 'العلامات التجارية';

  @override
  String get contentCategoryBookings => 'الحجوزات';

  @override
  String get contentCategoryAccount => 'الحساب';

  @override
  String get contentCategoryGeneral => 'عام';

  @override
  String get contentEmpty => 'لا شيء لعرضه حاليًا.';

  @override
  String get contentFallbackNotice =>
      'هذا النص غير متوفر بلغتكم بعد: تُعرض النسخة الفرنسية.';

  @override
  String contentPublishedOn(String date) {
    return 'نُشر في $date';
  }

  @override
  String get contentFindCreators => 'ابحثوا عن مبدعين';

  @override
  String get contentLegalHint =>
      'بإنشاء حساب فإنكم توافقون على شروط الاستخدام وسياسة الخصوصية.';

  @override
  String get contentBack => 'العودة إلى الرئيسية';

  @override
  String get contentSettingsHelp => 'المساعدة والمعلومات القانونية';

  @override
  String get adminContentTitle => 'المحتوى العام';

  @override
  String get adminContentEntry =>
      'المحتوى العام (القانوني، الأسئلة الشائعة، الموارد، التخصصات)';

  @override
  String get adminContentNew => 'صفحة جديدة';

  @override
  String get adminContentEdit => 'تعديل الصفحة';

  @override
  String get adminContentKind => 'النوع';

  @override
  String get adminContentKindLegal => 'قانوني';

  @override
  String get adminContentKindFaq => 'الأسئلة الشائعة';

  @override
  String get adminContentKindArticle => 'مورد';

  @override
  String get adminContentKindRole => 'تخصص';

  @override
  String get adminContentSlug => 'المعرّف المختصر';

  @override
  String get adminContentSlugHelp =>
      'أحرف وأرقام وشرطة وشرطة سفلية. لا يتغير بعد الإنشاء.';

  @override
  String get adminContentLanguage => 'اللغة';

  @override
  String get adminContentTitleField => 'العنوان';

  @override
  String get adminContentSummary => 'ملخص (اختياري)';

  @override
  String get adminContentBody => 'النص';

  @override
  String get adminContentBodyHelp =>
      '«## » للعنوان، «- » للنقطة، وسطر فارغ بين الفقرات.';

  @override
  String get adminContentCategory => 'الفئة (اختيارية)';

  @override
  String get adminContentOrder => 'ترتيب العرض';

  @override
  String get adminContentPublished => 'منشور';

  @override
  String get adminContentDraft => 'مسودة';

  @override
  String get adminContentDeleteTitle => 'حذف هذه الصفحة؟';

  @override
  String get adminContentDeleteBody => 'لن يتمكن أي شخص من رؤيتها بعد الآن.';

  @override
  String get adminContentSaved => 'تم حفظ الصفحة.';

  @override
  String get adminContentEmpty => 'لا توجد صفحات في هذا النوع.';

  @override
  String get adminContentHint =>
      'النصوص القانونية والأسئلة الشائعة والموارد وصفحات التخصصات';

  @override
  String get adminContentSectionIdentity => 'التعريف';

  @override
  String get adminContentSectionText => 'النص';

  @override
  String get adminContentSectionDisplay => 'العرض';

  @override
  String get errorContentAlreadyExists =>
      'توجد صفحة بالفعل بنفس النوع والمعرّف واللغة.';

  @override
  String get supportTitle => 'الدعم';

  @override
  String get supportMyTickets => 'طلباتي';

  @override
  String get supportNew => 'طلب جديد';

  @override
  String get supportEmpty => 'لا توجد طلبات بعد.';

  @override
  String get supportEmptyHint =>
      'اطّلعوا أولًا على المساعدة: قد تجدون الإجابة هناك.';

  @override
  String get supportContactTeam => 'تواصلوا مع الفريق';

  @override
  String get supportOpenHelp => 'عرض المساعدة';

  @override
  String get supportFieldCategory => 'الموضوع';

  @override
  String get supportCategoryGeneral => 'سؤال عام';

  @override
  String get supportCategoryPayment => 'الدفع';

  @override
  String get supportCategoryAccount => 'الحساب';

  @override
  String get supportCategoryTechnical => 'مشكلة تقنية';

  @override
  String get supportCategoryMediation => 'وساطة';

  @override
  String get supportFieldSubject => 'العنوان';

  @override
  String get supportFieldBody => 'رسالتكم';

  @override
  String get supportSend => 'إرسال';

  @override
  String get supportReplyLabel => 'ردّكم';

  @override
  String get supportLinkedBooking => 'مرتبطة بحجز';

  @override
  String get supportOpenBooking => 'عرض الحجز';

  @override
  String get supportStatusOpen => 'بانتظار الفريق';

  @override
  String get supportStatusAnswered => 'ردّ الفريق';

  @override
  String get supportStatusClosed => 'مغلقة';

  @override
  String get supportClose => 'إغلاق الطلب';

  @override
  String get supportReopen => 'إعادة فتح';

  @override
  String get supportCloseTitle => 'إغلاق هذا الطلب؟';

  @override
  String get supportCloseBody => 'يمكنكم إعادة فتحه لاحقًا.';

  @override
  String get supportTeam => 'فريق YouGC';

  @override
  String get supportYou => 'أنتم';

  @override
  String get supportClosedNotice =>
      'هذا الطلب مغلق. أعيدوا فتحه لمتابعة الكتابة.';

  @override
  String get supportMediationTitle => 'طلب وساطة';

  @override
  String get supportMediationIntro =>
      'يساعدكم أحد أعضاء الفريق مع الطرف الآخر على إيجاد اتفاق قبل فتح نزاع. لا تُجمَّد أي أموال ولا تُنقل.';

  @override
  String get supportMediationHint =>
      'هل هناك خلاف؟ اطلبوا مساعدة الفريق قبل فتح نزاع.';

  @override
  String get supportRequester => 'صاحب الطلب';

  @override
  String get supportNeedsBooking => 'الوساطة تخص حجزًا: افتحوها من صفحة الحجز.';

  @override
  String get adminSupportTitle => 'الدعم';

  @override
  String get adminSupportHint => 'طلبات العلامات التجارية والمبدعين';

  @override
  String get adminSupportEmpty => 'لا توجد طلبات في هذه الحالة.';

  @override
  String get errorSupportTicketClosed => 'هذا الطلب مغلق.';

  @override
  String get errorSupportTicketLimit =>
      'لديكم 5 طلبات مفتوحة بالفعل: انتظروا ردًا أو أغلقوا أحدها.';

  @override
  String get errorSupportTicketFull =>
      'هذه المحادثة ممتلئة: افتحوا طلبًا جديدًا.';

  @override
  String get errorMediationNeedsBooking => 'الوساطة تخص حجزًا.';

  @override
  String get errorMediationAlreadyOpen =>
      'توجد وساطة مفتوحة بالفعل لهذا الحجز.';

  @override
  String get errorSupportForbidden => 'هذا الإجراء غير متاح لحسابكم.';

  @override
  String get onboardingTitle => 'للبدء على أفضل وجه';

  @override
  String onboardingProgress(int done, int total) {
    return 'تم إنجاز $done من $total خطوات';
  }

  @override
  String get onboardingStepDone => 'تم';

  @override
  String get onboardingStepTodo => 'للإنجاز';

  @override
  String get onboardingCreatorProfileTitle => 'أكمل ملفك الشخصي';

  @override
  String get onboardingCreatorProfileHint =>
      'نبذة وموقعك يطمئنان العلامات التجارية.';

  @override
  String get onboardingPortfolioTitle => 'أضف معرض أعمالك';

  @override
  String get onboardingPortfolioHint => 'اعرض عملاً حديثاً واحداً على الأقل.';

  @override
  String get onboardingRatesTitle => 'حدّد أسعارك';

  @override
  String get onboardingRatesHint =>
      'نطاق الأسعار يساعد العلامات التجارية على إيجادك.';

  @override
  String get onboardingPayoutTitle => 'اضبط طريقة قبض مستحقاتك';

  @override
  String get onboardingPayoutHint => 'لتقبض أجرك عند نهاية كل مهمة.';

  @override
  String get onboardingVerifiedTitle => 'اعتماد ملفك من الفريق';

  @override
  String get onboardingVerifiedHint => 'نراجع ملفك ونُعلمك فور الانتهاء.';

  @override
  String get onboardingBrandProfileTitle => 'عرّف بعلامتك التجارية';

  @override
  String get onboardingBrandProfileHint => 'مجالك ووصف مختصر.';

  @override
  String get onboardingFirstProjectTitle => 'أطلق مشروعك الأول';

  @override
  String get onboardingFirstProjectHint => 'إنتاج أو مهمة أو حملة.';

  @override
  String get onboardingFirstPaymentTitle => 'ادفع عبر الضمان';

  @override
  String get onboardingFirstPaymentHint => 'أموالك محمية إلى حين التسليم.';

  @override
  String get rewardsTitle => 'العروض والإحالة';

  @override
  String get rewardsIntro =>
      'رمز ترويجي أو إحالة يخفّضان عمولة المنصة على دفعاتك القادمة. الدفعة التي أُنشئت سابقاً تحتفظ بنسبتها.';

  @override
  String get rewardsAppliedLabel => 'العمولة المطبّقة';

  @override
  String rewardsStandardCaption(String percent) {
    return 'العمولة العادية: $percent٪';
  }

  @override
  String get rewardsPromoSection => 'رمز ترويجي';

  @override
  String get rewardsPromoField => 'الرمز الترويجي';

  @override
  String get rewardsPromoAction => 'تفعيل الرمز';

  @override
  String get rewardsPromoDone => 'تم تفعيل الرمز.';

  @override
  String get rewardsGrantsTitle => 'خصوماتي';

  @override
  String get rewardsGrantsEmpty => 'لا توجد خصومات حالياً.';

  @override
  String get rewardsGrantPromo => 'رمز ترويجي';

  @override
  String get rewardsGrantReferral => 'إحالة';

  @override
  String get rewardsGrantActive => 'سارية';

  @override
  String get rewardsGrantEnded => 'منتهية';

  @override
  String rewardsGrantPeriod(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String rewardsGrantRate(String percent) {
    return 'العمولة $percent٪';
  }

  @override
  String get rewardsReferralTitle => 'الإحالة';

  @override
  String get rewardsReferralCode => 'رمز الإحالة الخاص بي';

  @override
  String get rewardsReferralCopy => 'نسخ الرمز';

  @override
  String get rewardsReferralCopied => 'تم نسخ الرمز.';

  @override
  String rewardsReferralStats(int referred, int rewarded) {
    return '$referred علامات أُحيلت، $rewarded تمت مكافأتها';
  }

  @override
  String rewardsReferralReward(String percent, int days) {
    return 'المكافأة: عمولة $percent٪ لمدة $days يوماً لك ولمن أحلته، منذ أول دفعة له.';
  }

  @override
  String get rewardsReferralNoReward => 'لا تمنح الإحالة مكافأة حالياً.';

  @override
  String get rewardsReferralApplyTitle => 'لدي رمز إحالة';

  @override
  String get rewardsReferralApplyField => 'رمز المُحيل';

  @override
  String get rewardsReferralApplyAction => 'تأكيد';

  @override
  String get rewardsReferralApplied => 'تم تسجيل المُحيل.';

  @override
  String get rewardsReferralAlready => 'لديك مُحيل بالفعل.';

  @override
  String get adminPromoTitle => 'الرموز الترويجية';

  @override
  String get adminPromoHint => 'خصومات عمولة تُمنح للعلامات التجارية';

  @override
  String get adminPromoNew => 'رمز جديد';

  @override
  String get adminPromoEdit => 'تعديل الرمز';

  @override
  String get adminPromoEmpty => 'لا توجد رموز ترويجية.';

  @override
  String get adminPromoSaved => 'تم حفظ الرمز.';

  @override
  String get adminPromoCode => 'الرمز';

  @override
  String get adminPromoCodeRule => 'أحرف أو أرقام أو شرطة (من 3 إلى 40).';

  @override
  String get adminPromoName => 'الاسم';

  @override
  String get adminPromoPercent => 'العمولة المطبّقة (%)';

  @override
  String get adminPromoDays => 'مدة الخصم (بالأيام)';

  @override
  String get adminPromoMax => 'الحد الأقصى للاستخدامات';

  @override
  String get adminPromoFrom => 'صالح ابتداءً من';

  @override
  String get adminPromoUntil => 'صالح حتى';

  @override
  String get adminPromoActive => 'نشط';

  @override
  String get adminPromoInactive => 'معطّل';

  @override
  String get adminPromoFrozenHint =>
      'تعديل الرمز لا يغيّر الخصومات الممنوحة سابقاً.';

  @override
  String adminPromoUsed(int count) {
    return '$count استخدامات';
  }

  @override
  String adminPromoUsedMax(int count, int max) {
    return '$count من $max استخدامات';
  }

  @override
  String adminPromoDuration(int days) {
    return 'خصم لمدة $days يوماً';
  }

  @override
  String get adminPromoSectionIdentity => 'الرمز';

  @override
  String get adminPromoSectionOffer => 'الخصم';

  @override
  String get adminPromoSectionLimits => 'الصلاحية والحد';

  @override
  String get adminPromoReferrals => 'الإحالات';

  @override
  String get adminReferralsTitle => 'الإحالات';

  @override
  String get adminReferralsEmpty => 'لا توجد إحالات.';

  @override
  String adminReferralLine(String referrer, String referred) {
    return '$referrer أحال $referred';
  }

  @override
  String get adminReferralRewarded => 'تمت المكافأة';

  @override
  String get adminReferralPending => 'قيد الانتظار';

  @override
  String get adminSettingReferralDays =>
      'الإحالة: مدة المكافأة بالأيام (0 = بلا مكافأة)';

  @override
  String get adminSettingReferralPercent =>
      'الإحالة: العمولة خلال المكافأة (%)';

  @override
  String get errorPromoCodeNotFound => 'هذا الرمز الترويجي غير موجود.';

  @override
  String get errorPromoCodeNotAvailable => 'هذا الرمز غير متاح حالياً.';

  @override
  String get errorPromoCodeUsed => 'لقد استخدمت هذا الرمز من قبل.';

  @override
  String get errorPromoCodeExhausted =>
      'بلغ هذا الرمز الحد الأقصى من الاستخدامات.';

  @override
  String get errorPromoCodeTaken => 'هذا الرمز موجود بالفعل.';

  @override
  String get errorPromoWindowInvalid =>
      'يجب أن يكون تاريخ النهاية بعد تاريخ البداية.';

  @override
  String get errorReferralCodeNotFound => 'رمز الإحالة هذا غير موجود.';

  @override
  String get errorReferralOwnCode => 'لا يمكنك استخدام رمزك الخاص.';

  @override
  String get errorReferralAlreadyApplied => 'لديك مُحيل بالفعل.';

  @override
  String get errorReferralTooLate => 'يجب إدخال رمز الإحالة قبل أول دفعة.';

  @override
  String rewardsPercentValue(String percent) {
    return '$percent٪';
  }

  @override
  String get adminUsersTitle => 'الحسابات';

  @override
  String get adminUsersHint => 'البحث عن حساب وتعليقه أو إعادة تفعيله';

  @override
  String get adminUsersSearch => 'بحث (البريد الإلكتروني، الاسم، الشركة)';

  @override
  String get adminUsersEmpty => 'لا يوجد حساب مطابق لهذا البحث.';

  @override
  String get adminUsersFilterAll => 'الكل';

  @override
  String get adminUserStatusActive => 'نشط';

  @override
  String get adminUserStatusSuspended => 'معلّق';

  @override
  String get adminUserStatusDeleted => 'محذوف';

  @override
  String get adminUserEmailVerified => 'البريد الإلكتروني مؤكَّد';

  @override
  String get adminUserEmailNotVerified => 'البريد الإلكتروني غير مؤكَّد';

  @override
  String adminUserLastLogin(String date) {
    return 'آخر تسجيل دخول: $date';
  }

  @override
  String get adminUserNeverLoggedIn => 'لم يسجّل الدخول قط';

  @override
  String get adminRoleSuper => 'مشرف عام';

  @override
  String get adminRoleSupport => 'الدعم';

  @override
  String get adminRoleFinance => 'المالية';

  @override
  String get adminRoleModeration => 'الإشراف';

  @override
  String get adminRoleSuperDesc =>
      'كل الصلاحيات: الإعدادات والفهرس وسجل التدقيق وإدارة المشرفين.';

  @override
  String get adminRoleSupportDesc =>
      'يطّلع على الحسابات ويردّ على طلبات الدعم ويحرّر المحتوى العام.';

  @override
  String get adminRoleFinanceDesc =>
      'المدفوعات والسحوبات والفواتير والاشتراكات ورموز الترويج والنزاعات.';

  @override
  String get adminRoleModerationDesc =>
      'يتحقق من المبدعين ويعالج البلاغات ويعلّق الحسابات ويتابع النزاعات.';

  @override
  String adminMoreRole(String role) {
    return 'دورك: $role';
  }

  @override
  String get adminUserDetailTitle => 'الحساب';

  @override
  String get adminUserFieldEmail => 'البريد الإلكتروني';

  @override
  String get adminUserFieldType => 'نوع الحساب';

  @override
  String get adminUserFieldName => 'الاسم';

  @override
  String get adminUserFieldPhone => 'الهاتف';

  @override
  String get adminUserFieldCreated => 'تاريخ التسجيل';

  @override
  String get adminUserFieldLastLogin => 'آخر تسجيل دخول';

  @override
  String get adminUserFieldVerification => 'التحقق من ملف المبدع';

  @override
  String get adminUserFieldRole => 'دور الإشراف';

  @override
  String get adminUserSuspend => 'تعليق';

  @override
  String get adminUserSuspendTitle => 'تعليق هذا الحساب؟';

  @override
  String get adminUserSuspendBody =>
      'يُنهى تسجيل دخول الشخص فورًا ولا يمكنه الدخول من جديد. تُحفظ بياناته والتزاماته الجارية، ويُسجَّل السبب في السجل وفي سجل التدقيق.';

  @override
  String get adminUserSuspendReason => 'السبب (إلزامي)';

  @override
  String get adminUserReactivate => 'إعادة التفعيل';

  @override
  String get adminUserReactivateTitle => 'إعادة تفعيل هذا الحساب؟';

  @override
  String get adminUserReactivateBody => 'سيتمكن الشخص من تسجيل الدخول من جديد.';

  @override
  String get adminUserReactivateReason => 'ملاحظة (اختيارية)';

  @override
  String get adminUserHistory => 'سجل تغيّرات الحالة';

  @override
  String get adminUserHistoryEmpty => 'لا توجد تغييرات في الحالة.';

  @override
  String adminUserHistoryLine(String from, String to) {
    return '$from ← $to';
  }

  @override
  String adminUserHistoryBy(String actor, String date) {
    return 'بواسطة $actor بتاريخ $date';
  }

  @override
  String get adminUserUpdated => 'تم تحديث الحساب.';

  @override
  String get adminUserChangeRole => 'تغيير الدور';

  @override
  String get adminUserChangeRoleTitle => 'دور الإشراف';

  @override
  String get adminUserOpenCreators => 'التحقق من المبدعين';

  @override
  String get adminTeamHint => 'إنشاء مشرفين وضبط صلاحياتهم';

  @override
  String get adminTeamEmpty => 'لا يوجد مشرفون.';

  @override
  String get adminTeamNew => 'مشرف جديد';

  @override
  String get adminTeamSectionAccess => 'الصلاحيات';

  @override
  String get adminTeamPasswordHint =>
      'كلمة مرور مؤقتة تُسلَّم بطريقة آمنة، ويمكن للشخص تغييرها لاحقًا.';

  @override
  String adminBatchSelected(int count) {
    return 'المحدَّد: $count';
  }

  @override
  String get adminBatchSelectAll => 'تحديد الكل';

  @override
  String get adminBatchClear => 'إلغاء التحديد';

  @override
  String adminBatchSelectOne(String name) {
    return 'تحديد $name';
  }

  @override
  String get adminBatchApprove => 'قبول المحدَّد';

  @override
  String get adminBatchReject => 'رفض المحدَّد';

  @override
  String adminBatchApproveTitle(int count) {
    return 'قبول $count من المبدعين؟';
  }

  @override
  String adminBatchRejectTitle(int count) {
    return 'رفض $count من المبدعين؟';
  }

  @override
  String get adminBatchBody =>
      'يُعالَج كل ملف على حدة: رفض الخادم لأحدها لا يمنع البقية. تُسجَّل القرارات في سجل التدقيق.';

  @override
  String get adminBatchResultTitle => 'نتيجة الدفعة';

  @override
  String adminBatchResultSummary(int ok, int failed) {
    return 'تمت معالجة $ok، وفشلت $failed';
  }

  @override
  String adminBatchResultFailureLine(String name, String reason) {
    return '$name: $reason';
  }

  @override
  String get errorAdminScopeForbidden => 'دورك كمشرف لا يشمل هذا القسم.';

  @override
  String get errorAdminTargetForbidden =>
      'المشرف العام وحده يمكنه إدارة مشرف آخر.';

  @override
  String get errorCannotSuspendSelf => 'لا يمكنك تعليق حسابك أنت.';

  @override
  String get errorCannotChangeOwnRole => 'لا يمكنك تغيير دورك أنت.';

  @override
  String get errorNotAnAdministrator => 'حسابات المشرفين وحدها لها دور إشراف.';

  @override
  String get errorLastSuperAdmin => 'يجب أن يبقى مشرف عام نشط واحد على الأقل.';

  @override
  String get errorUserAlreadySuspended => 'هذا الحساب معلّق بالفعل.';

  @override
  String get errorUserNotSuspended => 'هذا الحساب غير معلّق.';

  @override
  String get errorUserDeleted => 'هذا الحساب محذوف ولا يمكن تعديله.';

  @override
  String get errorUserNotActive => 'يجب أن يكون الحساب نشطًا.';

  @override
  String get adminCatalogTypesTitle => 'أنواع الإنتاج';

  @override
  String get adminCatalogTypesHint =>
      'إنشاء الأنواع المعروضة على العلامات التجارية أو تعديلها أو تعطيلها';

  @override
  String get adminCatalogSizesTitle => 'أحجام الحملات';

  @override
  String get adminCatalogSizesHint =>
      'الميزانيات والأحجام والفرق الأولية للأحجام S وM وL';

  @override
  String get adminCatalogCodeNote =>
      'المهن والفئات ومستويات الميزانية والأحجام S وM وL ثابتة في التطبيق: إضافة أي منها تتطلب تحديث الشيفرة وقاعدة البيانات.';

  @override
  String get adminCatalogRatesSection => 'نطاقات الأسعار';

  @override
  String get adminTypeNew => 'نوع جديد';

  @override
  String get adminTypeEdit => 'تعديل النوع';

  @override
  String get adminTypeEmpty => 'لا توجد أنواع إنتاج.';

  @override
  String get adminTypeName => 'الاسم';

  @override
  String get adminTypeCategory => 'الفئة';

  @override
  String get adminTypeComplexity => 'التعقيد';

  @override
  String get adminTypeDescription => 'الوصف';

  @override
  String get adminTypeActive => 'معروض على العلامات التجارية';

  @override
  String get adminTypeInactive => 'معطَّل';

  @override
  String get adminTypeCampaign => 'حملة';

  @override
  String get adminTypeSectionIdentity => 'الهوية';

  @override
  String get adminTypeSectionBooking => 'أنماط الحجز';

  @override
  String get adminTypeBookingHint =>
      'يُحجز إنتاج الحملات عبر الاقتراحات (وليس بتكوين الفريق بحرية).';

  @override
  String get adminTypeSectionRoles => 'الفريق الافتراضي';

  @override
  String get adminTypeRoleRequired => 'إلزامي';

  @override
  String get adminTypeRoleQuantity => 'الكمية';

  @override
  String get adminTypeAddRole => 'إضافة مهنة';

  @override
  String get adminTypeRemoveRole => 'إزالة هذه المهنة';

  @override
  String get adminTypeRolesNeedRequired =>
      'يجب أن تكون مهنة واحدة على الأقل إلزامية.';

  @override
  String get adminTypeModesNeeded => 'اختر نمط حجز واحدًا على الأقل.';

  @override
  String get adminTypeRolesNeeded => 'أضف مهنة واحدة على الأقل.';

  @override
  String get adminTypeSaved => 'تم حفظ النوع.';

  @override
  String adminTypeSummary(int modes, int roles) {
    return '$modes أنماط، $roles مهن';
  }

  @override
  String adminSizeLine(String size) {
    return 'الحجم $size';
  }

  @override
  String adminSizeEdit(String size) {
    return 'تعديل الحجم $size';
  }

  @override
  String adminSizePhotos(int min, int max) {
    return 'الصور: من $min إلى $max';
  }

  @override
  String adminSizeVideos(int min, int max) {
    return 'الفيديوهات: من $min إلى $max';
  }

  @override
  String get adminSizeSectionBudget => 'الميزانية';

  @override
  String get adminSizeSectionVolumes => 'المخرجات';

  @override
  String get adminSizeSectionTeam => 'الفريق الأولي';

  @override
  String get adminSizeMinBudget => 'الحد الأدنى للميزانية';

  @override
  String get adminSizeMaxBudget => 'الحد الأقصى للميزانية';

  @override
  String get adminSizeMinPhotos => 'الحد الأدنى للصور';

  @override
  String get adminSizeMaxPhotos => 'الحد الأقصى للصور';

  @override
  String get adminSizeMinVideos => 'الحد الأدنى للفيديوهات';

  @override
  String get adminSizeMaxVideos => 'الحد الأقصى للفيديوهات';

  @override
  String get adminSizeCurrency => 'العملة';

  @override
  String get adminSizeSaved => 'تم حفظ الحجم.';

  @override
  String get adminSizeInvalid => 'لا يمكن أن يتجاوز الحد الأدنى الحد الأقصى.';

  @override
  String get adminSettingsCurrent => 'القيم الحالية';

  @override
  String get adminSettingsCurrentHint => 'المس إعدادًا لتعديله.';

  @override
  String get adminSettingsEmpty => 'لا توجد إعدادات.';

  @override
  String get errorProductionTypeNameTaken =>
      'يوجد نوع إنتاج بهذا الاسم بالفعل.';

  @override
  String get errorProductionTypeCampaignFixed =>
      'لا يمكن لنوع أن يصبح حملة ولا أن يتوقف عن كونه حملة.';

  @override
  String get errorProductionTypeCampaignMode =>
      'يُحجز إنتاج الحملات عبر الاقتراحات وليس بتكوين الفريق بحرية.';

  @override
  String get errorProductionTypeNeedsRequiredRole =>
      'يجب أن تكون مهنة واحدة على الأقل إلزامية.';

  @override
  String get errorDuplicateRole => 'تظهر مهنة مرتين.';

  @override
  String get errorCampaignSizeRangeInvalid =>
      'لا يمكن أن يتجاوز الحد الأدنى الحد الأقصى.';

  @override
  String get errorCampaignSizeOverlap =>
      'نطاق الميزانية هذا يتداخل مع حجم حملة آخر.';

  @override
  String get perfTitle => 'الأداء';

  @override
  String get perfBrandIntro =>
      'إنفاقك وتقييماتك وحملات المحتوى لديك جنبًا إلى جنب. كل الأرقام تأتي من الخادم.';

  @override
  String get perfCreatorIntro =>
      'مهامك وأرباحك الصافية ونتائج محتواك. كل الأرقام تأتي من الخادم.';

  @override
  String get perfOverview => 'نظرة عامة';

  @override
  String get perfBookings => 'الحجوزات';

  @override
  String get perfBookingsActive => 'قيد التنفيذ';

  @override
  String get perfBookingsCompleted => 'مكتملة';

  @override
  String get perfBookingsCancelled => 'ملغاة';

  @override
  String get perfBookingsDisputed => 'قيد النزاع';

  @override
  String get perfSpend => 'المبالغ الملتزم بها';

  @override
  String get perfSpendHint =>
      'المدفوعات المستلمة (الحجوزات والحملات) باستثناء المبالغ المستردة.';

  @override
  String get perfNet => 'الصافي المدفوع';

  @override
  String get perfNetHint => 'بعد العمولة والاقتطاع من المصدر.';

  @override
  String get perfRating => 'متوسط التقييم';

  @override
  String perfRatingCount(int count) {
    return 'التقييمات المستلمة: $count';
  }

  @override
  String get perfNoRating => 'لا توجد تقييمات بعد';

  @override
  String get perfMonthly => 'آخر 12 شهرًا';

  @override
  String get perfMonthlyEmpty => 'لا يوجد نشاط خلال آخر 12 شهرًا.';

  @override
  String perfMonthCount(int count) {
    return '$count عملية';
  }

  @override
  String get perfCampaigns => 'مقارنة حملات المحتوى';

  @override
  String get perfCampaignsEmpty => 'لا توجد حملات محتوى بعد.';

  @override
  String get perfCampaignsHint =>
      'الأحدث أولًا. العائد وتكلفة الألف ظهور والتفاعل هي نفسها في شاشة إحصاءات كل حملة.';

  @override
  String get perfAverageRoi => 'متوسط العائد المقاس';

  @override
  String get perfUgcCampaigns => 'حملات المحتوى';

  @override
  String get perfViews => 'المشاهدات';

  @override
  String get perfEngagement => 'التفاعل';

  @override
  String get perfCpm => 'تكلفة الألف ظهور';

  @override
  String get perfRoi => 'العائد المقدّر';

  @override
  String get perfMeasuredSpend => 'الإنفاق المقاس';

  @override
  String get perfBudget => 'الميزانية';

  @override
  String perfReporting(int reporting, int total) {
    return 'المحتوى المقاس: $reporting من $total';
  }

  @override
  String get perfNotMeasured => 'لا توجد قياسات بعد';

  @override
  String get perfUgcDone => 'حملات تم تسليمها';

  @override
  String get perfUgcViews => 'مشاهدات محتواي';

  @override
  String get perfUgcEngagement => 'متوسط التفاعل';

  @override
  String get perfCreatorContent => 'نتائج محتواي';

  @override
  String get bhTodoTitle => 'المطلوب اليوم';

  @override
  String get bhTodoDone => 'لا شيء ينتظر قرارك. عمل رائع!';

  @override
  String bhTodoDeliveries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تسليم بانتظار المراجعة',
      many: '$count تسليمًا بانتظار المراجعة',
      few: '$count تسليمات بانتظار المراجعة',
      two: 'تسليمان بانتظار المراجعة',
      one: 'تسليم واحد بانتظار المراجعة',
    );
    return '$_temp0';
  }

  @override
  String bhTodoContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محتوى حملة للمراجعة',
      many: '$count محتوى حملة للمراجعة',
      few: '$count محتويات حملات للمراجعة',
      two: 'محتويان للحملات للمراجعة',
      one: 'محتوى حملة واحد للمراجعة',
    );
    return '$_temp0';
  }

  @override
  String bhTodoApplications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلب ترشح للفحص',
      many: '$count طلب ترشح للفحص',
      few: '$count طلبات ترشح للفحص',
      two: 'طلبا ترشح للفحص',
      one: 'طلب ترشح واحد للفحص',
    );
    return '$_temp0';
  }

  @override
  String bhTodoQuotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عرض سعر بانتظار قرارك',
      many: '$count عرض سعر بانتظار قرارك',
      few: '$count عروض أسعار بانتظار قرارك',
      two: 'عرضا سعر بانتظار قرارك',
      one: 'عرض سعر واحد بانتظار قرارك',
    );
    return '$_temp0';
  }

  @override
  String bhTodoToPay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حجز للدفع',
      many: '$count حجزًا للدفع',
      few: '$count حجوزات للدفع',
      two: 'حجزان للدفع',
      one: 'حجز واحد للدفع',
    );
    return '$_temp0';
  }

  @override
  String bhTodoContracts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عقد للتوقيع',
      many: '$count عقدًا للتوقيع',
      few: '$count عقود للتوقيع',
      two: 'عقدان للتوقيع',
      one: 'عقد واحد للتوقيع',
    );
    return '$_temp0';
  }

  @override
  String bhTodoMeetings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اجتماع خلال 24 ساعة',
      many: '$count اجتماعًا خلال 24 ساعة',
      few: '$count اجتماعات خلال 24 ساعة',
      two: 'اجتماعان خلال 24 ساعة',
      one: 'اجتماع واحد خلال 24 ساعة',
    );
    return '$_temp0';
  }

  @override
  String get bhNextTitle => 'الموعد القادم';

  @override
  String get bhNextMeeting => 'اجتماع';

  @override
  String get bhNextMilestone => 'مرحلة';

  @override
  String get bhNextTask => 'مهمة';

  @override
  String get bhNextShoot => 'تصوير';

  @override
  String get bhNextToday => 'اليوم';

  @override
  String get bhNextTomorrow => 'غدًا';

  @override
  String bhNextInDays(int count) {
    return 'خلال $count أيام';
  }

  @override
  String bhNextInHours(int count) {
    return 'خلال $count ساعة';
  }

  @override
  String get bhNextNow => 'الآن';

  @override
  String get bhFiguresTitle => 'نشاطك';

  @override
  String get bhFiguresInProgress => 'الإنتاجات الجارية';

  @override
  String get bhFiguresSpent => 'الأموال الملتزم بها';

  @override
  String get bhFiguresRating => 'متوسط التقييم';

  @override
  String get bhFiguresNoRating => 'لا تقييم بعد';

  @override
  String get bhRecoTitle => 'مبدعون مقترحون لك';

  @override
  String get bhRecoFavorite => 'إضافة إلى المفضلة';

  @override
  String get bhRecoUnfavorite => 'إزالة من المفضلة';

  @override
  String get bhResumeTitle => 'تابع من حيث توقفت';

  @override
  String get bhResumeDraft => 'موجز قيد الإعداد';

  @override
  String get bhResumeProfiles => 'آخر الملفات التي زرتها';

  @override
  String get bhQuickHint => 'يفتح موجزًا مع اختيار النوع المناسب مسبقًا.';

  @override
  String get bhLiveTitle => 'الحملة الجارية';

  @override
  String bhLiveProgress(int delivered, int expected) {
    return '$delivered من $expected محتوى تم تسليمه';
  }

  @override
  String get bhLiveViews => 'إجمالي المشاهدات';

  @override
  String get bhLiveRoi => 'العائد المقاس';

  @override
  String get bhLiveNoMeasure => 'لا قياس بعد';

  @override
  String bhLiveBudget(int percent) {
    return '$percent% من الميزانية ملتزم بها';
  }

  @override
  String bhLiveBudgetAlert(int percent) {
    return 'تنبيه: $percent% من الميزانية ملتزم بها بالفعل.';
  }

  @override
  String get bhBestTitle => 'أفضل محتوى حاليًا';

  @override
  String bhBestBy(String name) {
    return 'بواسطة $name';
  }

  @override
  String bhBestViews(String views) {
    return '$views مشاهدة';
  }

  @override
  String get bhEscrowTitle => 'أموالك محفوظة في الضمان';

  @override
  String bhEscrowBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'محمية في $count دفعة: لا يُدفع للمبدعين إلا بعد موافقتك.',
      many: 'محمية في $count دفعة: لا يُدفع للمبدعين إلا بعد موافقتك.',
      few: 'محمية في $count دفعات: لا يُدفع للمبدعين إلا بعد موافقتك.',
      two: 'محمية في دفعتين: لا يُدفع للمبدعين إلا بعد موافقتك.',
      one: 'محمية في دفعة واحدة: لا يُدفع للمبدعين إلا بعد موافقتك.',
    );
    return '$_temp0';
  }

  @override
  String get bhOfferTitle => 'العرض الحالي';

  @override
  String bhOfferPlan(String name) {
    return 'باقة $name';
  }

  @override
  String get bhOfferNoPlan => 'لا توجد باقة مفعلة';

  @override
  String get bhOfferHint =>
      'يمكن لباقة أو رمز ترويجي أو الإحالة أن يخفض عمولتك.';

  @override
  String get chEarningsTitle => 'أرباحي';

  @override
  String get chEarningsMonth => 'صافي أرباح الشهر';

  @override
  String get chEarningsWallet => 'رصيد المحفظة';

  @override
  String get chEarningsEscrow => 'في الضمان، بانتظار الإفراج';

  @override
  String get chEarningsEscrowHint => 'يُفرج عنه بعد موافقة العلامة.';

  @override
  String get chEarningsChart => 'آخر 6 أشهر';

  @override
  String get chEarningsNone => 'لا أرباح بعد. ستظهر أولى أرباحك هنا.';

  @override
  String chEarningsBar(String month, String amount) {
    return '$month: $amount';
  }

  @override
  String get chTasksTitle => 'للمعالجة';

  @override
  String get chTasksDone => 'لا شيء عاجل حاليًا.';

  @override
  String get chDueToday => 'التسليم اليوم';

  @override
  String get chDueTomorrow => 'التسليم غدًا';

  @override
  String chDueIn(int count) {
    return 'التسليم خلال $count يوم';
  }

  @override
  String chOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متأخر بـ $count يوم',
      many: 'متأخر بـ $count يومًا',
      few: 'متأخر بـ $count أيام',
      two: 'متأخر بيومين',
      one: 'متأخر بيوم واحد',
    );
    return '$_temp0';
  }

  @override
  String chRespondBy(String when) {
    return 'ردّ قبل $when';
  }

  @override
  String get chJobsTitle => 'مهام تناسب مهنتك';

  @override
  String chJobDeadline(String date) {
    return 'قبل $date';
  }

  @override
  String get chJobNoDeadline => 'بلا موعد نهائي';

  @override
  String get chProfileTitle => 'سمعتك';

  @override
  String chProfileComplete(int percent) {
    return 'اكتمال الملف $percent%';
  }

  @override
  String get chProfileFinish => 'إكمال ملفي';

  @override
  String chProfileSuccess(int percent) {
    return 'نسبة النجاح: $percent%';
  }

  @override
  String chProfileResponse(int hours) {
    return 'يردّ خلال $hours ساعة في المتوسط';
  }

  @override
  String get chProfileNoStats => 'ستظهر إحصاءاتك بعد مهامك الأولى.';

  @override
  String chViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اطلعت $count علامة على ملفك هذا الأسبوع',
      many: 'اطلعت $count علامة على ملفك هذا الأسبوع',
      few: 'اطلعت $count علامات على ملفك هذا الأسبوع',
      two: 'اطلعت علامتان على ملفك هذا الأسبوع',
      one: 'اطلعت علامة واحدة على ملفك هذا الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String get chLastReview => 'آخر تقييم وصلك';

  @override
  String get chPortfolioTitle => 'معرض أعمالك';

  @override
  String get chPortfolioAdd => 'إضافة مشروع';

  @override
  String get chPortfolioEmpty => 'اعرض عملك على العلامات: أضف أول مشروع لك.';

  @override
  String get chAgendaTitle => 'أسبوعك';

  @override
  String get chAgendaNext => 'الاجتماع القادم';

  @override
  String chAgendaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حدث هذا الأسبوع',
      many: '$count حدثًا هذا الأسبوع',
      few: '$count أحداث هذا الأسبوع',
      two: 'حدثان هذا الأسبوع',
      one: 'حدث واحد هذا الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String get chAgendaEmpty => 'لا شيء مخطط له هذا الأسبوع.';

  @override
  String get chAdviceTitle => 'نصيحة اليوم';

  @override
  String get chTimelineTitle => 'رحلتك';

  @override
  String get chStepRegistered => 'تم التسجيل';

  @override
  String get chStepProfile => 'الملف الشخصي';

  @override
  String get chStepReview => 'مراجعة الفريق';

  @override
  String get chStepMissions => 'المهام الأولى';

  @override
  String get chStepDone => 'اكتملت المرحلة';

  @override
  String get chStepCurrent => 'المرحلة الحالية';

  @override
  String get chStepTodo => 'قادمة';

  @override
  String chEstimate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مدة المراجعة المعتادة: حوالي $count يوم',
      many: 'مدة المراجعة المعتادة: حوالي $count يومًا',
      few: 'مدة المراجعة المعتادة: حوالي $count أيام',
      two: 'مدة المراجعة المعتادة: حوالي يومين',
      one: 'مدة المراجعة المعتادة: حوالي يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get ahAlertsTitle => 'للمتابعة';

  @override
  String get ahAlertsAllClear => 'لا تنبيهات حاليًا.';

  @override
  String get ahAlertWithdrawals => 'سحوبات بانتظار المعالجة';

  @override
  String get ahAlertDisputes => 'نزاعات مفتوحة منذ أكثر من 48 ساعة';

  @override
  String get ahAlertScanStuck => 'ملفات بانتظار الفحص منذ أكثر من 10 دقائق';

  @override
  String get ahAlertScanError => 'ملفات بها خطأ في الفحص';

  @override
  String get ahAlertLedger => 'مدفوعات بدفتر أستاذ غير متوازن';

  @override
  String get ahFinanceTitle => 'المالية';

  @override
  String get ahFinanceEscrow => 'في الضمان';

  @override
  String get ahFinanceWithdrawals => 'سحوبات للدفع';

  @override
  String get ahFinanceWithdrawalsTotal => 'المجموع المطلوب تحويله';

  @override
  String get ahFinanceDocuments => 'مستندات صادرة هذا الشهر';

  @override
  String get ahDocInvoices => 'فواتير العمولة';

  @override
  String get ahDocStatements => 'كشوف الدفع';

  @override
  String get ahDocCertificates => 'شهادات الاقتطاع';

  @override
  String get ahFinanceRefunds => 'المبالغ المستردة (30 يومًا)';

  @override
  String ahFinanceRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count استرداد',
      many: '$count استردادًا',
      few: '$count استردادات',
      two: 'استردادان',
      one: 'استرداد واحد',
      zero: 'لا استردادات',
    );
    return '$_temp0';
  }

  @override
  String get ahReconTitle => 'المطابقة';

  @override
  String get ahReconIntro =>
      'فحوصات داخلية لدفتر الأستاذ والضمان والسحوبات. لا تقارن المنصة بمزوّد الدفع.';

  @override
  String get ahReconOk => 'كل شيء متطابق';

  @override
  String get ahReconIssue => 'يحتاج إلى تدقيق';

  @override
  String get ahCheckLedger => 'دفتر الأستاذ متوازن لكل دفعة';

  @override
  String get ahCheckEscrow => 'ضمان دفتر الأستاذ = الحصص المعلّقة';

  @override
  String get ahCheckWithdrawals => 'كل سحب حجز مبلغه من المحفظة';

  @override
  String ahCheckCount(int count) {
    return '$count غير متطابق';
  }

  @override
  String ahCheckGap(String amount) {
    return 'الفرق: $amount';
  }

  @override
  String get ahModerationTitle => 'الإشراف';

  @override
  String get ahModPending => 'مبدعون بانتظار المراجعة';

  @override
  String get ahModBatch => 'التحقق دفعة واحدة';

  @override
  String get ahModReports => 'بلاغات مفتوحة';

  @override
  String get ahModSuspended => 'حسابات معلّقة (7 أيام)';

  @override
  String get ahModDisputes => 'نزاعات مفتوحة';

  @override
  String get ahSupportTitle => 'الدعم';

  @override
  String get ahSupWaiting => 'تذاكر بلا رد';

  @override
  String get ahSupMediations => 'وساطات مفتوحة';

  @override
  String get ahSupAverage => 'متوسط الرد الأول';

  @override
  String ahSupAverageValue(String hours) {
    return '$hours س';
  }

  @override
  String ahSupSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'على $count تذكرة خلال آخر 30 يومًا',
      many: 'على $count تذكرة خلال آخر 30 يومًا',
      few: 'على $count تذاكر خلال آخر 30 يومًا',
      two: 'على تذكرتين خلال آخر 30 يومًا',
      one: 'على تذكرة واحدة خلال آخر 30 يومًا',
    );
    return '$_temp0';
  }

  @override
  String get ahSupNone => 'لا ردود لقياسها بعد.';

  @override
  String get ahGrowthTitle => 'النمو (30 يومًا)';

  @override
  String get ahGrowthSignups => 'التسجيلات';

  @override
  String ahGrowthSignupsTotals(int brands, int creators) {
    return '$brands علامة · $creators مبدع';
  }

  @override
  String ahGrowthVolume(String currency) {
    return 'حجم المدفوعات ($currency)';
  }

  @override
  String ahGrowthPeak(String amount) {
    return 'الذروة: $amount';
  }

  @override
  String ahGrowthToday(String amount) {
    return 'اليوم: $amount';
  }

  @override
  String get ahGrowthNoVolume => 'لا مدفوعات محصّلة خلال 30 يومًا.';

  @override
  String get ahTopBrands => 'أفضل العلامات';

  @override
  String get ahTopCreators => 'أفضل المبدعين';

  @override
  String ahTopBrandRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة',
      many: '$count دفعة',
      few: '$count دفعات',
      two: 'دفعتان',
      one: 'دفعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String ahTopCreatorRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حصة مُفرج عنها',
      many: '$count حصة مُفرج عنها',
      few: '$count حصص مُفرج عنها',
      two: 'حصتان مُفرج عنهما',
      one: 'حصة واحدة مُفرج عنها',
    );
    return '$_temp0';
  }

  @override
  String get ahTopEmpty => 'لا نشاط خلال آخر 30 يومًا.';

  @override
  String get ldHeroTitle => 'اعثر على المبدع المناسب في 24 ساعة';

  @override
  String get ldHeroSubtitle =>
      'مصوّرون وصانعو فيديو ومبدعو محتوى ومستشارون موثّقون. يبقى دفعك في الضمان حتى يتم قبول التسليم.';

  @override
  String get ldImBrand => 'أنا علامة تجارية';

  @override
  String get ldImCreator => 'أنا مبدع';

  @override
  String get ldTrustTitle => 'الثقة بالأرقام';

  @override
  String ldTrustCreators(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مبدع موثّق',
      many: 'مبدعًا موثّقًا',
      few: 'مبدعين موثّقين',
      two: 'مبدعان موثّقان',
      one: 'مبدع موثّق',
    );
    return '$_temp0';
  }

  @override
  String ldTrustProjects(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مشروع مُسلَّم',
      many: 'مشروعًا مُسلَّمًا',
      few: 'مشاريع مُسلَّمة',
      two: 'مشروعان مُسلَّمان',
      one: 'مشروع مُسلَّم',
    );
    return '$_temp0';
  }

  @override
  String get ldTrustFunds => 'مرّت عبر الضمان';

  @override
  String get ldStep1Title => 'صِف احتياجك';

  @override
  String get ldStep1Body =>
      'نوع الإنتاج والميزانية والتواريخ: بضعة أسئلة، ثم تُقترح عليك مبدعون مناسبون فور الإرسال.';

  @override
  String get ldStep2Title => 'اختر فريقك';

  @override
  String get ldStep2Body =>
      'قارن الأعمال والأسعار والتقييمات، ثم احجز المبدعين الذين يناسبونك.';

  @override
  String get ldStep3Title => 'ادفع بأمان واستلم ملفاتك';

  @override
  String get ldStep3Body =>
      'يبقى مالك في الضمان ولا يُحوَّل إلى المبدع إلا بعد قبول التسليم.';

  @override
  String get ldTestimonialsTitle => 'يثقون بنا';

  @override
  String get ldKindBrand => 'علامة تجارية';

  @override
  String get ldKindCreator => 'مبدع';

  @override
  String get ldFaqAll => 'كل المساعدة';

  @override
  String get ldFinalTitle => 'هل أنت مستعد لإطلاق مشروعك الأول؟';

  @override
  String get ldFinalBody => 'أنشئ حسابًا مجانًا: لا تدفع إلا عند الحجز.';

  @override
  String get ldAdminTitle => 'الشهادات';

  @override
  String get ldAdminHint => 'اقتباسات وصور الصفحة الرئيسية العامة';

  @override
  String get ldAdminNew => 'شهادة جديدة';

  @override
  String get ldAdminEdit => 'تعديل الشهادة';

  @override
  String get ldAdminEmpty => 'لا توجد شهادات. أضف واحدة بموافقة صاحبها.';

  @override
  String get ldAdminDeleteTitle => 'حذف هذه الشهادة؟';

  @override
  String get ldAdminDeleteBody => 'ستختفي من الصفحة الرئيسية العامة.';

  @override
  String get ldAdminSaved => 'تم حفظ الشهادة.';

  @override
  String get ldAdminSectionPerson => 'الشخص';

  @override
  String get ldAdminSectionQuote => 'الاقتباس';

  @override
  String get ldAdminKind => 'من يشهد';

  @override
  String get ldAdminAuthor => 'الاسم المعروض';

  @override
  String get ldAdminLabel => 'الوظيفة أو الشركة (اختياري)';

  @override
  String get ldAdminQuote => 'الاقتباس';

  @override
  String get ldAdminPhoto => 'رابط الصورة (اختياري)';

  @override
  String get ldAdminPhotoHelp =>
      'رابط https لصورة يحق لك استخدامها. لا يتم رفع أي ملف.';

  @override
  String get ldAdminPhotoInvalid => 'يجب أن يبدأ الرابط بـ https://';

  @override
  String get ldAdminConsent => 'لدي موافقة الشخص على نشر اقتباسه وصورته';

  @override
  String get ldAdminConsentHelp => 'إلزامي للنشر.';

  @override
  String get ldAdminPublished => 'منشورة في الصفحة الرئيسية';

  @override
  String get ldAdminNoConsent => 'بلا موافقة';

  @override
  String get errTestimonialConsent => 'أكّد موافقة الشخص قبل نشر هذه الشهادة.';

  @override
  String get errTestimonialPhoto => 'يجب أن تكون الصورة رابط https.';
}
