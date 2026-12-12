# yougc_api.api.RewardsApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminPromoCodes**](RewardsApi.md#adminpromocodes) | **GET** /api/v1/admin/promo-codes | Tous les codes promo, avec leur nombre d&#39;utilisations
[**adminReferrals**](RewardsApi.md#adminreferrals) | **GET** /api/v1/admin/referrals | Les 100 derniers parrainages (parrain, filleul, récompensé ou non)
[**applyReferralCode**](RewardsApi.md#applyreferralcode) | **POST** /api/v1/brands/me/referral/apply | Déclare mon parrain avec son code, avant mon premier paiement ; une seule fois, jamais avec mon propre code
[**createPromoCode**](RewardsApi.md#createpromocode) | **POST** /api/v1/admin/promo-codes | Crée un code promo (409 PROMO_CODE_TAKEN si le code existe)
[**myRewards**](RewardsApi.md#myrewards) | **GET** /api/v1/brands/me/rewards | Mes avantages : taux de commission appliqué aujourd&#39;hui, remises accordées, mon code de parrainage
[**redeemPromoCode**](RewardsApi.md#redeempromocode) | **POST** /api/v1/brands/me/promo-codes/redeem | Active un code promo (remise de commission pour une durée) ; un code ne sert qu&#39;une fois par marque
[**updatePromoCode**](RewardsApi.md#updatepromocode) | **PUT** /api/v1/admin/promo-codes/{promoId} | Modifie ou désactive un code (jamais le code lui-même) ; les remises déjà accordées gardent leur taux


# **adminPromoCodes**
> List<PromoCodeView> adminPromoCodes()

Tous les codes promo, avec leur nombre d'utilisations

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRewardsApi();

try {
    final response = api.adminPromoCodes();
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardsApi->adminPromoCodes: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;PromoCodeView&gt;**](PromoCodeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminReferrals**
> List<ReferralRow> adminReferrals()

Les 100 derniers parrainages (parrain, filleul, récompensé ou non)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRewardsApi();

try {
    final response = api.adminReferrals();
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardsApi->adminReferrals: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;ReferralRow&gt;**](ReferralRow.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **applyReferralCode**
> MyRewardsView applyReferralCode(referralApplyRequest)

Déclare mon parrain avec son code, avant mon premier paiement ; une seule fois, jamais avec mon propre code

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRewardsApi();
final ReferralApplyRequest referralApplyRequest = ; // ReferralApplyRequest | 

try {
    final response = api.applyReferralCode(referralApplyRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardsApi->applyReferralCode: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **referralApplyRequest** | [**ReferralApplyRequest**](ReferralApplyRequest.md)|  | 

### Return type

[**MyRewardsView**](MyRewardsView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createPromoCode**
> PromoCodeView createPromoCode(promoCodeRequest)

Crée un code promo (409 PROMO_CODE_TAKEN si le code existe)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRewardsApi();
final PromoCodeRequest promoCodeRequest = ; // PromoCodeRequest | 

try {
    final response = api.createPromoCode(promoCodeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardsApi->createPromoCode: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **promoCodeRequest** | [**PromoCodeRequest**](PromoCodeRequest.md)|  | 

### Return type

[**PromoCodeView**](PromoCodeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myRewards**
> MyRewardsView myRewards()

Mes avantages : taux de commission appliqué aujourd'hui, remises accordées, mon code de parrainage

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRewardsApi();

try {
    final response = api.myRewards();
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardsApi->myRewards: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**MyRewardsView**](MyRewardsView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **redeemPromoCode**
> MyRewardsView redeemPromoCode(promoRedeemRequest)

Active un code promo (remise de commission pour une durée) ; un code ne sert qu'une fois par marque

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRewardsApi();
final PromoRedeemRequest promoRedeemRequest = ; // PromoRedeemRequest | 

try {
    final response = api.redeemPromoCode(promoRedeemRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardsApi->redeemPromoCode: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **promoRedeemRequest** | [**PromoRedeemRequest**](PromoRedeemRequest.md)|  | 

### Return type

[**MyRewardsView**](MyRewardsView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updatePromoCode**
> PromoCodeView updatePromoCode(promoId, promoCodeRequest)

Modifie ou désactive un code (jamais le code lui-même) ; les remises déjà accordées gardent leur taux

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getRewardsApi();
final String promoId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PromoCodeRequest promoCodeRequest = ; // PromoCodeRequest | 

try {
    final response = api.updatePromoCode(promoId, promoCodeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling RewardsApi->updatePromoCode: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **promoId** | **String**|  | 
 **promoCodeRequest** | [**PromoCodeRequest**](PromoCodeRequest.md)|  | 

### Return type

[**PromoCodeView**](PromoCodeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

