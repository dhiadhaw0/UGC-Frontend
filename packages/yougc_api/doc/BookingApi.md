# yougc_api.api.BookingApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**accept1**](BookingApi.md#accept1) | **POST** /api/v1/bookings/{id}/members/{memberId}/accept | Le créateur invité accepte son invitation
[**cancel1**](BookingApi.md#cancel1) | **POST** /api/v1/bookings/{id}/cancel | Annule le booking (depuis PENDING ou CONFIRMED)
[**create2**](BookingApi.md#create2) | **POST** /api/v1/bookings | Crée le booking d&#39;une équipe ou d&#39;une proposition de campagne choisie (en-tête Idempotency-Key obligatoire)
[**decline1**](BookingApi.md#decline1) | **POST** /api/v1/bookings/{id}/members/{memberId}/decline | Le créateur invité refuse : un remplaçant (même rôle, même palier) est cherché
[**get2**](BookingApi.md#get2) | **GET** /api/v1/bookings/{id} | Détail d&#39;un booking (le créateur ne voit que son propre tarif)
[**history2**](BookingApi.md#history2) | **GET** /api/v1/bookings/{id}/history | Historique des changements de statut
[**list2**](BookingApi.md#list2) | **GET** /api/v1/bookings | Mes bookings (marque : les siens ; créateur : ceux où il est membre ; admin : tous) — paginés


# **accept1**
> BookingView accept1(id, memberId)

Le créateur invité accepte son invitation

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBookingApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String memberId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.accept1(id, memberId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BookingApi->accept1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **memberId** | **String**|  | 

### Return type

[**BookingView**](BookingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **cancel1**
> BookingView cancel1(id, cancelBookingRequest)

Annule le booking (depuis PENDING ou CONFIRMED)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBookingApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final CancelBookingRequest cancelBookingRequest = ; // CancelBookingRequest | 

try {
    final response = api.cancel1(id, cancelBookingRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BookingApi->cancel1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **cancelBookingRequest** | [**CancelBookingRequest**](CancelBookingRequest.md)|  | [optional] 

### Return type

[**BookingView**](BookingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **create2**
> BookingView create2(createBookingRequest, idempotencyKey)

Crée le booking d'une équipe ou d'une proposition de campagne choisie (en-tête Idempotency-Key obligatoire)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBookingApi();
final CreateBookingRequest createBookingRequest = ; // CreateBookingRequest | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.create2(createBookingRequest, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BookingApi->create2: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createBookingRequest** | [**CreateBookingRequest**](CreateBookingRequest.md)|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**BookingView**](BookingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **decline1**
> BookingView decline1(id, memberId)

Le créateur invité refuse : un remplaçant (même rôle, même palier) est cherché

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBookingApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String memberId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.decline1(id, memberId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BookingApi->decline1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **memberId** | **String**|  | 

### Return type

[**BookingView**](BookingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get2**
> BookingView get2(id)

Détail d'un booking (le créateur ne voit que son propre tarif)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBookingApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.get2(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BookingApi->get2: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**BookingView**](BookingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **history2**
> List<StatusHistoryView> history2(id)

Historique des changements de statut

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBookingApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.history2(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BookingApi->history2: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**List&lt;StatusHistoryView&gt;**](StatusHistoryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list2**
> PageResponseBookingSummaryView list2(status, page, size, sort)

Mes bookings (marque : les siens ; créateur : ceux où il est membre ; admin : tous) — paginés

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getBookingApi();
final BookingStatus status = ; // BookingStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.list2(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling BookingApi->list2: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**BookingStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseBookingSummaryView**](PageResponseBookingSummaryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

