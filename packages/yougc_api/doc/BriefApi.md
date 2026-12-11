# yougc_api.api.BriefApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create1**](BriefApi.md#create1) | **POST** /api/v1/briefs | Crée un brief en brouillon (les réponses peuvent être partielles)
[**get1**](BriefApi.md#get1) | **GET** /api/v1/briefs/{id} | Un brief de la marque connectée
[**list1**](BriefApi.md#list1) | **GET** /api/v1/briefs | Briefs de la marque connectée, filtrables par statut — paginés
[**submit1**](BriefApi.md#submit1) | **POST** /api/v1/briefs/{id}/submit | Soumet le brief (DRAFT → SUBMITTED) après validation de la complétude et du budget
[**update3**](BriefApi.md#update3) | **PUT** /api/v1/briefs/{id} | Sauvegarde une étape du brouillon : les champs fournis remplacent les anciens, les absents sont conservés


# **create1**
> BriefView create1(briefRequest)

Crée un brief en brouillon (les réponses peuvent être partielles)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBriefApi();
final BriefRequest briefRequest = ; // BriefRequest | 

try {
    final response = api.create1(briefRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BriefApi->create1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **briefRequest** | [**BriefRequest**](BriefRequest.md)|  | 

### Return type

[**BriefView**](BriefView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get1**
> BriefView get1(id)

Un brief de la marque connectée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBriefApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.get1(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BriefApi->get1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**BriefView**](BriefView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list1**
> PageResponseBriefView list1(status, page, size, sort)

Briefs de la marque connectée, filtrables par statut — paginés

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBriefApi();
final BriefStatus status = ; // BriefStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.list1(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BriefApi->list1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**BriefStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseBriefView**](PageResponseBriefView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **submit1**
> BriefView submit1(id)

Soumet le brief (DRAFT → SUBMITTED) après validation de la complétude et du budget

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBriefApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.submit1(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BriefApi->submit1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**BriefView**](BriefView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **update3**
> BriefView update3(id, briefRequest)

Sauvegarde une étape du brouillon : les champs fournis remplacent les anciens, les absents sont conservés

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBriefApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final BriefRequest briefRequest = ; // BriefRequest | 

try {
    final response = api.update3(id, briefRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BriefApi->update3: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **briefRequest** | [**BriefRequest**](BriefRequest.md)|  | 

### Return type

[**BriefView**](BriefView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

