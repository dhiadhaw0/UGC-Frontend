# yougc_api.api.MeApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**me**](MeApi.md#me) | **GET** /api/v1/me | Compte de l&#39;utilisateur connecté
[**update1**](MeApi.md#update1) | **PUT** /api/v1/me | Met à jour les informations du compte (nom, téléphone, avatar)


# **me**
> UserView me()

Compte de l'utilisateur connecté

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getMeApi();

try {
    final response = api.me();
    print(response);
} catch on DioException (e) {
    print('Exception when calling MeApi->me: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**UserView**](UserView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **update1**
> UserView update1(updateMeRequest)

Met à jour les informations du compte (nom, téléphone, avatar)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getMeApi();
final UpdateMeRequest updateMeRequest = ; // UpdateMeRequest | 

try {
    final response = api.update1(updateMeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MeApi->update1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateMeRequest** | [**UpdateMeRequest**](UpdateMeRequest.md)|  | 

### Return type

[**UserView**](UserView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

