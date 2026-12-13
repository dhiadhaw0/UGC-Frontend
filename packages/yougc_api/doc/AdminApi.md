# yougc_api.api.AdminApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminCampaignSizes**](AdminApi.md#admincampaignsizes) | **GET** /api/v1/admin/campaign-sizes | Tailles de campagne S / M / L (lecture d&#39;administration)
[**adminProductionTypes**](AdminApi.md#adminproductiontypes) | **GET** /api/v1/admin/production-types | Tous les types de production, actifs ou non
[**adminSelf**](AdminApi.md#adminself) | **GET** /api/v1/admin/me | Mon rôle d&#39;administration et les rubriques du back-office qu&#39;il ouvre
[**auditLogs**](AdminApi.md#auditlogs) | **GET** /api/v1/admin/audit-logs | Journal d&#39;audit (append-only), filtrable par type et identifiant d&#39;entité
[**changeAdminRole**](AdminApi.md#changeadminrole) | **PUT** /api/v1/admin/users/{id}/admin-role | Change le rôle d&#39;un administrateur (SUPER seulement ; jamais le sien)
[**createAdministrator**](AdminApi.md#createadministrator) | **POST** /api/v1/admin/admins | Crée un compte administrateur avec son rôle (SUPER seulement)
[**createCurated**](AdminApi.md#createcurated) | **POST** /api/v1/admin/briefs/{briefId}/curated-teams | CURATED : crée une équipe sur mesure (avec moodboard) pour un brief en mode CURATED
[**createProductionType**](AdminApi.md#createproductiontype) | **POST** /api/v1/admin/production-types | Crée un type de production (modes de réservation et rôles par défaut compris)
[**dashboard1**](AdminApi.md#dashboard1) | **GET** /api/v1/admin/dashboard | Indicateurs : utilisateurs, bookings, paiements, séquestre, revenus de la plateforme, litiges ouverts
[**disputes**](AdminApi.md#disputes) | **GET** /api/v1/admin/disputes | Litiges (filtre par statut)
[**list5**](AdminApi.md#list5) | **GET** /api/v1/admin/reports | Signalements (filtre par statut : OPEN, ACTIONED, DISMISSED), avec un aperçu du contenu signalé
[**list6**](AdminApi.md#list6) | **GET** /api/v1/admin/files | Fichiers et statut d&#39;analyse antivirus (filtre par statut : PENDING, CLEAN, INFECTED, ERROR)
[**list7**](AdminApi.md#list7) | **GET** /api/v1/admin/creators | Liste des créateurs par statut de vérification (PENDING par défaut)
[**list8**](AdminApi.md#list8) | **GET** /api/v1/admin/briefs | Briefs à traiter, filtrables par statut et mode de réservation (ex. SUBMITTED + CURATED)
[**listSettings**](AdminApi.md#listsettings) | **GET** /api/v1/admin/settings | Paramètres métier avec leur valeur actuelle (l&#39;écriture reste PUT /admin/settings/{key})
[**payments**](AdminApi.md#payments) | **GET** /api/v1/admin/payments | Paiements de la plateforme (filtre par statut) avec le solde restant en séquestre
[**rateRanges**](AdminApi.md#rateranges) | **PUT** /api/v1/admin/rate-ranges | Met à jour (ou crée) des fourchettes de tarifs par rôle et palier de budget — audité
[**reactivateUser**](AdminApi.md#reactivateuser) | **POST** /api/v1/admin/users/{id}/reactivate | Réactive un compte suspendu
[**removeCreator**](AdminApi.md#removecreator) | **POST** /api/v1/admin/ugc/campaign-creators/{id}/refund | Retire un créateur après l&#39;activation et rembourse sa part à la marque (total, sans frais) — Idempotency-Key obligatoire
[**rescan**](AdminApi.md#rescan) | **POST** /api/v1/admin/files/{id}/rescan | Relance l&#39;analyse d&#39;un fichier dont l&#39;analyse a échoué (ERROR → PENDING)
[**resolve**](AdminApi.md#resolve) | **POST** /api/v1/admin/reports/{id}/resolve | Rejette le signalement (DISMISS) ou retire le contenu (REMOVE_CONTENT, motif obligatoire)
[**resolve1**](AdminApi.md#resolve1) | **POST** /api/v1/admin/disputes/{id}/resolve | Tranche le litige : BRAND (remboursement), CREATOR (libération) ou SPLIT (partage en %) — audité
[**review1**](AdminApi.md#review1) | **POST** /api/v1/admin/disputes/{id}/review | Prend le litige en charge (OPEN → UNDER_REVIEW)
[**searchUsers**](AdminApi.md#searchusers) | **GET** /api/v1/admin/users | Recherche de comptes (texte libre sur e-mail, nom, société ; filtres type et état)
[**setWithholdingExemption**](AdminApi.md#setwithholdingexemption) | **PUT** /api/v1/admin/creators/{id}/withholding-exemption | Exonère un créateur de la retenue à la source (ou la rétablit)
[**setting**](AdminApi.md#setting) | **PUT** /api/v1/admin/settings/{key} | Modifie un paramètre métier de platform_settings (commission, délais, plafond de révisions…) — audité
[**suspendUser**](AdminApi.md#suspenduser) | **POST** /api/v1/admin/users/{id}/suspend | Suspend un compte (motif obligatoire) : l&#39;accès est coupé tout de suite
[**updateCampaignSize**](AdminApi.md#updatecampaignsize) | **PUT** /api/v1/admin/campaign-sizes/{id} | Modifie une taille de campagne : budget, volumes de livrables, rôles prédéfinis
[**updateProductionType**](AdminApi.md#updateproductiontype) | **PUT** /api/v1/admin/production-types/{id} | Modifie un type de production, ses modes de réservation, ses rôles par défaut ou l&#39;active / désactive
[**userDetail**](AdminApi.md#userdetail) | **GET** /api/v1/admin/users/{id} | Détail d&#39;un compte et historique de ses changements d&#39;état
[**verify**](AdminApi.md#verify) | **POST** /api/v1/admin/creators/{id}/verify | Valide (VERIFIED) ou rejette (REJECTED) un créateur
[**verifyCreatorsInBatch**](AdminApi.md#verifycreatorsinbatch) | **POST** /api/v1/admin/creators/verify-batch | Valide ou rejette plusieurs créateurs (50 au plus) : chacun est traité à part, le résultat est détaillé


# **adminCampaignSizes**
> List<CampaignSizeView> adminCampaignSizes()

Tailles de campagne S / M / L (lecture d'administration)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();

try {
    final response = api.adminCampaignSizes();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->adminCampaignSizes: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;CampaignSizeView&gt;**](CampaignSizeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminProductionTypes**
> List<ProductionTypeView> adminProductionTypes()

Tous les types de production, actifs ou non

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();

try {
    final response = api.adminProductionTypes();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->adminProductionTypes: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;ProductionTypeView&gt;**](ProductionTypeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminSelf**
> AdminSelfView adminSelf()

Mon rôle d'administration et les rubriques du back-office qu'il ouvre

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();

try {
    final response = api.adminSelf();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->adminSelf: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**AdminSelfView**](AdminSelfView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **auditLogs**
> PageResponseAuditLogView auditLogs(entityType, entityId, page, size, sort)

Journal d'audit (append-only), filtrable par type et identifiant d'entité

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String entityType = entityType_example; // String | 
final String entityId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.auditLogs(entityType, entityId, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->auditLogs: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **entityType** | **String**|  | [optional] 
 **entityId** | **String**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseAuditLogView**](PageResponseAuditLogView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **changeAdminRole**
> AdminUserDetail changeAdminRole(id, changeAdminRoleRequest)

Change le rôle d'un administrateur (SUPER seulement ; jamais le sien)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ChangeAdminRoleRequest changeAdminRoleRequest = ; // ChangeAdminRoleRequest | 

try {
    final response = api.changeAdminRole(id, changeAdminRoleRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->changeAdminRole: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **changeAdminRoleRequest** | [**ChangeAdminRoleRequest**](ChangeAdminRoleRequest.md)|  | 

### Return type

[**AdminUserDetail**](AdminUserDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAdministrator**
> AdminUserDetail createAdministrator(createAdministratorRequest)

Crée un compte administrateur avec son rôle (SUPER seulement)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final CreateAdministratorRequest createAdministratorRequest = ; // CreateAdministratorRequest | 

try {
    final response = api.createAdministrator(createAdministratorRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->createAdministrator: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createAdministratorRequest** | [**CreateAdministratorRequest**](CreateAdministratorRequest.md)|  | 

### Return type

[**AdminUserDetail**](AdminUserDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createCurated**
> TeamView createCurated(briefId, curatedTeamRequest)

CURATED : crée une équipe sur mesure (avec moodboard) pour un brief en mode CURATED

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String briefId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final CuratedTeamRequest curatedTeamRequest = ; // CuratedTeamRequest | 

try {
    final response = api.createCurated(briefId, curatedTeamRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->createCurated: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **briefId** | **String**|  | 
 **curatedTeamRequest** | [**CuratedTeamRequest**](CuratedTeamRequest.md)|  | 

### Return type

[**TeamView**](TeamView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createProductionType**
> ProductionTypeView createProductionType(productionTypeRequest)

Crée un type de production (modes de réservation et rôles par défaut compris)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final ProductionTypeRequest productionTypeRequest = ; // ProductionTypeRequest | 

try {
    final response = api.createProductionType(productionTypeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->createProductionType: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **productionTypeRequest** | [**ProductionTypeRequest**](ProductionTypeRequest.md)|  | 

### Return type

[**ProductionTypeView**](ProductionTypeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **dashboard1**
> DashboardView dashboard1()

Indicateurs : utilisateurs, bookings, paiements, séquestre, revenus de la plateforme, litiges ouverts

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();

try {
    final response = api.dashboard1();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->dashboard1: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**DashboardView**](DashboardView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **disputes**
> PageResponseDisputeView disputes(status, page, size, sort)

Litiges (filtre par statut)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final List<DisputeStatus> status = ; // List<DisputeStatus> | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.disputes(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->disputes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**List&lt;DisputeStatus&gt;**](DisputeStatus.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseDisputeView**](PageResponseDisputeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list5**
> PageResponseAdminReportView list5(status, page, size, sort)

Signalements (filtre par statut : OPEN, ACTIONED, DISMISSED), avec un aperçu du contenu signalé

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final ReportStatus status = ; // ReportStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.list5(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->list5: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**ReportStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseAdminReportView**](PageResponseAdminReportView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list6**
> PageResponseFileView list6(status, page, size, sort)

Fichiers et statut d'analyse antivirus (filtre par statut : PENDING, CLEAN, INFECTED, ERROR)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final FileScanStatus status = ; // FileScanStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.list6(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->list6: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**FileScanStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseFileView**](PageResponseFileView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list7**
> PageResponseAdminCreatorView list7(status, page, size, sort)

Liste des créateurs par statut de vérification (PENDING par défaut)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final VerificationStatus status = ; // VerificationStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.list7(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->list7: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**VerificationStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseAdminCreatorView**](PageResponseAdminCreatorView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list8**
> PageResponseAdminBriefView list8(status, bookingMode, page, size, sort)

Briefs à traiter, filtrables par statut et mode de réservation (ex. SUBMITTED + CURATED)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final BriefStatus status = ; // BriefStatus | 
final BookingMode bookingMode = ; // BookingMode | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.list8(status, bookingMode, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->list8: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**BriefStatus**](.md)|  | [optional] 
 **bookingMode** | [**BookingMode**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseAdminBriefView**](PageResponseAdminBriefView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listSettings**
> List<SettingEntry> listSettings()

Paramètres métier avec leur valeur actuelle (l'écriture reste PUT /admin/settings/{key})

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();

try {
    final response = api.listSettings();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->listSettings: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;SettingEntry&gt;**](SettingEntry.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **payments**
> PageResponseAdminPaymentView payments(status, page, size, sort)

Paiements de la plateforme (filtre par statut) avec le solde restant en séquestre

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final PaymentStatus status = ; // PaymentStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.payments(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->payments: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**PaymentStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseAdminPaymentView**](PageResponseAdminPaymentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rateRanges**
> List<RateRangeView> rateRanges(rateRangesUpdate)

Met à jour (ou crée) des fourchettes de tarifs par rôle et palier de budget — audité

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final RateRangesUpdate rateRangesUpdate = ; // RateRangesUpdate | 

try {
    final response = api.rateRanges(rateRangesUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->rateRanges: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **rateRangesUpdate** | [**RateRangesUpdate**](RateRangesUpdate.md)|  | 

### Return type

[**List&lt;RateRangeView&gt;**](RateRangeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reactivateUser**
> AdminUserDetail reactivateUser(id, reactivateUserRequest)

Réactive un compte suspendu

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ReactivateUserRequest reactivateUserRequest = ; // ReactivateUserRequest | 

try {
    final response = api.reactivateUser(id, reactivateUserRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->reactivateUser: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **reactivateUserRequest** | [**ReactivateUserRequest**](ReactivateUserRequest.md)|  | [optional] 

### Return type

[**AdminUserDetail**](AdminUserDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **removeCreator**
> RefundView removeCreator(id, removeCreatorRequest, idempotencyKey)

Retire un créateur après l'activation et rembourse sa part à la marque (total, sans frais) — Idempotency-Key obligatoire

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final RemoveCreatorRequest removeCreatorRequest = ; // RemoveCreatorRequest | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.removeCreator(id, removeCreatorRequest, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->removeCreator: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **removeCreatorRequest** | [**RemoveCreatorRequest**](RemoveCreatorRequest.md)|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**RefundView**](RefundView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rescan**
> FileView rescan(id)

Relance l'analyse d'un fichier dont l'analyse a échoué (ERROR → PENDING)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.rescan(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->rescan: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**FileView**](FileView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resolve**
> AdminReportView resolve(id, resolveReportRequest)

Rejette le signalement (DISMISS) ou retire le contenu (REMOVE_CONTENT, motif obligatoire)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ResolveReportRequest resolveReportRequest = ; // ResolveReportRequest | 

try {
    final response = api.resolve(id, resolveReportRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->resolve: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **resolveReportRequest** | [**ResolveReportRequest**](ResolveReportRequest.md)|  | 

### Return type

[**AdminReportView**](AdminReportView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resolve1**
> DisputeView resolve1(id, resolveDisputeRequest)

Tranche le litige : BRAND (remboursement), CREATOR (libération) ou SPLIT (partage en %) — audité

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ResolveDisputeRequest resolveDisputeRequest = ; // ResolveDisputeRequest | 

try {
    final response = api.resolve1(id, resolveDisputeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->resolve1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **resolveDisputeRequest** | [**ResolveDisputeRequest**](ResolveDisputeRequest.md)|  | 

### Return type

[**DisputeView**](DisputeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **review1**
> DisputeView review1(id)

Prend le litige en charge (OPEN → UNDER_REVIEW)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.review1(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->review1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**DisputeView**](DisputeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchUsers**
> PageResponseAdminUserRow searchUsers(q, type, status, page, size, sort)

Recherche de comptes (texte libre sur e-mail, nom, société ; filtres type et état)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String q = q_example; // String | 
final UserType type = ; // UserType | 
final AccountStatus status = ; // AccountStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.searchUsers(q, type, status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->searchUsers: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**|  | [optional] 
 **type** | [**UserType**](.md)|  | [optional] 
 **status** | [**AccountStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseAdminUserRow**](PageResponseAdminUserRow.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setWithholdingExemption**
> AdminCreatorView setWithholdingExemption(id, withholdingExemptionRequest)

Exonère un créateur de la retenue à la source (ou la rétablit)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final WithholdingExemptionRequest withholdingExemptionRequest = ; // WithholdingExemptionRequest | 

try {
    final response = api.setWithholdingExemption(id, withholdingExemptionRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->setWithholdingExemption: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **withholdingExemptionRequest** | [**WithholdingExemptionRequest**](WithholdingExemptionRequest.md)|  | 

### Return type

[**AdminCreatorView**](AdminCreatorView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setting**
> SettingView setting(key, settingUpdate)

Modifie un paramètre métier de platform_settings (commission, délais, plafond de révisions…) — audité

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String key = key_example; // String | 
final SettingUpdate settingUpdate = ; // SettingUpdate | 

try {
    final response = api.setting(key, settingUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->setting: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **key** | **String**|  | 
 **settingUpdate** | [**SettingUpdate**](SettingUpdate.md)|  | 

### Return type

[**SettingView**](SettingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **suspendUser**
> AdminUserDetail suspendUser(id, suspendUserRequest)

Suspend un compte (motif obligatoire) : l'accès est coupé tout de suite

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final SuspendUserRequest suspendUserRequest = ; // SuspendUserRequest | 

try {
    final response = api.suspendUser(id, suspendUserRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->suspendUser: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **suspendUserRequest** | [**SuspendUserRequest**](SuspendUserRequest.md)|  | 

### Return type

[**AdminUserDetail**](AdminUserDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateCampaignSize**
> CampaignSizeView updateCampaignSize(id, campaignSizeRequest)

Modifie une taille de campagne : budget, volumes de livrables, rôles prédéfinis

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final CampaignSizeRequest campaignSizeRequest = ; // CampaignSizeRequest | 

try {
    final response = api.updateCampaignSize(id, campaignSizeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->updateCampaignSize: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **campaignSizeRequest** | [**CampaignSizeRequest**](CampaignSizeRequest.md)|  | 

### Return type

[**CampaignSizeView**](CampaignSizeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateProductionType**
> ProductionTypeView updateProductionType(id, productionTypeRequest)

Modifie un type de production, ses modes de réservation, ses rôles par défaut ou l'active / désactive

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ProductionTypeRequest productionTypeRequest = ; // ProductionTypeRequest | 

try {
    final response = api.updateProductionType(id, productionTypeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->updateProductionType: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **productionTypeRequest** | [**ProductionTypeRequest**](ProductionTypeRequest.md)|  | 

### Return type

[**ProductionTypeView**](ProductionTypeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userDetail**
> AdminUserDetail userDetail(id)

Détail d'un compte et historique de ses changements d'état

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.userDetail(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->userDetail: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**AdminUserDetail**](AdminUserDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **verify**
> AdminCreatorView verify(id, verifyCreatorRequest)

Valide (VERIFIED) ou rejette (REJECTED) un créateur

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final VerifyCreatorRequest verifyCreatorRequest = ; // VerifyCreatorRequest | 

try {
    final response = api.verify(id, verifyCreatorRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->verify: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **verifyCreatorRequest** | [**VerifyCreatorRequest**](VerifyCreatorRequest.md)|  | 

### Return type

[**AdminCreatorView**](AdminCreatorView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **verifyCreatorsInBatch**
> BatchVerifyCreatorsResult verifyCreatorsInBatch(batchVerifyCreatorsRequest)

Valide ou rejette plusieurs créateurs (50 au plus) : chacun est traité à part, le résultat est détaillé

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminApi();
final BatchVerifyCreatorsRequest batchVerifyCreatorsRequest = ; // BatchVerifyCreatorsRequest | 

try {
    final response = api.verifyCreatorsInBatch(batchVerifyCreatorsRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminApi->verifyCreatorsInBatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **batchVerifyCreatorsRequest** | [**BatchVerifyCreatorsRequest**](BatchVerifyCreatorsRequest.md)|  | 

### Return type

[**BatchVerifyCreatorsResult**](BatchVerifyCreatorsResult.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

