# yougc_api.api.PerformanceApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**brandPerformance**](PerformanceApi.md#brandperformance) | **GET** /api/v1/brands/me/performance | Performance de la marque : dépenses, historique mensuel, avis et comparaison des campagnes UGC (ROI, CPM, engagement)
[**creatorPerformance**](PerformanceApi.md#creatorperformance) | **GET** /api/v1/creators/me/performance | Performance du créateur : missions, gains nets par mois, avis et résultats de ses contenus de campagne


# **brandPerformance**
> BrandPerformanceView brandPerformance()

Performance de la marque : dépenses, historique mensuel, avis et comparaison des campagnes UGC (ROI, CPM, engagement)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPerformanceApi();

try {
    final response = api.brandPerformance();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PerformanceApi->brandPerformance: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BrandPerformanceView**](BrandPerformanceView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **creatorPerformance**
> CreatorPerformanceView creatorPerformance()

Performance du créateur : missions, gains nets par mois, avis et résultats de ses contenus de campagne

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPerformanceApi();

try {
    final response = api.creatorPerformance();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PerformanceApi->creatorPerformance: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CreatorPerformanceView**](CreatorPerformanceView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

