# yougc_api.api.CreatorProfileApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**addPortfolioItem**](CreatorProfileApi.md#addportfolioitem) | **POST** /api/v1/creators/me/portfolio | Ajoute au portfolio un fichier déjà envoyé via l&#39;URL pré-signée
[**byId**](CreatorProfileApi.md#byid) | **GET** /api/v1/creators/{id} | Profil d&#39;un créateur (visible s&#39;il est vérifié, ou pour son propriétaire / un admin)
[**deletePortfolioItem**](CreatorProfileApi.md#deleteportfolioitem) | **DELETE** /api/v1/creators/me/portfolio/{itemId} | Retire un élément du portfolio (suppression logique)
[**me1**](CreatorProfileApi.md#me1) | **GET** /api/v1/creators/me | Profil du créateur connecté
[**myEarnings**](CreatorProfileApi.md#myearnings) | **GET** /api/v1/creators/me/earnings | Gains du créateur connecté : totaux par devise (séquestre, versé, commission, remboursé) et liste paginée de ses parts
[**presign1**](CreatorProfileApi.md#presign1) | **POST** /api/v1/creators/me/portfolio/presign | URL pré-signée pour envoyer un fichier du portfolio directement dans le stockage
[**replaceAvailability**](CreatorProfileApi.md#replaceavailability) | **PUT** /api/v1/creators/me/availability | Remplace le calendrier de disponibilité et d&#39;indisponibilité
[**search**](CreatorProfileApi.md#search) | **GET** /api/v1/creators | Recherche de créateurs vérifiés (rôle, pays, palier, tarif, disponibilité) — paginée
[**update2**](CreatorProfileApi.md#update2) | **PUT** /api/v1/creators/me | Met à jour le profil du créateur connecté


# **addPortfolioItem**
> PortfolioItemView addPortfolioItem(portfolioItemCreate)

Ajoute au portfolio un fichier déjà envoyé via l'URL pré-signée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorProfileApi();
final PortfolioItemCreate portfolioItemCreate = ; // PortfolioItemCreate | 

try {
    final response = api.addPortfolioItem(portfolioItemCreate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorProfileApi->addPortfolioItem: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **portfolioItemCreate** | [**PortfolioItemCreate**](PortfolioItemCreate.md)|  | 

### Return type

[**PortfolioItemView**](PortfolioItemView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **byId**
> CreatorView byId(id)

Profil d'un créateur (visible s'il est vérifié, ou pour son propriétaire / un admin)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorProfileApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.byId(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorProfileApi->byId: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**CreatorView**](CreatorView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deletePortfolioItem**
> deletePortfolioItem(itemId)

Retire un élément du portfolio (suppression logique)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorProfileApi();
final String itemId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deletePortfolioItem(itemId);
} catch on DioException (e) {
    print('Exception when calling CreatorProfileApi->deletePortfolioItem: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **itemId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **me1**
> CreatorView me1()

Profil du créateur connecté

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorProfileApi();

try {
    final response = api.me1();
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorProfileApi->me1: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CreatorView**](CreatorView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myEarnings**
> EarningsView myEarnings(page, size, sort)

Gains du créateur connecté : totaux par devise (séquestre, versé, commission, remboursé) et liste paginée de ses parts

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorProfileApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myEarnings(page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorProfileApi->myEarnings: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**EarningsView**](EarningsView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **presign1**
> PresignedUpload presign1(presignRequest)

URL pré-signée pour envoyer un fichier du portfolio directement dans le stockage

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorProfileApi();
final PresignRequest presignRequest = ; // PresignRequest | 

try {
    final response = api.presign1(presignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorProfileApi->presign1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **presignRequest** | [**PresignRequest**](PresignRequest.md)|  | 

### Return type

[**PresignedUpload**](PresignedUpload.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **replaceAvailability**
> List<AvailabilityView> replaceAvailability(availabilityUpdate)

Remplace le calendrier de disponibilité et d'indisponibilité

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorProfileApi();
final AvailabilityUpdate availabilityUpdate = ; // AvailabilityUpdate | 

try {
    final response = api.replaceAvailability(availabilityUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorProfileApi->replaceAvailability: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **availabilityUpdate** | [**AvailabilityUpdate**](AvailabilityUpdate.md)|  | 

### Return type

[**List&lt;AvailabilityView&gt;**](AvailabilityView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **search**
> PageResponseCreatorSummaryView search(role, country, budgetTier, minRate, maxRate, available, availableFrom, availableTo, q, skill, language, sector, maxTurnaroundDays, minRating, badge, page, size, sort)

Recherche de créateurs vérifiés (rôle, pays, palier, tarif, disponibilité) — paginée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorProfileApi();
final CreativeRole role = ; // CreativeRole | 
final String country = country_example; // String | 
final BudgetTier budgetTier = ; // BudgetTier | 
final num minRate = 8.14; // num | 
final num maxRate = 8.14; // num | 
final bool available = true; // bool | 
final DateTime availableFrom = 2013-10-20; // DateTime | 
final DateTime availableTo = 2013-10-20; // DateTime | 
final String q = q_example; // String | 
final String skill = skill_example; // String | 
final String language = language_example; // String | 
final Sector sector = ; // Sector | 
final int maxTurnaroundDays = 56; // int | 
final num minRating = 8.14; // num | 
final CreatorBadge badge = ; // CreatorBadge | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.search(role, country, budgetTier, minRate, maxRate, available, availableFrom, availableTo, q, skill, language, sector, maxTurnaroundDays, minRating, badge, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorProfileApi->search: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **role** | [**CreativeRole**](.md)|  | [optional] 
 **country** | **String**|  | [optional] 
 **budgetTier** | [**BudgetTier**](.md)|  | [optional] 
 **minRate** | **num**|  | [optional] 
 **maxRate** | **num**|  | [optional] 
 **available** | **bool**|  | [optional] 
 **availableFrom** | **DateTime**|  | [optional] 
 **availableTo** | **DateTime**|  | [optional] 
 **q** | **String**|  | [optional] 
 **skill** | **String**|  | [optional] 
 **language** | **String**|  | [optional] 
 **sector** | [**Sector**](.md)|  | [optional] 
 **maxTurnaroundDays** | **int**|  | [optional] 
 **minRating** | **num**|  | [optional] 
 **badge** | [**CreatorBadge**](.md)|  | [optional] 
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

# **update2**
> CreatorView update2(creatorUpdate)

Met à jour le profil du créateur connecté

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorProfileApi();
final CreatorUpdate creatorUpdate = ; // CreatorUpdate | 

try {
    final response = api.update2(creatorUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorProfileApi->update2: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **creatorUpdate** | [**CreatorUpdate**](CreatorUpdate.md)|  | 

### Return type

[**CreatorView**](CreatorView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

