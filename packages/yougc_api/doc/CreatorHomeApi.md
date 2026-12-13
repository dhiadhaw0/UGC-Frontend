# yougc_api.api.CreatorHomeApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**creatorHome**](CreatorHomeApi.md#creatorhome) | **GET** /api/v1/creators/me/home | Accueil du créateur : marques ayant consulté son profil (anonyme, au-dessus d&#39;un seuil) et délai habituel de validation


# **creatorHome**
> CreatorHomeView creatorHome()

Accueil du créateur : marques ayant consulté son profil (anonyme, au-dessus d'un seuil) et délai habituel de validation

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorHomeApi();

try {
    final response = api.creatorHome();
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorHomeApi->creatorHome: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CreatorHomeView**](CreatorHomeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

