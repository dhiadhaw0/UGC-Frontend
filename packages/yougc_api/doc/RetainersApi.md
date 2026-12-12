# yougc_api.api.RetainersApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**acceptRetainer**](RetainersApi.md#acceptretainer) | **POST** /api/v1/retainers/{retainerId}/accept | Le créateur accepte : l&#39;engagement devient actif et la réservation du premier mois est créée si elle est due
[**declineRetainer**](RetainersApi.md#declineretainer) | **POST** /api/v1/retainers/{retainerId}/decline | Le créateur refuse la proposition
[**endRetainer**](RetainersApi.md#endretainer) | **POST** /api/v1/retainers/{retainerId}/end | Met fin à l&#39;engagement (marque ou créateur) : plus aucune réservation ne sera créée, l&#39;existant reste
[**myRetainers**](RetainersApi.md#myretainers) | **GET** /api/v1/retainers | Mes engagements mensuels (ceux de ma marque, ou ceux qui me concernent), du plus récent au plus ancien
[**proposeRetainer**](RetainersApi.md#proposeretainer) | **POST** /api/v1/retainers | Propose un engagement mensuel à un créateur vérifié
[**retainer**](RetainersApi.md#retainer) | **GET** /api/v1/retainers/{retainerId} | Un engagement et ses mensualités (404 pour un tiers)


# **acceptRetainer**
> RetainerView acceptRetainer(retainerId)

Le créateur accepte : l'engagement devient actif et la réservation du premier mois est créée si elle est due

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRetainersApi();
final String retainerId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.acceptRetainer(retainerId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RetainersApi->acceptRetainer: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **retainerId** | **String**|  | 

### Return type

[**RetainerView**](RetainerView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **declineRetainer**
> RetainerView declineRetainer(retainerId)

Le créateur refuse la proposition

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRetainersApi();
final String retainerId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.declineRetainer(retainerId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RetainersApi->declineRetainer: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **retainerId** | **String**|  | 

### Return type

[**RetainerView**](RetainerView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **endRetainer**
> RetainerView endRetainer(retainerId, retainerEndRequest)

Met fin à l'engagement (marque ou créateur) : plus aucune réservation ne sera créée, l'existant reste

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRetainersApi();
final String retainerId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final RetainerEndRequest retainerEndRequest = ; // RetainerEndRequest | 

try {
    final response = api.endRetainer(retainerId, retainerEndRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RetainersApi->endRetainer: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **retainerId** | **String**|  | 
 **retainerEndRequest** | [**RetainerEndRequest**](RetainerEndRequest.md)|  | [optional] 

### Return type

[**RetainerView**](RetainerView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myRetainers**
> PageResponseRetainerView myRetainers(status, page, size, sort)

Mes engagements mensuels (ceux de ma marque, ou ceux qui me concernent), du plus récent au plus ancien

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRetainersApi();
final RetainerStatus status = ; // RetainerStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myRetainers(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RetainersApi->myRetainers: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**RetainerStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseRetainerView**](PageResponseRetainerView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **proposeRetainer**
> RetainerView proposeRetainer(retainerProposeRequest)

Propose un engagement mensuel à un créateur vérifié

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRetainersApi();
final RetainerProposeRequest retainerProposeRequest = ; // RetainerProposeRequest | 

try {
    final response = api.proposeRetainer(retainerProposeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RetainersApi->proposeRetainer: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **retainerProposeRequest** | [**RetainerProposeRequest**](RetainerProposeRequest.md)|  | 

### Return type

[**RetainerView**](RetainerView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retainer**
> RetainerView retainer(retainerId)

Un engagement et ses mensualités (404 pour un tiers)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRetainersApi();
final String retainerId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.retainer(retainerId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RetainersApi->retainer: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **retainerId** | **String**|  | 

### Return type

[**RetainerView**](RetainerView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

