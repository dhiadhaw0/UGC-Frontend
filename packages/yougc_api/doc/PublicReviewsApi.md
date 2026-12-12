# yougc_api.api.PublicReviewsApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**brandReviews**](PublicReviewsApi.md#brandreviews) | **GET** /api/v1/brands/{brandId}/reviews | Avis reçus par une marque (donnés par les créateurs), du plus récent au plus ancien, avec sa réponse
[**creatorReviews**](PublicReviewsApi.md#creatorreviews) | **GET** /api/v1/creators/{creatorId}/reviews | Avis reçus par un créateur (profil visible seulement), du plus récent au plus ancien, avec sa réponse
[**replyToReview**](PublicReviewsApi.md#replytoreview) | **POST** /api/v1/reviews/{reviewId}/reply | Répond une fois à un avis reçu (créateur ou marque évalué ; 409 REVIEW_ALREADY_REPLIED ensuite)


# **brandReviews**
> PageResponsePublicReviewView brandReviews(brandId, page, size, sort)

Avis reçus par une marque (donnés par les créateurs), du plus récent au plus ancien, avec sa réponse

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPublicReviewsApi();
final String brandId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.brandReviews(brandId, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PublicReviewsApi->brandReviews: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **brandId** | **String**|  | 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponsePublicReviewView**](PageResponsePublicReviewView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **creatorReviews**
> PageResponsePublicReviewView creatorReviews(creatorId, page, size, sort)

Avis reçus par un créateur (profil visible seulement), du plus récent au plus ancien, avec sa réponse

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPublicReviewsApi();
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.creatorReviews(creatorId, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PublicReviewsApi->creatorReviews: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **creatorId** | **String**|  | 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponsePublicReviewView**](PageResponsePublicReviewView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **replyToReview**
> PublicReviewView replyToReview(reviewId, reviewReplyRequest)

Répond une fois à un avis reçu (créateur ou marque évalué ; 409 REVIEW_ALREADY_REPLIED ensuite)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getPublicReviewsApi();
final String reviewId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ReviewReplyRequest reviewReplyRequest = ; // ReviewReplyRequest | 

try {
    final response = api.replyToReview(reviewId, reviewReplyRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PublicReviewsApi->replyToReview: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **reviewId** | **String**|  | 
 **reviewReplyRequest** | [**ReviewReplyRequest**](ReviewReplyRequest.md)|  | 

### Return type

[**PublicReviewView**](PublicReviewView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

