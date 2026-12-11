# yougc_api.api.PayoutAccountApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**startOnboarding**](PayoutAccountApi.md#startonboarding) | **POST** /api/v1/creators/me/payout-account | Crée le compte Stripe Connect si besoin et renvoie un lien d&#39;onboarding (KYC) à ouvrir
[**status**](PayoutAccountApi.md#status) | **GET** /api/v1/creators/me/payout-account | État du compte de paiement (rafraîchi depuis Stripe) : sans payoutsEnabled, le créateur ne peut pas être invité


# **startOnboarding**
> OnboardingLinkView startOnboarding()

Crée le compte Stripe Connect si besoin et renvoie un lien d'onboarding (KYC) à ouvrir

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPayoutAccountApi();

try {
    final response = api.startOnboarding();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PayoutAccountApi->startOnboarding: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**OnboardingLinkView**](OnboardingLinkView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **status**
> PayoutAccountView status()

État du compte de paiement (rafraîchi depuis Stripe) : sans payoutsEnabled, le créateur ne peut pas être invité

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPayoutAccountApi();

try {
    final response = api.status();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PayoutAccountApi->status: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**PayoutAccountView**](PayoutAccountView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

