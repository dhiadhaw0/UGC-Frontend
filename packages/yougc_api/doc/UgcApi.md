# yougc_api.api.UgcApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**accept**](UgcApi.md#accept) | **POST** /api/v1/ugc/offers/{id}/accept | Accepte l&#39;offre de campagne (id &#x3D; créateur de campagne)
[**approve**](UgcApi.md#approve) | **POST** /api/v1/ugc/deliverables/{id}/approve | Approuve un contenu ; l&#39;approbation du FINAL libère la part du créateur
[**brief**](UgcApi.md#brief) | **GET** /api/v1/ugc/campaigns/{id}/brief | Brief de la campagne
[**callGet**](UgcApi.md#callget) | **GET** /api/v1/ugc/campaigns/{id} | Détail d&#39;une campagne
[**campaignCreatorDisputes**](UgcApi.md#campaigncreatordisputes) | **GET** /api/v1/ugc/campaign-creators/{id}/disputes | Litiges sur la part d&#39;un créateur, du plus récent au plus ancien (marque de la campagne, créateur concerné, admin)
[**cancel**](UgcApi.md#cancel) | **POST** /api/v1/ugc/campaigns/{id}/cancel | Annule la campagne (avant COMPLETED) : offres retirées, dépôt remboursé moins les frais de traitement
[**confirm**](UgcApi.md#confirm) | **POST** /api/v1/ugc/campaigns/{id}/shortlist/confirm | Confirme la shortlist (liste de créateurs, ou automatique sans liste) : la campagne passe en MATCHING
[**create**](UgcApi.md#create) | **POST** /api/v1/ugc/campaigns | Crée une campagne (assistant en 7 étapes) en statut SETUP
[**creators**](UgcApi.md#creators) | **GET** /api/v1/ugc/campaigns/{id}/creators | Créateurs de la campagne avec leur statut, prix et échéance (paginé, filtrable par statut)
[**dashboard**](UgcApi.md#dashboard) | **GET** /api/v1/ugc/campaigns/{id}/dashboard | Tableau de bord : créateurs par statut, budget engagé, séquestre, reach estimé, envois, progression
[**decline**](UgcApi.md#decline) | **POST** /api/v1/ugc/offers/{id}/decline | Refuse l&#39;offre : un remplaçant de Brand Fit proche est proposé dans la limite du budget restant
[**deliverables**](UgcApi.md#deliverables) | **GET** /api/v1/ugc/campaign-creators/{id}/deliverables | Contenus d&#39;un créateur de campagne (les RAW restent cachés à la marque avant le paiement du créateur)
[**estimate**](UgcApi.md#estimate) | **POST** /api/v1/ugc/campaigns/estimate | Assistant : complète nombre de créateurs, budget et reach estimé à partir d&#39;une de ces grandeurs (sans enregistrer)
[**generateBrief**](UgcApi.md#generatebrief) | **POST** /api/v1/ugc/campaigns/{id}/brief/generate | Génère le brief de la campagne à partir de l&#39;assistant (modifiable ensuite)
[**history1**](UgcApi.md#history1) | **GET** /api/v1/ugc/campaigns/{id}/history | Historique des changements de statut
[**list**](UgcApi.md#list) | **GET** /api/v1/ugc/campaigns | Mes campagnes (marque) ou toutes (admin), paginées, filtrables par statut
[**myOffer**](UgcApi.md#myoffer) | **GET** /api/v1/ugc/offers/{id} | Une de mes offres de campagne (id &#x3D; créateur de campagne) ; 404 si ce n&#39;est pas la mienne ou si elle n&#39;est pas envoyée
[**myOffers**](UgcApi.md#myoffers) | **GET** /api/v1/ugc/offers | Mes offres de campagne (envoyées), avec le brief, le prix et l&#39;échéance
[**myProfile**](UgcApi.md#myprofile) | **GET** /api/v1/creators/me/ugc-profile | Mon profil UGC (réseau, audience, tarif, scores calculés par la plateforme)
[**offers**](UgcApi.md#offers) | **POST** /api/v1/ugc/campaigns/{id}/offers | Met les offres en file : une tâche les envoie à 50 par minute (bulk_offers_per_minute)
[**open**](UgcApi.md#open) | **POST** /api/v1/ugc/campaign-creators/{id}/disputes | Ouvre un litige sur la part d&#39;un créateur (marque de la campagne ou créateur concerné) : cette part est gelée
[**pay**](UgcApi.md#pay) | **POST** /api/v1/ugc/campaigns/{id}/pay | Dépôt unique de la marque (PaymentIntent) pour les créateurs qui ont accepté — Idempotency-Key obligatoire
[**payment**](UgcApi.md#payment) | **GET** /api/v1/ugc/campaigns/{id}/payment | Dépôt de la campagne : statut, séquestre restant et une part par créateur
[**presign**](UgcApi.md#presign) | **POST** /api/v1/ugc/campaign-creators/{id}/uploads/presign | URL pré-signée (type et taille contrôlés) pour envoyer un contenu directement dans le stockage
[**received**](UgcApi.md#received) | **POST** /api/v1/ugc/campaign-creators/{id}/shipping/received | Confirme la réception du produit : le délai de livraison court à partir de ce moment
[**requestRevision**](UgcApi.md#requestrevision) | **POST** /api/v1/ugc/deliverables/{id}/request-revision | Demande une révision (plafond max_revisions_per_deliverable, sinon 422 REVISION_LIMIT_REACHED)
[**shipping**](UgcApi.md#shipping) | **GET** /api/v1/ugc/campaign-creators/{id}/shipping | Envoi du produit : statut, suivi ; l&#39;adresse n&#39;est visible que du créateur et de la marque
[**shortlist**](UgcApi.md#shortlist) | **GET** /api/v1/ugc/campaigns/{id}/shortlist | Shortlist triée par Brand Fit (créateurs vérifiés, disponibles, payables)
[**submit**](UgcApi.md#submit) | **POST** /api/v1/ugc/campaign-creators/{id}/deliverables | Enregistre un contenu DRAFT, FINAL ou RAW déjà envoyé (un nouveau fichier n&#39;est accepté qu&#39;après une révision)
[**taxonomy**](UgcApi.md#taxonomy) | **GET** /api/v1/ugc/taxonomy | Catégories et étiquettes (style, ton, format, personnalité) disponibles
[**update**](UgcApi.md#update) | **PUT** /api/v1/ugc/campaigns/{id} | Modifie les réponses de l&#39;assistant (statut SETUP uniquement)
[**updateBrief**](UgcApi.md#updatebrief) | **PUT** /api/v1/ugc/campaigns/{id}/brief | Écrit ou corrige le brief (avant l&#39;envoi des premières offres)
[**updateProfile**](UgcApi.md#updateprofile) | **PUT** /api/v1/creators/me/ugc-profile | Crée ou met à jour mon profil UGC ; le tier (NANO à CELEB) est déduit des vues moyennes
[**updateShipping**](UgcApi.md#updateshipping) | **PUT** /api/v1/ugc/campaign-creators/{id}/shipping | Créateur : renseigne son adresse (chiffrée). Marque : renseigne transporteur et suivi (envoi), ou signale DELIVERED / LOST


# **accept**
> OfferView accept(id)

Accepte l'offre de campagne (id = créateur de campagne)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.accept(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->accept: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**OfferView**](OfferView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **approve**
> UgcDeliverableView approve(id)

Approuve un contenu ; l'approbation du FINAL libère la part du créateur

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.approve(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->approve: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**UgcDeliverableView**](UgcDeliverableView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **brief**
> UgcBriefView brief(id)

Brief de la campagne

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.brief(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->brief: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**UgcBriefView**](UgcBriefView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **callGet**
> CampaignView callGet(id)

Détail d'une campagne

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.callGet(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->callGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**CampaignView**](CampaignView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **campaignCreatorDisputes**
> List<DisputeView> campaignCreatorDisputes(id)

Litiges sur la part d'un créateur, du plus récent au plus ancien (marque de la campagne, créateur concerné, admin)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.campaignCreatorDisputes(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->campaignCreatorDisputes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**List&lt;DisputeView&gt;**](DisputeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **cancel**
> CampaignView cancel(id, cancelCampaignRequest)

Annule la campagne (avant COMPLETED) : offres retirées, dépôt remboursé moins les frais de traitement

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final CancelCampaignRequest cancelCampaignRequest = ; // CancelCampaignRequest | 

try {
    final response = api.cancel(id, cancelCampaignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->cancel: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **cancelCampaignRequest** | [**CancelCampaignRequest**](CancelCampaignRequest.md)|  | [optional] 

### Return type

[**CampaignView**](CampaignView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **confirm**
> List<CampaignCreatorView> confirm(id, confirmShortlistRequest)

Confirme la shortlist (liste de créateurs, ou automatique sans liste) : la campagne passe en MATCHING

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ConfirmShortlistRequest confirmShortlistRequest = ; // ConfirmShortlistRequest | 

try {
    final response = api.confirm(id, confirmShortlistRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->confirm: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **confirmShortlistRequest** | [**ConfirmShortlistRequest**](ConfirmShortlistRequest.md)|  | [optional] 

### Return type

[**List&lt;CampaignCreatorView&gt;**](CampaignCreatorView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **create**
> CampaignView create(campaignRequest)

Crée une campagne (assistant en 7 étapes) en statut SETUP

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final CampaignRequest campaignRequest = ; // CampaignRequest | 

try {
    final response = api.create(campaignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->create: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **campaignRequest** | [**CampaignRequest**](CampaignRequest.md)|  | 

### Return type

[**CampaignView**](CampaignView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **creators**
> PageResponseCampaignCreatorView creators(id, status, page, size, sort)

Créateurs de la campagne avec leur statut, prix et échéance (paginé, filtrable par statut)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final CreatorCampaignStatus status = ; // CreatorCampaignStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.creators(id, status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->creators: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **status** | [**CreatorCampaignStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseCampaignCreatorView**](PageResponseCampaignCreatorView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **dashboard**
> CampaignDashboardView dashboard(id)

Tableau de bord : créateurs par statut, budget engagé, séquestre, reach estimé, envois, progression

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.dashboard(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->dashboard: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**CampaignDashboardView**](CampaignDashboardView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **decline**
> OfferView decline(id)

Refuse l'offre : un remplaçant de Brand Fit proche est proposé dans la limite du budget restant

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.decline(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->decline: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**OfferView**](OfferView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deliverables**
> List<UgcDeliverableView> deliverables(id)

Contenus d'un créateur de campagne (les RAW restent cachés à la marque avant le paiement du créateur)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.deliverables(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->deliverables: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**List&lt;UgcDeliverableView&gt;**](UgcDeliverableView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **estimate**
> PlanView estimate(planRequest)

Assistant : complète nombre de créateurs, budget et reach estimé à partir d'une de ces grandeurs (sans enregistrer)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final PlanRequest planRequest = ; // PlanRequest | 

try {
    final response = api.estimate(planRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->estimate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **planRequest** | [**PlanRequest**](PlanRequest.md)|  | 

### Return type

[**PlanView**](PlanView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **generateBrief**
> UgcBriefView generateBrief(id)

Génère le brief de la campagne à partir de l'assistant (modifiable ensuite)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.generateBrief(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->generateBrief: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**UgcBriefView**](UgcBriefView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **history1**
> List<CampaignHistoryView> history1(id)

Historique des changements de statut

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.history1(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->history1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**List&lt;CampaignHistoryView&gt;**](CampaignHistoryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list**
> PageResponseCampaignSummaryView list(status, page, size, sort)

Mes campagnes (marque) ou toutes (admin), paginées, filtrables par statut

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final CampaignStatus status = ; // CampaignStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.list(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->list: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**CampaignStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseCampaignSummaryView**](PageResponseCampaignSummaryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myOffer**
> OfferView myOffer(id)

Une de mes offres de campagne (id = créateur de campagne) ; 404 si ce n'est pas la mienne ou si elle n'est pas envoyée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.myOffer(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->myOffer: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**OfferView**](OfferView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myOffers**
> PageResponseOfferView myOffers(status, page, size, sort)

Mes offres de campagne (envoyées), avec le brief, le prix et l'échéance

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final CreatorCampaignStatus status = ; // CreatorCampaignStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myOffers(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->myOffers: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**CreatorCampaignStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseOfferView**](PageResponseOfferView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myProfile**
> UgcProfileView myProfile()

Mon profil UGC (réseau, audience, tarif, scores calculés par la plateforme)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();

try {
    final response = api.myProfile();
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->myProfile: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**UgcProfileView**](UgcProfileView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **offers**
> OffersView offers(id, offersRequest)

Met les offres en file : une tâche les envoie à 50 par minute (bulk_offers_per_minute)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final OffersRequest offersRequest = ; // OffersRequest | 

try {
    final response = api.offers(id, offersRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->offers: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **offersRequest** | [**OffersRequest**](OffersRequest.md)|  | [optional] 

### Return type

[**OffersView**](OffersView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **open**
> DisputeView open(id, openDisputeRequest)

Ouvre un litige sur la part d'un créateur (marque de la campagne ou créateur concerné) : cette part est gelée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final OpenDisputeRequest openDisputeRequest = ; // OpenDisputeRequest | 

try {
    final response = api.open(id, openDisputeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->open: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **openDisputeRequest** | [**OpenDisputeRequest**](OpenDisputeRequest.md)|  | 

### Return type

[**DisputeView**](DisputeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pay**
> PayIntentView pay(id, idempotencyKey)

Dépôt unique de la marque (PaymentIntent) pour les créateurs qui ont accepté — Idempotency-Key obligatoire

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.pay(id, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->pay: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**PayIntentView**](PayIntentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **payment**
> CampaignPaymentView payment(id)

Dépôt de la campagne : statut, séquestre restant et une part par créateur

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.payment(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->payment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**CampaignPaymentView**](CampaignPaymentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **presign**
> PresignedUpload presign(id, presignRequest)

URL pré-signée (type et taille contrôlés) pour envoyer un contenu directement dans le stockage

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PresignRequest presignRequest = ; // PresignRequest | 

try {
    final response = api.presign(id, presignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->presign: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **presignRequest** | [**PresignRequest**](PresignRequest.md)|  | 

### Return type

[**PresignedUpload**](PresignedUpload.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **received**
> ShippingView received(id)

Confirme la réception du produit : le délai de livraison court à partir de ce moment

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.received(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->received: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**ShippingView**](ShippingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **requestRevision**
> UgcDeliverableView requestRevision(id, revisionRequest)

Demande une révision (plafond max_revisions_per_deliverable, sinon 422 REVISION_LIMIT_REACHED)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final RevisionRequest revisionRequest = ; // RevisionRequest | 

try {
    final response = api.requestRevision(id, revisionRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->requestRevision: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **revisionRequest** | [**RevisionRequest**](RevisionRequest.md)|  | 

### Return type

[**UgcDeliverableView**](UgcDeliverableView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **shipping**
> ShippingView shipping(id)

Envoi du produit : statut, suivi ; l'adresse n'est visible que du créateur et de la marque

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.shipping(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->shipping: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**ShippingView**](ShippingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **shortlist**
> ShortlistView shortlist(id, limit)

Shortlist triée par Brand Fit (créateurs vérifiés, disponibles, payables)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int limit = 56; // int | 

try {
    final response = api.shortlist(id, limit);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->shortlist: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **limit** | **int**|  | [optional] 

### Return type

[**ShortlistView**](ShortlistView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **submit**
> UgcDeliverableView submit(id, ugcDeliverableRequest)

Enregistre un contenu DRAFT, FINAL ou RAW déjà envoyé (un nouveau fichier n'est accepté qu'après une révision)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final UgcDeliverableRequest ugcDeliverableRequest = ; // UgcDeliverableRequest | 

try {
    final response = api.submit(id, ugcDeliverableRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->submit: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **ugcDeliverableRequest** | [**UgcDeliverableRequest**](UgcDeliverableRequest.md)|  | 

### Return type

[**UgcDeliverableView**](UgcDeliverableView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **taxonomy**
> TaxonomyView taxonomy()

Catégories et étiquettes (style, ton, format, personnalité) disponibles

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();

try {
    final response = api.taxonomy();
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->taxonomy: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**TaxonomyView**](TaxonomyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **update**
> CampaignView update(id, campaignRequest)

Modifie les réponses de l'assistant (statut SETUP uniquement)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final CampaignRequest campaignRequest = ; // CampaignRequest | 

try {
    final response = api.update(id, campaignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->update: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **campaignRequest** | [**CampaignRequest**](CampaignRequest.md)|  | 

### Return type

[**CampaignView**](CampaignView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateBrief**
> UgcBriefView updateBrief(id, briefUpdate)

Écrit ou corrige le brief (avant l'envoi des premières offres)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final BriefUpdate briefUpdate = ; // BriefUpdate | 

try {
    final response = api.updateBrief(id, briefUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->updateBrief: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **briefUpdate** | [**BriefUpdate**](BriefUpdate.md)|  | 

### Return type

[**UgcBriefView**](UgcBriefView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateProfile**
> UgcProfileView updateProfile(ugcProfileUpdate)

Crée ou met à jour mon profil UGC ; le tier (NANO à CELEB) est déduit des vues moyennes

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final UgcProfileUpdate ugcProfileUpdate = ; // UgcProfileUpdate | 

try {
    final response = api.updateProfile(ugcProfileUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->updateProfile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ugcProfileUpdate** | [**UgcProfileUpdate**](UgcProfileUpdate.md)|  | 

### Return type

[**UgcProfileView**](UgcProfileView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateShipping**
> ShippingView updateShipping(id, shippingUpdate)

Créateur : renseigne son adresse (chiffrée). Marque : renseigne transporteur et suivi (envoi), ou signale DELIVERED / LOST

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getUgcApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ShippingUpdate shippingUpdate = ; // ShippingUpdate | 

try {
    final response = api.updateShipping(id, shippingUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UgcApi->updateShipping: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **shippingUpdate** | [**ShippingUpdate**](ShippingUpdate.md)|  | 

### Return type

[**ShippingView**](ShippingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

