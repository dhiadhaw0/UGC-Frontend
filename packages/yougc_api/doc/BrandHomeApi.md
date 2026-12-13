# yougc_api.api.BrandHomeApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**brandHome**](BrandHomeApi.md#brandhome) | **GET** /api/v1/brands/me/home | Accueil de la marque : ce qui l&#39;attend, prochaine échéance, fonds en séquestre, campagne en cours et meilleur contenu


# **brandHome**
> BrandHomeView brandHome()

Accueil de la marque : ce qui l'attend, prochaine échéance, fonds en séquestre, campagne en cours et meilleur contenu

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBrandHomeApi();

try {
    final response = api.brandHome();
    print(response);
} catch on DioException (e) {
    print('Exception when calling BrandHomeApi->brandHome: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BrandHomeView**](BrandHomeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

