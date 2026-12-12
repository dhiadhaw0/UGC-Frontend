# yougc_api.api.GratuitiesApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**bookingGratuities**](GratuitiesApi.md#bookinggratuities) | **GET** /api/v1/bookings/{bookingId}/gratuities | Les pourboires et bonus d&#39;une réservation (la marque les voit tous, un créateur seulement les siens)
[**gratuity**](GratuitiesApi.md#gratuity) | **GET** /api/v1/gratuities/{gratuityId} | Un pourboire ou un bonus : statut du paiement (PAID quand il est versé) ; 404 pour un tiers
[**payGratuity**](GratuitiesApi.md#paygratuity) | **POST** /api/v1/bookings/{bookingId}/gratuities | Crée un pourboire ou un bonus pour un créateur d&#39;une réservation terminée et renvoie le client_secret — Idempotency-Key obligatoire


# **bookingGratuities**
> List<GratuityView> bookingGratuities(bookingId)

Les pourboires et bonus d'une réservation (la marque les voit tous, un créateur seulement les siens)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGratuitiesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.bookingGratuities(bookingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GratuitiesApi->bookingGratuities: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 

### Return type

[**List&lt;GratuityView&gt;**](GratuityView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **gratuity**
> GratuityView gratuity(gratuityId)

Un pourboire ou un bonus : statut du paiement (PAID quand il est versé) ; 404 pour un tiers

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGratuitiesApi();
final String gratuityId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.gratuity(gratuityId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GratuitiesApi->gratuity: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **gratuityId** | **String**|  | 

### Return type

[**GratuityView**](GratuityView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **payGratuity**
> GratuityPayView payGratuity(bookingId, gratuityCreateRequest, idempotencyKey)

Crée un pourboire ou un bonus pour un créateur d'une réservation terminée et renvoie le client_secret — Idempotency-Key obligatoire

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getGratuitiesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final GratuityCreateRequest gratuityCreateRequest = ; // GratuityCreateRequest | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.payGratuity(bookingId, gratuityCreateRequest, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling GratuitiesApi->payGratuity: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **gratuityCreateRequest** | [**GratuityCreateRequest**](GratuityCreateRequest.md)|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**GratuityPayView**](GratuityPayView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

