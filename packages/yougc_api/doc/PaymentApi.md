# yougc_api.api.PaymentApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**pay1**](PaymentApi.md#pay1) | **POST** /api/v1/bookings/{bookingId}/pay | Crée le PaymentIntent Stripe (une fois tous les membres acceptés) et renvoie le client_secret — Idempotency-Key obligatoire
[**payment1**](PaymentApi.md#payment1) | **GET** /api/v1/bookings/{bookingId}/payment | Paiement du booking : statut, séquestre restant, parts (un créateur ne voit que la sienne)
[**refund**](PaymentApi.md#refund) | **POST** /api/v1/bookings/{bookingId}/refund | Remboursement total (sans montant) ou partiel de ce qui reste en séquestre — Idempotency-Key obligatoire


# **pay1**
> PayIntentView pay1(bookingId, idempotencyKey)

Crée le PaymentIntent Stripe (une fois tous les membres acceptés) et renvoie le client_secret — Idempotency-Key obligatoire

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPaymentApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.pay1(bookingId, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PaymentApi->pay1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**PayIntentView**](PayIntentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **payment1**
> PaymentView payment1(bookingId)

Paiement du booking : statut, séquestre restant, parts (un créateur ne voit que la sienne)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPaymentApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.payment1(bookingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PaymentApi->payment1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 

### Return type

[**PaymentView**](PaymentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **refund**
> RefundView refund(bookingId, idempotencyKey, refundRequest)

Remboursement total (sans montant) ou partiel de ce qui reste en séquestre — Idempotency-Key obligatoire

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPaymentApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String idempotencyKey = idempotencyKey_example; // String | 
final RefundRequest refundRequest = ; // RefundRequest | 

try {
    final response = api.refund(bookingId, idempotencyKey, refundRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PaymentApi->refund: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **idempotencyKey** | **String**|  | [optional] 
 **refundRequest** | [**RefundRequest**](RefundRequest.md)|  | [optional] 

### Return type

[**RefundView**](RefundView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

