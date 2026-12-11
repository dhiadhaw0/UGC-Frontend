# Relecture des textes arabes — argent, litiges et agences

À faire relire par une personne qui parle l'arabe tunisien (vocabulaire du quotidien, ton, termes bancaires). Les textes ont été écrits en arabe standard moderne.

**Comment relire** : lire la colonne arabe en regard du français, corriger directement dans `lib/l10n/app_ar.arb` (clé en première colonne) ou noter la correction dans la dernière colonne. `{x}` = valeur insérée par l'application : ne pas la traduire ni la déplacer sans raison.

**Points d'attention** : séquestre (fonds gardés jusqu'à la livraison), litige, commission de la plateforme, versement/virement, dinar et millimes, « agence » (société) ou « équipe ».

| Clé | Français | Arabe actuel | Correction proposée |
|---|---|---|---|
| `homeCreatorBody` | Vos invitations, missions et paiements apparaîtront ici. | ستظهر هنا دعواتك ومهامك ومدفوعاتك. | |
| `fieldDefaultBudget` | Budget par défaut | الميزانية الافتراضية | |
| `fieldCurrency` | Devise (TND ou EUR) | العملة (TND أو EUR) | |
| `fieldBudgetTier` | Palier de tarifs | فئة الأسعار | |
| `fieldRateMin` | Tarif minimum | الحد الأدنى للسعر | |
| `fieldRateMax` | Tarif maximum | الحد الأقصى للسعر | |
| `fieldCurrencyInvalid` | Devises acceptées : TND ou EUR. | العملات المقبولة: TND أو EUR. | |
| `creatorProfileRates` | Tarifs | الأسعار | |
| `creatorProfileNoRates` | Tarifs non renseignés | الأسعار غير محددة | |
| `catalogTabRates` | Tarifs | الأسعار | |
| `catalogSizeBudget` | Budget : {range} | الميزانية: {range} | |
| `catalogRateRanges` | Fourchettes de tarifs par métier | نطاقات الأسعار حسب المهنة | |
| `catalogRateHint` | Tarifs indicatifs selon le palier choisi. | أسعار إرشادية حسب الفئة المختارة. | |
| `creatorsFilterTier` | Palier de tarifs | فئة الأسعار | |
| `creatorsFilterRateMin` | Tarif min. | الحد الأدنى للسعر | |
| `creatorsFilterRateMax` | Tarif max. | الحد الأقصى للسعر | |
| `creatorsSortRateAscending` | Tarif croissant | السعر تصاعديًا | |
| `creatorsSortRateDescending` | Tarif décroissant | السعر تنازليًا | |
| `briefBudgetTitle` | Quel budget ? | ما الميزانية؟ | |
| `briefBudgetHint` | Le budget total pour toute l'équipe. Le palier guide le choix des créateurs. | الميزانية الإجمالية للفريق كله. تساعد الفئة في اختيار المبدعين. | |
| `briefBudgetTier` | Palier de tarifs | فئة الأسعار | |
| `fieldBudgetAmount` | Budget total | الميزانية الإجمالية | |
| `briefRecapBudget` | Budget | الميزانية | |
| `briefViolationBudgetTooLow` | Budget trop bas pour ce type de production et ce palier. Augmentez-le ou choisissez un palier plus économique. | الميزانية منخفضة جدًا لهذا النوع من الإنتاج وهذه الفئة. ارفعها أو اختر فئة أكثر اقتصادًا. | |
| `briefViolationBudgetTooHigh` | Budget trop élevé pour cette taille de campagne : choisissez une taille supérieure. | الميزانية مرتفعة جدًا لهذا الحجم من الحملات: اختر حجمًا أكبر. | |
| `errorCreatorNotPayable` | Un créateur de cette équipe n'a pas terminé la configuration de ses paiements : il ne peut pas être invité. | لم يُكمل أحد مبدعي هذا الفريق إعداد مدفوعاته: لا يمكن دعوته. | |
| `proposalsBudget` | Votre budget : {budget} | ميزانيتك: {budget} | |
| `proposalsEmptyTitle` | Aucune équipe ne tient dans votre budget et vos dates | لا يوجد فريق يناسب ميزانيتك وتواريخك | |
| `proposalsEmptyHint` | Pas assez de créateurs validés, disponibles et prêts à être payés pour ce brief. Créez un brief avec un budget ou des dates plus larges. | لا يوجد عدد كافٍ من المبدعين المعتمدين والمتاحين والجاهزين للدفع لهذا الطلب. أنشئ طلبًا بميزانية أو تواريخ أوسع. | |
| `proposalTotal` | Prix total | السعر الإجمالي | |
| `proposalConfirmBody` | Les créateurs seront invités et pourront accepter ou refuser. Aucun paiement n'est demandé maintenant : il s'ouvre quand tous ont accepté. | سيتم دعوة المبدعين ويمكنهم القبول أو الرفض. لا يُطلب أي دفع الآن: يُفتح الدفع عندما يقبل الجميع. | |
| `proposalConfirmTotal` | Prix total : {total} | السعر الإجمالي: {total} | |
| `buildBudget` | Budget | الميزانية | |
| `buildRemaining` | Reste du budget | المتبقي من الميزانية | |
| `buildWithin` | Dans le budget | ضمن الميزانية | |
| `buildOver` | Budget dépassé | تجاوز الميزانية | |
| `bookingStatusDisputed` | En litige | قيد النزاع | |
| `bookingNoteAllAccepted` | Tous les créateurs ont accepté. Vous pouvez maintenant payer : les fonds restent en séquestre jusqu'à la validation de la livraison. | قبل جميع المبدعين. يمكنك الآن الدفع: تبقى الأموال في حساب الضمان حتى اعتماد التسليم. | |
| `bookingNoteDisputed` | Un litige est en cours sur cette réservation. | هناك نزاع جارٍ على هذا الحجز. | |
| `payTitle` | Paiement sécurisé | دفع آمن | |
| `payEscrowExplain` | Votre paiement est placé en séquestre : les créateurs ne sont payés qu'après validation de la livraison. | يوضع دفعك في حساب الضمان: لا يُدفع للمبدعين إلا بعد اعتماد التسليم. | |
| `payAction` | Payer {total} | ادفع {total} | |
| `payActionNoAmount` | Payer en séquestre | الدفع إلى حساب الضمان | |
| `payResume` | Reprendre le paiement | استئناف الدفع | |
| `payRecheck` | Vérifier le paiement | التحقق من الدفع | |
| `payConfirming` | Paiement en cours de confirmation… | جارٍ تأكيد الدفع… | |
| `payCanceled` | Paiement annulé. Aucun montant n'a été débité. | تم إلغاء الدفع. لم يُخصم أي مبلغ. | |
| `payFailed` | Le paiement a échoué. Vous pouvez réessayer. | فشل الدفع. يمكنك إعادة المحاولة. | |
| `payUnsupported` | Le paiement n'est pas disponible sur le web. Payez depuis l'application mobile. | الدفع غير متاح على الويب. ادفع من تطبيق الهاتف. | |
| `payConfirmTitle` | Confirmer le paiement | تأكيد الدفع | |
| `payConfirmBody` | Les fonds sont conservés en séquestre et libérés aux créateurs après la validation de la livraison. | تُحفظ الأموال في حساب الضمان وتُحرَّر للمبدعين بعد اعتماد التسليم. | |
| `payConfirmAction` | Payer | دفع | |
| `paymentTitle` | Paiement | الدفع | |
| `paymentAmount` | Montant payé | المبلغ المدفوع | |
| `paymentEscrowBalance` | Solde en séquestre | رصيد الضمان | |
| `paymentShares` | Parts des créateurs | حصص المبدعين | |
| `paymentYourShare` | Votre part | حصتك | |
| `paymentRefunds` | Remboursements | المبالغ المستردة | |
| `paymentStatusEscrowed` | En séquestre | في حساب الضمان | |
| `paymentStatusRefunded` | Remboursé | مستردّ | |
| `splitStatusPending` | En séquestre | في حساب الضمان | |
| `splitStatusRefunded` | Remboursée | مستردّة | |
| `payoutTitle` | Compte de paiement | حساب الدفع | |
| `payoutHeadline` | Recevoir vos paiements | استلام مدفوعاتك | |
| `payoutReadyBody` | Votre compte est prêt : vos gains peuvent être versés. | حسابك جاهز: يمكن تحويل أرباحك. | |
| `payoutNotReadyBody` | Configurez votre compte de paiement pour être invité sur des productions et recevoir vos gains. | أعدّ حساب الدفع لتتم دعوتك إلى إنتاجات وتستلم أرباحك. | |
| `payoutCheckPayouts` | Versements activés | التحويلات مفعّلة | |
| `payoutBannerTitle` | Compte de paiement à configurer | حساب الدفع يحتاج إلى إعداد | |
| `payoutBannerBody` | Sans compte de paiement actif, vous ne pouvez pas être invité ni payé. | بدون حساب دفع نشط، لا يمكن دعوتك ولا الدفع لك. | |
| `errorPaymentAlreadyProcessed` | Ce paiement a déjà été effectué. | تم هذا الدفع بالفعل. | |
| `errorBookingNotReadyForPayment` | Tous les créateurs doivent avoir accepté avant de payer. | يجب أن يقبل جميع المبدعين قبل الدفع. | |
| `errorPaymentsNotConfigured` | Les paiements ne sont pas encore configurés. Réessayez plus tard. | لم تُعدّ المدفوعات بعد. أعد المحاولة لاحقًا. | |
| `errorPaymentProviderUnavailable` | Le service de paiement est momentanément indisponible. Réessayez dans un instant. | خدمة الدفع غير متاحة مؤقتًا. أعد المحاولة بعد قليل. | |
| `errorPaymentRejected` | Le paiement a été refusé. Vérifiez votre moyen de paiement. | تم رفض الدفع. تحقق من وسيلة الدفع. | |
| `errorPayoutAccountNotReady` | Le compte de paiement d'un créateur n'est pas prêt. | حساب الدفع لأحد المبدعين غير جاهز. | |
| `errorNoPayment` | Aucun paiement n'existe pour cette réservation. | لا يوجد أي دفع لهذا الحجز. | |
| `errorFundsFrozen` | Les fonds sont gelés pendant le litige. | الأموال مجمّدة أثناء النزاع. | |
| `deliveryApproveBody` | Vous validez le travail de {name}. Sa part du paiement lui sera libérée et cette action est définitive. | تعتمد عمل {name}. ستُحرَّر له حصته من الدفع وهذا الإجراء نهائي. | |
| `deliverTypesHelp` | Brouillon : pour avis. Final : rendu définitif. Brut : fichiers sources, visibles par la marque une fois votre part libérée. Ajoutez au moins un brouillon ou un final. | مسودة: لإبداء الرأي. نهائي: التسليم الأخير. خام: الملفات المصدرية، تراها العلامة التجارية بعد تحرير حصتك. أضف مسودة أو ملفًا نهائيًا واحدًا على الأقل. | |
| `disputeTitle` | Ouvrir un litige | فتح نزاع | |
| `disputeBody` | Un litige gèle les fonds jusqu'à la décision de l'équipe YouGC. Essayez d'abord d'en parler dans la discussion. | يجمّد النزاع الأموال حتى يصدر فريق YouGC قراره. حاول أولًا التحدث عن الأمر في المحادثة. | |
| `disputeReasonRequired` | Décrivez le problème pour ouvrir un litige. | صف المشكلة لفتح نزاع. | |
| `disputeSubmit` | Ouvrir le litige | فتح النزاع | |
| `errorDisputeAlreadyOpen` | Un litige est déjà ouvert sur cette réservation. | يوجد نزاع مفتوح بالفعل على هذا الحجز. | |
| `ugcSizeBudget` | Budget total | الميزانية الإجمالية | |
| `ugcPlanBudget` | Budget | الميزانية | |
| `ugcPlanAvgPrice` | Prix moyen par vidéo | متوسط السعر لكل فيديو | |
| `ugcStatCommitted` | Montant engagé | المبلغ الملتزم به | |
| `ugcStatEscrowed` | Fonds en séquestre | أموال في حساب الضمان | |
| `ugcCancelBody` | Les offres en cours sont retirées. Le dépôt éventuel est remboursé par le serveur, moins les frais de traitement. | تُسحب العروض الجارية. يردّ الخادم الإيداع، إن وُجد، بعد خصم رسوم المعالجة. | |
| `ugcPayWaiting` | Le paiement sera possible dès qu'au moins un créateur aura accepté son offre. | سيصبح الدفع ممكنًا بمجرد قبول مبدع واحد على الأقل لعرضه. | |
| `ugcUploadHint` | Brouillon pour validation, puis version finale. Les fichiers bruts restent cachés à la marque jusqu'à la libération de votre part. | مسودة للاعتماد، ثم نسخة نهائية. تبقى الملفات الخام مخفية عن العلامة التجارية حتى تحرير حصتك. | |
| `ugcProfileLinkHint` | Réseau, audience et tarif par vidéo | الشبكة والجمهور وسعر الفيديو | |
| `ugcProfilePrice` | Tarif par vidéo | سعر الفيديو | |
| `errorCampaignNotReadyForPayment` | Aucun créateur n'a encore accepté : le paiement n'est pas possible. | لم يقبل أي مبدع بعد: الدفع غير ممكن. | |
| `errorUgcBudgetExceeded` | Le budget serait dépassé. | ستتجاوز الميزانية الحد. | |
| `navAdminPayments` | Paiements | المدفوعات | |
| `navAdminDisputes` | Litiges | النزاعات | |
| `adminDashboardOpenDisputes` | Litiges ouverts | نزاعات مفتوحة | |
| `adminDashboardEscrowed` | Fonds en séquestre | أموال في حساب الضمان | |
| `adminDashboardReleased` | Fonds versés | أموال محوَّلة | |
| `adminDashboardRefunded` | Montants remboursés | المبالغ المستردة | |
| `adminDashboardPayments` | Paiements par statut | المدفوعات حسب الحالة | |
| `adminPaymentsEmpty` | Aucun paiement. | لا توجد مدفوعات. | |
| `adminPaymentAmount` | Montant | المبلغ | |
| `adminPaymentBalance` | Reste en séquestre | المتبقي في حساب الضمان | |
| `adminRefundAction` | Rembourser | استرداد | |
| `adminRefundTitle` | Rembourser la marque | استرداد المبلغ للعلامة التجارية | |
| `adminRefundBody` | Sans montant, tout ce qui reste en séquestre est remboursé. Le serveur vérifie le solde. | بدون مبلغ، يُسترد كل ما بقي في حساب الضمان. يتحقق الخادم من الرصيد. | |
| `adminRefundAmount` | Montant (facultatif) | المبلغ (اختياري) | |
| `adminRefundAmountInvalid` | Montant invalide. | مبلغ غير صالح. | |
| `adminRefundConfirm` | Confirmer le remboursement | تأكيد الاسترداد | |
| `adminRefundResult` | Remboursement {status} : {amount} | الاسترداد {status}: {amount} | |
| `adminDisputesEmpty` | Aucun litige. | لا توجد نزاعات. | |
| `adminDisputeResolveTitle` | Trancher le litige | حسم النزاع | |
| `adminDisputeDecisionBrand` | Rembourser la marque | رد الأموال للعلامة التجارية | |
| `adminDisputeShare` | Part de la marque (%) | حصة العلامة التجارية (%) | |
| `adminDisputeShareInvalid` | Part invalide (de 0,01 à 99,99). | حصة غير صالحة (من 0.01 إلى 99.99). | |
| `adminDisputeWarning` | Décision définitive : le serveur rembourse ou libère les fonds. | قرار نهائي: يردّ الخادم الأموال أو يحرّرها. | |
| `adminRemoveCreator` | Retirer le créateur et rembourser | إزالة المبدع واسترداد المبلغ | |
| `adminRemoveBody` | Sa part est remboursée en totalité à la marque, sans frais. Action définitive. | تُرد حصته كاملة للعلامة التجارية دون رسوم. إجراء نهائي. | |
| `adminRemoveConfirm` | Retirer et rembourser | إزالة واسترداد | |
| `adminRemoveResult` | Créateur retiré. Remboursement {status} : {amount} | تمت إزالة المبدع. الاسترداد {status}: {amount} | |
| `adminMoreCatalog` | Fourchettes de tarifs | نطاقات الأسعار | |
| `adminMoreCatalogHint` | Tarifs par rôle et par palier de budget. | الأسعار حسب الدور وفئة الميزانية. | |
| `adminMoreSettingsHint` | Commission, délais, plafonds… | العمولة والمهل والحدود… | |
| `adminCatalogTitle` | Fourchettes de tarifs | نطاقات الأسعار | |
| `adminCatalogHint` | Une fourchette par rôle et par palier de budget. | نطاق واحد لكل دور ولكل فئة ميزانية. | |
| `adminCatalogInvalid` | Vérifiez les montants : le minimum ne dépasse pas le maximum. | تحقق من المبالغ: يجب ألا يتجاوز الحد الأدنى الحد الأقصى. | |
| `adminSettingPlatformFee` | Commission de la plateforme (%) | عمولة المنصة (%) | |
| `errorNothingInEscrow` | Il ne reste rien en séquestre à rembourser. | لم يبقَ شيء في حساب الضمان لاستردّه. | |
| `errorRefundExceedsBalance` | Le montant dépasse ce qui reste en séquestre. | المبلغ يتجاوز ما تبقى في حساب الضمان. | |
| `errorRefundFailed` | Le remboursement a échoué auprès du prestataire de paiement. | فشل الاسترداد لدى مزوّد الدفع. | |
| `errorPaymentNotRefundable` | Ce paiement ne peut pas être remboursé. | لا يمكن استرداد هذا الدفع. | |
| `errorPaymentRefunded` | Ce paiement est déjà remboursé. | تم استرداد هذا الدفع بالفعل. | |
| `errorDisputeResolved` | Ce litige est déjà tranché. | تم حسم هذا النزاع بالفعل. | |
| `errorDisputeUnderReview` | Ce litige est déjà pris en charge. | هذا النزاع قيد المعالجة بالفعل. | |
| `errorUgcCreatorRefunded` | Ce créateur a déjà été remboursé. | تم استرداد مبلغ هذا المبدع بالفعل. | |
| `settingsDeleteBody` | Votre compte sera anonymisé : action définitive. Elle est refusée tant que des réservations, des campagnes ou des fonds sont en cours. | سيُجهَّل حسابك: إجراء نهائي. يُرفض ما دامت هناك حجوزات أو حملات أو أموال جارية. | |
| `accountObligationFunds` | Des fonds sont encore en séquestre. | ما زالت هناك أموال في حساب الضمان. | |
| `notifGroupPayments` | Paiements | المدفوعات | |
| `notifGroupPaymentsHint` | Fonds libérés ou remboursés. | أموال محرَّرة أو مستردّة. | |
| `notifGroupDisputes` | Litiges et avis | النزاعات والتقييمات | |
| `notifGroupDisputesHint` | Ouverture et décision d’un litige, avis reçus. | فتح نزاع والقرار فيه والتقييمات المستلمة. | |
| `disputeCampaignBody` | Un litige gèle la part de ce créateur jusqu’à la décision de l’équipe YouGC. Les autres créateurs de la campagne continuent. Essayez d’abord d’en parler dans la discussion. | يجمّد النزاع حصة هذا المبدع حتى يصدر فريق YouGC قراره. يواصل بقية مبدعي الحملة عملهم. حاول أولًا التحدث عن الأمر في المحادثة. | |
| `disputeOpened` | Litige ouvert. L’équipe YouGC va l’examiner. | تم فتح النزاع. سيدرسه فريق YouGC. | |
| `earningsTitle` | Mes gains | أرباحي | |
| `earningsLinkHint` | Montant reçu, en séquestre et commission, mission par mission. | المبلغ المستلم وما في حساب الضمان والعمولة، مهمة بمهمة. | |
| `earningsIntro` | Une part est bloquée dès que la marque a payé, puis versée quand son contenu est approuvé. Les montants viennent du serveur. | تُحجز الحصة بمجرد أن تدفع العلامة التجارية، ثم تُصرف عند اعتماد المحتوى. المبالغ تأتي من الخادم. | |
| `earningsEmpty` | Aucun gain pour l’instant : une part apparaît dès qu’une marque a payé une mission. | لا أرباح حتى الآن: تظهر حصة بمجرد أن تدفع علامة تجارية مقابل مهمة. | |
| `earningsTotalFees` | Commission retenue | العمولة المقتطعة | |
| `earningsShares` | Mes parts | حصصي | |
| `earningsShareAmount` | Part : {amount} | الحصة: {amount} | |
| `earningsShareFee` | Commission : {amount} | العمولة: {amount} | |
| `disputeHistoryTitle` | Litiges | النزاعات | |
| `disputeInProgress` | Un litige est en cours : les fonds restent gelés jusqu’à la décision de l’équipe YouGC. | هناك نزاع جارٍ: تبقى الأموال مجمّدة حتى يصدر فريق YouGC قراره. | |
| `disputeOpenedOn` | Litige ouvert le {date} | فُتح النزاع في {date} | |
| `brandHomeCatalogHint` | Découvrez les types de production et leurs tarifs | اكتشف أنواع الإنتاج وأسعارها | |
| `creatorHeroSubtitle` | Vos invitations, vos missions et vos gains, au même endroit. | دعواتك ومهامك وأرباحك، في مكان واحد. | |
| `adminHeroSubtitle` | Vue d’ensemble : créateurs à valider, litiges et flux d’argent de la plateforme. | نظرة عامة: المبدعون بانتظار الاعتماد والنزاعات وحركة الأموال في المنصة. | |
| `brandJobsEmptyHint` | Décrivez votre besoin : les créateurs vous proposent leur prix et leur délai. | صِف حاجتك: يقترح عليك المبدعون سعرهم ومدّة التنفيذ. | |
| `jobFieldBudgetMin` | Budget minimum | الحد الأدنى للميزانية | |
| `jobFieldBudgetMax` | Budget maximum | الحد الأقصى للميزانية | |
| `jobBudgetLine` | Budget : {range} | الميزانية: {range} | |
| `applicationSortPrice` | Prix croissant | الأقل سعرًا | |
| `applicationHireConfirmBody` | Une réservation est créée au prix proposé, que vous réglez ensuite en séquestre. La mission est fermée et les autres candidats sont refusés. | يُنشأ حجز بالسعر المقترح تدفعه بعد ذلك في حساب الضمان. تُغلق المهمة ويُرفض بقية المترشّحين. | |
| `applyHint` | Proposez votre prix, votre délai et dites pourquoi vous êtes la bonne personne. | اقترح سعرك ومدّة التنفيذ، وبيّن لماذا أنت الشخص المناسب. | |
| `applyFieldPrice` | Votre prix | سعرك | |
| `brandHomeGigsHint` | Commandez en un clic une prestation à prix fixe. | اطلب خدمة بسعر ثابت بنقرة واحدة. | |
| `creatorHomeGigsHint` | Proposez des prestations à prix fixe, avec leurs formules. | اعرض خدمات بسعر ثابت مع باقاتها. | |
| `gigPackagesHint` | Proposez de une à trois formules. Chacune a son prix, son délai et son nombre de révisions. | اعرض من باقة إلى ثلاث باقات. لكل باقة سعرها ومدّتها وعدد مراجعاتها. | |
| `gigPackagePrice` | Prix | السعر | |
| `gigOrderConfirmBody` | La formule « {name} » est commandée pour {price}. Une réservation est créée : vous la réglez ensuite en séquestre. | تُطلب باقة «{name}» بمبلغ {price}. يُنشأ حجز تدفعه بعد ذلك في حساب الضمان. | |
| `quotesTitle` | Devis | عروض الأسعار | |
| `creatorHomeQuotesHint` | Répondez aux demandes de devis des marques. | ردّ على طلبات عروض الأسعار من العلامات التجارية. | |
| `quotesEmpty` | Aucun devis | لا توجد عروض أسعار | |
| `quotesEmptyHintBrand` | Ouvrez le profil d'un créateur et demandez-lui un devis. | افتح ملف مبدع واطلب منه عرض سعر. | |
| `quotesEmptyHintCreator` | Les demandes de devis des marques apparaissent ici. | تظهر هنا طلبات عروض الأسعار من العلامات التجارية. | |
| `quoteDetailTitle` | Devis | عرض السعر | |
| `quoteNotFound` | Ce devis est introuvable. | تعذّر العثور على عرض السعر هذا. | |
| `quoteRequestAction` | Demander un devis | طلب عرض سعر | |
| `quoteRequestTitle` | Demande de devis | طلب عرض سعر | |
| `quoteRequestFor` | Demande de devis à {name} | طلب عرض سعر من {name} | |
| `quoteFieldBudget` | Budget indicatif | الميزانية التقريبية | |
| `quoteBudgetHintLine` | Budget indicatif : {budget} | الميزانية التقريبية: {budget} | |
| `quoteAcceptConfirmBody` | Une réservation est créée au prix de {price}. Vous la réglez ensuite en séquestre. | يُنشأ حجز بسعر {price}. تدفعه بعد ذلك في حساب الضمان. | |
| `quoteDeclineConfirmTitle` | Refuser ce devis ? | رفض عرض السعر هذا؟ | |
| `chatTitleQuote` | Devis | عرض سعر | |
| `notifGroupMarketplace` | Missions, services et devis | المهام والخدمات وعروض الأسعار | |
| `notifGroupMarketplaceHint` | Candidatures, commandes de services et échanges de devis. | الترشّحات وطلبات الخدمات وتبادل عروض الأسعار. | |
| `errorQuoteNotOffered` | Il n'y a pas d'offre à accepter pour ce devis. | لا يوجد عرض لقبوله في عرض السعر هذا. | |
| `agencyTitle` | Mon agence | وكالتي | |
| `creatorHomeAgencyHint` | Équipe, parts de revenus, invitations | الفريق وحصص الإيرادات والدعوات | |
| `agencyNoneTitle` | Vous n'avez pas d'agence | ليست لديك وكالة بعد | |
| `agencyNoneBody` | Créez une agence pour réunir d'autres créateurs. Vous restez réservé sous votre nom ; chaque membre est payé séparément, selon la part que vous fixez. | أنشئ وكالة لتجمع مبدعين آخرين. يبقى الحجز باسمك، ويُدفع لكل عضو بشكل منفصل حسب الحصة التي تحددها. | |
| `agencyFieldName` | Nom de l'agence | اسم الوكالة | |
| `agencyCreate` | Créer mon agence | إنشاء وكالتي | |
| `agencyCreated` | Agence créée | تم إنشاء الوكالة | |
| `agencyInvitationBy` | Agence de {name} | وكالة {name} | |
| `agencyJoined` | Vous avez rejoint l'agence | لقد انضممت إلى الوكالة | |
| `agencyYourShare` | Votre part des revenus : {share} | حصتك من الإيرادات: {share} | |
| `agencyInviteTitle` | Inviter dans l'agence | الدعوة إلى الوكالة | |
| `agencyEditTitle` | Profil de l'agence | ملف الوكالة | |
| `agencySaved` | Agence enregistrée | تم حفظ الوكالة | |
| `agencySharesHint` | Chaque membre est payé séparément sur son compte de paiement, avec la commission calculée sur sa propre part. Un changement ne concerne que les réservations futures : celles déjà faites gardent leurs pourcentages. | يُدفع لكل عضو بشكل منفصل في حساب الدفع الخاص به، وتُحتسب العمولة على حصته وحده. لا يشمل التغيير إلا الحجوزات المقبلة، أما الحجوزات القائمة فتحتفظ بنسبها. | |
| `agencyShareField` | Part de {name} (%) | حصة {name} (%) | |
| `agencyRemoveConfirmBody` | Sa part revient au propriétaire. Les réservations déjà faites gardent ses pourcentages. | تعود حصته إلى المالك. تحتفظ الحجوزات القائمة بنسبها. | |
| `agencyLeave` | Quitter l'agence | مغادرة الوكالة | |
| `agencyLeaveConfirmTitle` | Quitter l'agence ? | مغادرة الوكالة؟ | |
| `agencyLeaveConfirmBody` | Votre part revient au propriétaire. Les réservations déjà faites vous paieront quand même votre part d'origine. | تعود حصتك إلى المالك. ستظل الحجوزات القائمة تدفع لك حصتك الأصلية. | |
| `agencyLeft` | Vous avez quitté l'agence | لقد غادرت الوكالة | |
| `agencyPayoutsTitle` | Versements d'agence | مدفوعات الوكالة | |
| `agencyPayoutsLink` | Voir mes versements d'agence | عرض مدفوعاتي من الوكالة | |
| `agencyPayoutsEmpty` | Aucun versement pour l'instant | لا توجد مدفوعات بعد | |
| `agencyPayoutsEmptyHint` | Vous verrez ici ce que vous recevez quand une réservation de l'agence est libérée. | سترى هنا ما تتلقاه عند تحرير حجز تابع للوكالة. | |
| `agencyPayoutGross` | Part brute : {amount} | الحصة الإجمالية: {amount} | |
| `agencyPayoutFee` | Commission : {amount} | العمولة: {amount} | |
| `agencyPublicTitle` | Agence | الوكالة | |
| `agencyOwnerOnlyHint` | Seul le propriétaire modifie l'agence. | المالك وحده يعدّل الوكالة. | |
| `errorAlreadyInAgency` | Ce créateur appartient déjà à une agence (ou vous en avez déjà une). | ينتمي هذا المبدع إلى وكالة بالفعل (أو لديك وكالة). | |
| `errorAgencyMemberNotPayable` | Un membre qui a une part n'a pas terminé son compte de paiement. | عضو لديه حصة لم يُكمل إعداد حساب الدفع. | |
| `errorAgencyOwnerCannotLeave` | Le propriétaire ne peut pas quitter l'agence. | لا يمكن للمالك مغادرة الوكالة. | |
| `errorCurrencyNotSupported` | Cette devise n'est pas prise en charge (dinar tunisien ou euro). | هذه العملة غير مدعومة (الدينار التونسي أو اليورو). | |
| `errorAmountPrecisionInvalid` | Ce montant a trop de décimales pour sa devise (3 pour le dinar, 2 pour l'euro). | عدد خانات هذا المبلغ العشرية أكبر مما تسمح به عملته (3 للدينار، 2 لليورو). | |
| `errorAccountManagerNotMember` | Le responsable de compte doit être un membre actif de l'agence. | يجب أن يكون مسؤول الحساب عضواً نشطاً في الوكالة. | |
