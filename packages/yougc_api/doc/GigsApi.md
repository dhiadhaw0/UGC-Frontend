# yougc_api.api.GigsApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**archiveGig**](GigsApi.md#archivegig) | **POST** /api/v1/gigs/{id}/archive | Archive un service (définitif)
[**browseGigs**](GigsApi.md#browsegigs) | **GET** /api/v1/gigs | Catalogue des services publiés de créateurs vérifiés (filtres : rôle, catégorie, texte, prix maximum, créateur)
[**createGig**](GigsApi.md#creategig) | **POST** /api/v1/gigs | Crée un service au forfait (brouillon) avec 1 à 3 formules
[**getGig**](GigsApi.md#getgig) | **GET** /api/v1/gigs/{id} | Détail d&#39;un service : publié (tous), sinon son auteur ou l&#39;admin
[**myGigs**](GigsApi.md#mygigs) | **GET** /api/v1/creators/me/gigs | Mes services (créateur), tous statuts
[**orderGig**](GigsApi.md#ordergig) | **POST** /api/v1/gigs/{id}/orders | Commande une formule : crée la réservation directe, à payer ensuite (en-tête Idempotency-Key obligatoire)
[**pauseGig**](GigsApi.md#pausegig) | **POST** /api/v1/gigs/{id}/pause | Met un service en pause : plus de nouvelles commandes
[**publishGig**](GigsApi.md#publishgig) | **POST** /api/v1/gigs/{id}/publish | Publie (ou republie après une pause) un service : créateur vérifié
[**updateGig**](GigsApi.md#updategig) | **PUT** /api/v1/gigs/{id} | Modifie un service et ses formules


# **archiveGig**
> GigView archiveGig(id)

Archive un service (définitif)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGigsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.archiveGig(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GigsApi->archiveGig: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**GigView**](GigView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **browseGigs**
> PageResponseGigView browseGigs(role, category, q, maxPrice, creatorId, page, size, sort)

Catalogue des services publiés de créateurs vérifiés (filtres : rôle, catégorie, texte, prix maximum, créateur)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGigsApi();
final CreativeRole role = ; // CreativeRole | 
final ProductionCategory category = ; // ProductionCategory | 
final String q = q_example; // String | 
final num maxPrice = 8.14; // num | 
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.browseGigs(role, category, q, maxPrice, creatorId, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GigsApi->browseGigs: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **role** | [**CreativeRole**](.md)|  | [optional] 
 **category** | [**ProductionCategory**](.md)|  | [optional] 
 **q** | **String**|  | [optional] 
 **maxPrice** | **num**|  | [optional] 
 **creatorId** | **String**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseGigView**](PageResponseGigView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createGig**
> GigView createGig(gigRequest)

Crée un service au forfait (brouillon) avec 1 à 3 formules

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGigsApi();
final GigRequest gigRequest = ; // GigRequest | 

try {
    final response = api.createGig(gigRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GigsApi->createGig: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **gigRequest** | [**GigRequest**](GigRequest.md)|  | 

### Return type

[**GigView**](GigView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getGig**
> GigView getGig(id)

Détail d'un service : publié (tous), sinon son auteur ou l'admin

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGigsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.getGig(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GigsApi->getGig: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**GigView**](GigView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myGigs**
> PageResponseGigView myGigs(status, page, size, sort)

Mes services (créateur), tous statuts

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGigsApi();
final GigStatus status = ; // GigStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myGigs(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GigsApi->myGigs: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**GigStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseGigView**](PageResponseGigView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **orderGig**
> GigOrderView orderGig(id, orderGigRequest, idempotencyKey)

Commande une formule : crée la réservation directe, à payer ensuite (en-tête Idempotency-Key obligatoire)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGigsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final OrderGigRequest orderGigRequest = ; // OrderGigRequest | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.orderGig(id, orderGigRequest, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GigsApi->orderGig: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **orderGigRequest** | [**OrderGigRequest**](OrderGigRequest.md)|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**GigOrderView**](GigOrderView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pauseGig**
> GigView pauseGig(id)

Met un service en pause : plus de nouvelles commandes

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGigsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.pauseGig(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GigsApi->pauseGig: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**GigView**](GigView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **publishGig**
> GigView publishGig(id)

Publie (ou republie après une pause) un service : créateur vérifié

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGigsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.publishGig(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GigsApi->publishGig: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**GigView**](GigView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateGig**
> GigView updateGig(id, gigRequest)

Modifie un service et ses formules

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGigsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final GigRequest gigRequest = ; // GigRequest | 

try {
    final response = api.updateGig(id, gigRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GigsApi->updateGig: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **gigRequest** | [**GigRequest**](GigRequest.md)|  | 

### Return type

[**GigView**](GigView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

