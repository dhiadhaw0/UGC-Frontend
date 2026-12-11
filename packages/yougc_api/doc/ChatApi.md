# yougc_api.api.ChatApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**conversations**](ChatApi.md#conversations) | **GET** /api/v1/conversations | Mes conversations, avec dernier message et nombre de messages non lus
[**messages**](ChatApi.md#messages) | **GET** /api/v1/conversations/{id}/messages | Historique paginé des messages (du plus récent au plus ancien)
[**presign2**](ChatApi.md#presign2) | **POST** /api/v1/conversations/{id}/uploads/presign | URL pré-signée pour téléverser une pièce jointe (puis envoyer un message FILE avec la storageKey)
[**read**](ChatApi.md#read) | **POST** /api/v1/conversations/{id}/read | Accusé de lecture : marque la conversation comme lue
[**send**](ChatApi.md#send) | **POST** /api/v1/conversations/{id}/messages | Envoie un message TEXT ou FILE (diffusé en temps réel aux abonnés du WebSocket)


# **conversations**
> List<ConversationView> conversations()

Mes conversations, avec dernier message et nombre de messages non lus

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getChatApi();

try {
    final response = api.conversations();
    print(response);
} catch on DioException (e) {
    print('Exception when calling ChatApi->conversations: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;ConversationView&gt;**](ConversationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **messages**
> PageResponseMessageView messages(id, page, size, sort)

Historique paginé des messages (du plus récent au plus ancien)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getChatApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.messages(id, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ChatApi->messages: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseMessageView**](PageResponseMessageView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **presign2**
> PresignedUpload presign2(id, presignRequest)

URL pré-signée pour téléverser une pièce jointe (puis envoyer un message FILE avec la storageKey)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getChatApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PresignRequest presignRequest = ; // PresignRequest | 

try {
    final response = api.presign2(id, presignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ChatApi->presign2: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **presignRequest** | [**PresignRequest**](PresignRequest.md)|  | 

### Return type

[**PresignedUpload**](PresignedUpload.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **read**
> read(id)

Accusé de lecture : marque la conversation comme lue

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getChatApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.read(id);
} catch on DioException (e) {
    print('Exception when calling ChatApi->read: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **send**
> MessageView send(id, sendMessageRequest)

Envoie un message TEXT ou FILE (diffusé en temps réel aux abonnés du WebSocket)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getChatApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final SendMessageRequest sendMessageRequest = ; // SendMessageRequest | 

try {
    final response = api.send(id, sendMessageRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ChatApi->send: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **sendMessageRequest** | [**SendMessageRequest**](SendMessageRequest.md)|  | 

### Return type

[**MessageView**](MessageView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

