# yougc_api.api.SubscriptionsApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminPlans**](SubscriptionsApi.md#adminplans) | **GET** /api/v1/admin/subscription-plans | Toutes les formules, y compris désactivées
[**brandSubscriptions**](SubscriptionsApi.md#brandsubscriptions) | **GET** /api/v1/admin/brand-subscriptions | Les abonnements des marques, du plus récent au plus ancien (filtre par statut)
[**createSubscriptionPlan**](SubscriptionsApi.md#createsubscriptionplan) | **POST** /api/v1/admin/subscription-plans | Crée une formule (code unique, prix mensuel, taux de commission appliqué aux paiements de la marque abonnée)
[**mySubscription**](SubscriptionsApi.md#mysubscription) | **GET** /api/v1/brands/me/subscription | Ma formule en cours, la période déjà payée d&#39;avance et le taux de commission réellement appliqué (comparé au taux standard)
[**offeredPlans**](SubscriptionsApi.md#offeredplans) | **GET** /api/v1/subscription-plans | Les formules proposées aux marques (actives seulement) : prix mensuel et taux de commission appliqué
[**subscribeToPlan**](SubscriptionsApi.md#subscribetoplan) | **POST** /api/v1/brands/me/subscription | Souscrit ou renouvelle une formule pour un mois et renvoie le client_secret — Idempotency-Key obligatoire
[**subscriptionPeriod**](SubscriptionsApi.md#subscriptionperiod) | **GET** /api/v1/subscriptions/{subscriptionId} | Une période d&#39;abonnement : statut (ACTIVE quand le paiement est reçu) ; 404 pour une autre marque
[**updateSubscriptionPlan**](SubscriptionsApi.md#updatesubscriptionplan) | **PUT** /api/v1/admin/subscription-plans/{planId} | Modifie ou désactive une formule ; les périodes déjà payées gardent leur prix et leur taux


# **adminPlans**
> List<SubscriptionPlanView> adminPlans()

Toutes les formules, y compris désactivées

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSubscriptionsApi();

try {
    final response = api.adminPlans();
    print(response);
} catch on DioException (e) {
    print('Exception when calling SubscriptionsApi->adminPlans: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;SubscriptionPlanView&gt;**](SubscriptionPlanView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **brandSubscriptions**
> PageResponseBrandSubscriptionRow brandSubscriptions(status, page, size, sort)

Les abonnements des marques, du plus récent au plus ancien (filtre par statut)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSubscriptionsApi();
final SubscriptionStatus status = ; // SubscriptionStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.brandSubscriptions(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SubscriptionsApi->brandSubscriptions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**SubscriptionStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseBrandSubscriptionRow**](PageResponseBrandSubscriptionRow.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createSubscriptionPlan**
> SubscriptionPlanView createSubscriptionPlan(subscriptionPlanCreateRequest)

Crée une formule (code unique, prix mensuel, taux de commission appliqué aux paiements de la marque abonnée)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSubscriptionsApi();
final SubscriptionPlanCreateRequest subscriptionPlanCreateRequest = ; // SubscriptionPlanCreateRequest | 

try {
    final response = api.createSubscriptionPlan(subscriptionPlanCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SubscriptionsApi->createSubscriptionPlan: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **subscriptionPlanCreateRequest** | [**SubscriptionPlanCreateRequest**](SubscriptionPlanCreateRequest.md)|  | 

### Return type

[**SubscriptionPlanView**](SubscriptionPlanView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mySubscription**
> MySubscriptionView mySubscription()

Ma formule en cours, la période déjà payée d'avance et le taux de commission réellement appliqué (comparé au taux standard)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSubscriptionsApi();

try {
    final response = api.mySubscription();
    print(response);
} catch on DioException (e) {
    print('Exception when calling SubscriptionsApi->mySubscription: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**MySubscriptionView**](MySubscriptionView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **offeredPlans**
> List<SubscriptionPlanView> offeredPlans()

Les formules proposées aux marques (actives seulement) : prix mensuel et taux de commission appliqué

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSubscriptionsApi();

try {
    final response = api.offeredPlans();
    print(response);
} catch on DioException (e) {
    print('Exception when calling SubscriptionsApi->offeredPlans: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;SubscriptionPlanView&gt;**](SubscriptionPlanView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **subscribeToPlan**
> SubscriptionPayView subscribeToPlan(subscribeRequest, idempotencyKey)

Souscrit ou renouvelle une formule pour un mois et renvoie le client_secret — Idempotency-Key obligatoire

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSubscriptionsApi();
final SubscribeRequest subscribeRequest = ; // SubscribeRequest | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.subscribeToPlan(subscribeRequest, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SubscriptionsApi->subscribeToPlan: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **subscribeRequest** | [**SubscribeRequest**](SubscribeRequest.md)|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**SubscriptionPayView**](SubscriptionPayView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **subscriptionPeriod**
> SubscriptionView subscriptionPeriod(subscriptionId)

Une période d'abonnement : statut (ACTIVE quand le paiement est reçu) ; 404 pour une autre marque

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSubscriptionsApi();
final String subscriptionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.subscriptionPeriod(subscriptionId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SubscriptionsApi->subscriptionPeriod: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **subscriptionId** | **String**|  | 

### Return type

[**SubscriptionView**](SubscriptionView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateSubscriptionPlan**
> SubscriptionPlanView updateSubscriptionPlan(planId, subscriptionPlanUpdateRequest)

Modifie ou désactive une formule ; les périodes déjà payées gardent leur prix et leur taux

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSubscriptionsApi();
final String planId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final SubscriptionPlanUpdateRequest subscriptionPlanUpdateRequest = ; // SubscriptionPlanUpdateRequest | 

try {
    final response = api.updateSubscriptionPlan(planId, subscriptionPlanUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SubscriptionsApi->updateSubscriptionPlan: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **planId** | **String**|  | 
 **subscriptionPlanUpdateRequest** | [**SubscriptionPlanUpdateRequest**](SubscriptionPlanUpdateRequest.md)|  | 

### Return type

[**SubscriptionPlanView**](SubscriptionPlanView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

