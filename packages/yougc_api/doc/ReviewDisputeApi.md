# yougc_api.api.ReviewDisputeApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**bookingDisputes**](ReviewDisputeApi.md#bookingdisputes) | **GET** /api/v1/bookings/{bookingId}/disputes | Litiges de ce booking, du plus récent au plus ancien (marque, créateurs de l&#39;équipe, admin)
[**bookingReviews**](ReviewDisputeApi.md#bookingreviews) | **GET** /api/v1/bookings/{bookingId}/reviews | Avis de ce booking écrits ou reçus par l&#39;appelant (l&#39;admin voit tout)
[**openDispute**](ReviewDisputeApi.md#opendispute) | **POST** /api/v1/bookings/{bookingId}/disputes | Ouvre un litige (depuis IN_PROGRESS ou DELIVERED) : le booking passe DISPUTED et les fonds sont gelés
[**review**](ReviewDisputeApi.md#review) | **POST** /api/v1/bookings/{bookingId}/reviews | Avis après COMPLETED : la marque note un créateur (creatorId), un créateur note la marque


# **bookingDisputes**
> List<DisputeView> bookingDisputes(bookingId)

Litiges de ce booking, du plus récent au plus ancien (marque, créateurs de l'équipe, admin)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getReviewDisputeApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.bookingDisputes(bookingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ReviewDisputeApi->bookingDisputes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 

### Return type

[**List&lt;DisputeView&gt;**](DisputeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bookingReviews**
> List<ReviewView> bookingReviews(bookingId)

Avis de ce booking écrits ou reçus par l'appelant (l'admin voit tout)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getReviewDisputeApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.bookingReviews(bookingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ReviewDisputeApi->bookingReviews: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 

### Return type

[**List&lt;ReviewView&gt;**](ReviewView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **openDispute**
> DisputeView openDispute(bookingId, openDisputeRequest)

Ouvre un litige (depuis IN_PROGRESS ou DELIVERED) : le booking passe DISPUTED et les fonds sont gelés

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getReviewDisputeApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final OpenDisputeRequest openDisputeRequest = ; // OpenDisputeRequest | 

try {
    final response = api.openDispute(bookingId, openDisputeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ReviewDisputeApi->openDispute: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **openDisputeRequest** | [**OpenDisputeRequest**](OpenDisputeRequest.md)|  | 

### Return type

[**DisputeView**](DisputeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **review**
> ReviewView review(bookingId, reviewRequest)

Avis après COMPLETED : la marque note un créateur (creatorId), un créateur note la marque

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getReviewDisputeApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ReviewRequest reviewRequest = ; // ReviewRequest | 

try {
    final response = api.review(bookingId, reviewRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ReviewDisputeApi->review: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **reviewRequest** | [**ReviewRequest**](ReviewRequest.md)|  | 

### Return type

[**ReviewView**](ReviewView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

