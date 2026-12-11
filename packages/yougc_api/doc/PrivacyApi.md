# yougc_api.api.PrivacyApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**callExport**](PrivacyApi.md#callexport) | **GET** /api/v1/me/export | Droit d&#39;accès : toutes mes données personnelles en JSON (profil, scores, messages, adresses, historique...)
[**erase**](PrivacyApi.md#erase) | **POST** /api/v1/me/erasure | Droit à l&#39;effacement : anonymise mon compte (refusé tant qu&#39;un engagement est en cours) ; mot de passe requis


# **callExport**
> Object callExport()

Droit d'accès : toutes mes données personnelles en JSON (profil, scores, messages, adresses, historique...)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPrivacyApi();

try {
    final response = api.callExport();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PrivacyApi->callExport: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**Object**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **erase**
> erase(erasureRequest)

Droit à l'effacement : anonymise mon compte (refusé tant qu'un engagement est en cours) ; mot de passe requis

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPrivacyApi();
final ErasureRequest erasureRequest = ; // ErasureRequest | 

try {
    api.erase(erasureRequest);
} catch on DioException (e) {
    print('Exception when calling PrivacyApi->erase: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **erasureRequest** | [**ErasureRequest**](ErasureRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

