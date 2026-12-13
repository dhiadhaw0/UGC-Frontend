# yougc_api.api.AdminHomeApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminHome**](AdminHomeApi.md#adminhome) | **GET** /api/v1/admin/home | Accueil de l&#39;administrateur : alertes (SUPER), finance, modération ou support selon son rôle, et courbes de croissance


# **adminHome**
> AdminHomeView adminHome()

Accueil de l'administrateur : alertes (SUPER), finance, modération ou support selon son rôle, et courbes de croissance

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAdminHomeApi();

try {
    final response = api.adminHome();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AdminHomeApi->adminHome: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**AdminHomeView**](AdminHomeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

