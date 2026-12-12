# yougc_api.api.BrandPublicPageApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**brandPublicJobs**](BrandPublicPageApi.md#brandpublicjobs) | **GET** /api/v1/brands/{brandId}/jobs | Historique public des missions d&#39;une marque (ouvertes et pourvues), de la plus récente à la plus ancienne
[**brandPublicPage**](BrandPublicPageApi.md#brandpublicpage) | **GET** /api/v1/brands/{brandId}/public | Page publique d&#39;une marque : identité, note, missions publiées et délai moyen de paiement


# **brandPublicJobs**
> PageResponseJobView brandPublicJobs(brandId, page, size, sort)

Historique public des missions d'une marque (ouvertes et pourvues), de la plus récente à la plus ancienne

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandPublicPageApi();
final String brandId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.brandPublicJobs(brandId, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandPublicPageApi->brandPublicJobs: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **brandId** | **String**|  | 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseJobView**](PageResponseJobView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **brandPublicPage**
> BrandPublicView brandPublicPage(brandId)

Page publique d'une marque : identité, note, missions publiées et délai moyen de paiement

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandPublicPageApi();
final String brandId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.brandPublicPage(brandId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandPublicPageApi->brandPublicPage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **brandId** | **String**|  | 

### Return type

[**BrandPublicView**](BrandPublicView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

