# yougc_api.api.BrandProfileApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**me2**](BrandProfileApi.md#me2) | **GET** /api/v1/brands/me | Profil de la marque connectée
[**update4**](BrandProfileApi.md#update4) | **PUT** /api/v1/brands/me | Met à jour le profil de la marque connectée


# **me2**
> BrandView me2()

Profil de la marque connectée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandProfileApi();

try {
    final response = api.me2();
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandProfileApi->me2: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BrandView**](BrandView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **update4**
> BrandView update4(brandUpdate)

Met à jour le profil de la marque connectée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandProfileApi();
final BrandUpdate brandUpdate = ; // BrandUpdate | 

try {
    final response = api.update4(brandUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandProfileApi->update4: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **brandUpdate** | [**BrandUpdate**](BrandUpdate.md)|  | 

### Return type

[**BrandView**](BrandView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

