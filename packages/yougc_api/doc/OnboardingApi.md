# yougc_api.api.OnboardingApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**onboardingChecklist**](OnboardingApi.md#onboardingchecklist) | **GET** /api/v1/onboarding | Checklist d&#39;accueil du compte courant (étapes faites ou à faire, calculées par le serveur)


# **onboardingChecklist**
> OnboardingChecklist onboardingChecklist()

Checklist d'accueil du compte courant (étapes faites ou à faire, calculées par le serveur)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getOnboardingApi();

try {
    final response = api.onboardingChecklist();
    print(response);
} catch on DioException (e) {
    print('Exception when calling OnboardingApi->onboardingChecklist: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**OnboardingChecklist**](OnboardingChecklist.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

