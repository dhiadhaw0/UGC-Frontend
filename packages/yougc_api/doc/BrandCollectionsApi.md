# yougc_api.api.BrandCollectionsApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**addCreatorToList**](BrandCollectionsApi.md#addcreatortolist) | **PUT** /api/v1/brands/me/creator-lists/{listId}/creators/{creatorId} | Ajoute un créateur vérifié à une de mes listes (sans effet s&#39;il y est ; 422 LIST_FULL à 200)
[**addFavoriteCreator**](BrandCollectionsApi.md#addfavoritecreator) | **PUT** /api/v1/brands/me/favorites/{creatorId} | Ajoute un créateur vérifié aux favoris (sans effet s&#39;il y est déjà ; 422 FAVORITE_LIMIT_REACHED à 500)
[**createCreatorList**](BrandCollectionsApi.md#createcreatorlist) | **POST** /api/v1/brands/me/creator-lists | Crée une liste (409 LIST_NAME_TAKEN ; 422 LIST_LIMIT_REACHED à 20 listes)
[**creatorsOfList**](BrandCollectionsApi.md#creatorsoflist) | **GET** /api/v1/brands/me/creator-lists/{listId}/creators | Créateurs d&#39;une de mes listes, du plus récemment ajouté au plus ancien
[**deleteCreatorList**](BrandCollectionsApi.md#deletecreatorlist) | **DELETE** /api/v1/brands/me/creator-lists/{listId} | Supprime une de mes listes (404 si elle n&#39;est pas à moi)
[**myCreatorLists**](BrandCollectionsApi.md#mycreatorlists) | **GET** /api/v1/brands/me/creator-lists | Mes listes de créateurs, avec le nombre de créateurs de chacune
[**myFavoriteCreators**](BrandCollectionsApi.md#myfavoritecreators) | **GET** /api/v1/brands/me/favorites | Mes créateurs favoris, du plus récent au plus ancien
[**myFavoriteIds**](BrandCollectionsApi.md#myfavoriteids) | **GET** /api/v1/brands/me/favorite-ids | Identifiants de mes créateurs favoris (pour afficher le cœur)
[**recentlyViewedCreators**](BrandCollectionsApi.md#recentlyviewedcreators) | **GET** /api/v1/brands/me/recently-viewed | Créateurs que j&#39;ai consultés récemment, du plus récent au plus ancien (20 au plus)
[**recommendedCreators**](BrandCollectionsApi.md#recommendedcreators) | **GET** /api/v1/brands/me/recommended-creators | Créateurs recommandés (10 au plus) : mêmes métiers que mes favoris, consultations et réservations, les mieux notés
[**recordCreatorView**](BrandCollectionsApi.md#recordcreatorview) | **POST** /api/v1/brands/me/recently-viewed/{creatorId} | Note qu&#39;un créateur vérifié vient d&#39;être consulté (les 20 derniers sont gardés)
[**removeCreatorFromList**](BrandCollectionsApi.md#removecreatorfromlist) | **DELETE** /api/v1/brands/me/creator-lists/{listId}/creators/{creatorId} | Retire un créateur d&#39;une de mes listes (sans effet s&#39;il n&#39;y est pas)
[**removeFavoriteCreator**](BrandCollectionsApi.md#removefavoritecreator) | **DELETE** /api/v1/brands/me/favorites/{creatorId} | Retire un créateur des favoris (sans effet s&#39;il n&#39;y est pas)
[**renameCreatorList**](BrandCollectionsApi.md#renamecreatorlist) | **PUT** /api/v1/brands/me/creator-lists/{listId} | Renomme une de mes listes (404 si elle n&#39;est pas à moi)


# **addCreatorToList**
> addCreatorToList(listId, creatorId)

Ajoute un créateur vérifié à une de mes listes (sans effet s'il y est ; 422 LIST_FULL à 200)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final String listId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.addCreatorToList(listId, creatorId);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->addCreatorToList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listId** | **String**|  | 
 **creatorId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **addFavoriteCreator**
> addFavoriteCreator(creatorId)

Ajoute un créateur vérifié aux favoris (sans effet s'il y est déjà ; 422 FAVORITE_LIMIT_REACHED à 500)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.addFavoriteCreator(creatorId);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->addFavoriteCreator: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **creatorId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createCreatorList**
> CreatorListView createCreatorList(creatorListRequest)

Crée une liste (409 LIST_NAME_TAKEN ; 422 LIST_LIMIT_REACHED à 20 listes)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final CreatorListRequest creatorListRequest = ; // CreatorListRequest | 

try {
    final response = api.createCreatorList(creatorListRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->createCreatorList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **creatorListRequest** | [**CreatorListRequest**](CreatorListRequest.md)|  | 

### Return type

[**CreatorListView**](CreatorListView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **creatorsOfList**
> PageResponseCreatorSummaryView creatorsOfList(listId, page, size, sort)

Créateurs d'une de mes listes, du plus récemment ajouté au plus ancien

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final String listId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.creatorsOfList(listId, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->creatorsOfList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listId** | **String**|  | 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseCreatorSummaryView**](PageResponseCreatorSummaryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteCreatorList**
> deleteCreatorList(listId)

Supprime une de mes listes (404 si elle n'est pas à moi)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final String listId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteCreatorList(listId);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->deleteCreatorList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myCreatorLists**
> List<CreatorListView> myCreatorLists()

Mes listes de créateurs, avec le nombre de créateurs de chacune

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();

try {
    final response = api.myCreatorLists();
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->myCreatorLists: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;CreatorListView&gt;**](CreatorListView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myFavoriteCreators**
> PageResponseCreatorSummaryView myFavoriteCreators(page, size, sort)

Mes créateurs favoris, du plus récent au plus ancien

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myFavoriteCreators(page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->myFavoriteCreators: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseCreatorSummaryView**](PageResponseCreatorSummaryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myFavoriteIds**
> FavoriteIdsView myFavoriteIds()

Identifiants de mes créateurs favoris (pour afficher le cœur)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();

try {
    final response = api.myFavoriteIds();
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->myFavoriteIds: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**FavoriteIdsView**](FavoriteIdsView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **recentlyViewedCreators**
> List<CreatorSummaryView> recentlyViewedCreators()

Créateurs que j'ai consultés récemment, du plus récent au plus ancien (20 au plus)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();

try {
    final response = api.recentlyViewedCreators();
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->recentlyViewedCreators: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;CreatorSummaryView&gt;**](CreatorSummaryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **recommendedCreators**
> List<CreatorSummaryView> recommendedCreators()

Créateurs recommandés (10 au plus) : mêmes métiers que mes favoris, consultations et réservations, les mieux notés

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();

try {
    final response = api.recommendedCreators();
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->recommendedCreators: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;CreatorSummaryView&gt;**](CreatorSummaryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **recordCreatorView**
> recordCreatorView(creatorId)

Note qu'un créateur vérifié vient d'être consulté (les 20 derniers sont gardés)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.recordCreatorView(creatorId);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->recordCreatorView: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **creatorId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **removeCreatorFromList**
> removeCreatorFromList(listId, creatorId)

Retire un créateur d'une de mes listes (sans effet s'il n'y est pas)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final String listId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.removeCreatorFromList(listId, creatorId);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->removeCreatorFromList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listId** | **String**|  | 
 **creatorId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **removeFavoriteCreator**
> removeFavoriteCreator(creatorId)

Retire un créateur des favoris (sans effet s'il n'y est pas)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.removeFavoriteCreator(creatorId);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->removeFavoriteCreator: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **creatorId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **renameCreatorList**
> CreatorListView renameCreatorList(listId, creatorListRequest)

Renomme une de mes listes (404 si elle n'est pas à moi)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandCollectionsApi();
final String listId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final CreatorListRequest creatorListRequest = ; // CreatorListRequest | 

try {
    final response = api.renameCreatorList(listId, creatorListRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandCollectionsApi->renameCreatorList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listId** | **String**|  | 
 **creatorListRequest** | [**CreatorListRequest**](CreatorListRequest.md)|  | 

### Return type

[**CreatorListView**](CreatorListView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

