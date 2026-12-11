# yougc_api.api.QuotesApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**acceptQuote**](QuotesApi.md#acceptquote) | **POST** /api/v1/quotes/{id}/accept | La marque accepte l&#39;offre : crée la réservation directe (en-tête Idempotency-Key obligatoire)
[**declineQuote**](QuotesApi.md#declinequote) | **POST** /api/v1/quotes/{id}/decline | Le créateur décline la demande ou l&#39;offre ; la marque décline l&#39;offre reçue
[**getQuote**](QuotesApi.md#getquote) | **GET** /api/v1/quotes/{id} | Détail d&#39;un devis (la marque et le créateur concernés)
[**listQuotes**](QuotesApi.md#listquotes) | **GET** /api/v1/quotes | Mes devis (marque : ceux que j&#39;ai demandés ; créateur : ceux que j&#39;ai reçus)
[**offerQuote**](QuotesApi.md#offerquote) | **POST** /api/v1/quotes/{id}/offer | Le créateur chiffre sa réponse (prix, délai, validité), ou la révise après discussion
[**requestQuote**](QuotesApi.md#requestquote) | **POST** /api/v1/quotes | Demande un devis à un créateur vérifié : une conversation s&#39;ouvre pour négocier
[**withdrawQuote**](QuotesApi.md#withdrawquote) | **POST** /api/v1/quotes/{id}/withdraw | La marque retire sa demande


# **acceptQuote**
> QuoteView acceptQuote(id, idempotencyKey)

La marque accepte l'offre : crée la réservation directe (en-tête Idempotency-Key obligatoire)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getQuotesApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.acceptQuote(id, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuotesApi->acceptQuote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**QuoteView**](QuoteView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **declineQuote**
> QuoteView declineQuote(id)

Le créateur décline la demande ou l'offre ; la marque décline l'offre reçue

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getQuotesApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.declineQuote(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuotesApi->declineQuote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**QuoteView**](QuoteView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getQuote**
> QuoteView getQuote(id)

Détail d'un devis (la marque et le créateur concernés)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getQuotesApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.getQuote(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuotesApi->getQuote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**QuoteView**](QuoteView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listQuotes**
> PageResponseQuoteView listQuotes(status, page, size, sort)

Mes devis (marque : ceux que j'ai demandés ; créateur : ceux que j'ai reçus)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getQuotesApi();
final QuoteStatus status = ; // QuoteStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.listQuotes(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuotesApi->listQuotes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**QuoteStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseQuoteView**](PageResponseQuoteView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **offerQuote**
> QuoteView offerQuote(id, quoteOfferRequest)

Le créateur chiffre sa réponse (prix, délai, validité), ou la révise après discussion

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getQuotesApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final QuoteOfferRequest quoteOfferRequest = ; // QuoteOfferRequest | 

try {
    final response = api.offerQuote(id, quoteOfferRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuotesApi->offerQuote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **quoteOfferRequest** | [**QuoteOfferRequest**](QuoteOfferRequest.md)|  | 

### Return type

[**QuoteView**](QuoteView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **requestQuote**
> QuoteView requestQuote(quoteRequest)

Demande un devis à un créateur vérifié : une conversation s'ouvre pour négocier

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getQuotesApi();
final QuoteRequest quoteRequest = ; // QuoteRequest | 

try {
    final response = api.requestQuote(quoteRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuotesApi->requestQuote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **quoteRequest** | [**QuoteRequest**](QuoteRequest.md)|  | 

### Return type

[**QuoteView**](QuoteView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **withdrawQuote**
> QuoteView withdrawQuote(id)

La marque retire sa demande

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getQuotesApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.withdrawQuote(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuotesApi->withdrawQuote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**QuoteView**](QuoteView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

