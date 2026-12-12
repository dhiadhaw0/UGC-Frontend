# yougc_api.api.SupportApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminSupportTickets**](SupportApi.md#adminsupporttickets) | **GET** /api/v1/admin/support/tickets | File de l&#39;équipe : les tickets en attente de réponse d&#39;abord (filtrables par état et sujet)
[**closeSupportTicket**](SupportApi.md#closesupportticket) | **POST** /api/v1/support/tickets/{ticketId}/close | Ferme le ticket (le demandeur ou l&#39;équipe)
[**mySupportTickets**](SupportApi.md#mysupporttickets) | **GET** /api/v1/support/tickets | Mes tickets, du plus récemment actif au plus ancien
[**openSupportTicket**](SupportApi.md#opensupportticket) | **POST** /api/v1/support/tickets | Ouvre un ticket (une médiation exige une réservation dont on est participant ; 5 tickets ouverts au plus)
[**reopenSupportTicket**](SupportApi.md#reopensupportticket) | **POST** /api/v1/support/tickets/{ticketId}/reopen | Rouvre mon ticket fermé
[**replyToSupportTicket**](SupportApi.md#replytosupportticket) | **POST** /api/v1/support/tickets/{ticketId}/messages | Écrit dans le ticket (un message de l&#39;équipe notifie le demandeur ; 409 SUPPORT_TICKET_CLOSED si fermé)
[**supportTicket**](SupportApi.md#supportticket) | **GET** /api/v1/support/tickets/{ticketId} | Un ticket et son fil de messages (le mien, ou n&#39;importe lequel pour l&#39;équipe)


# **adminSupportTickets**
> PageResponseSupportTicketSummary adminSupportTickets(status, category, page, size, sort)

File de l'équipe : les tickets en attente de réponse d'abord (filtrables par état et sujet)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSupportApi();
final SupportStatus status = ; // SupportStatus | 
final SupportCategory category = ; // SupportCategory | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.adminSupportTickets(status, category, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SupportApi->adminSupportTickets: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**SupportStatus**](.md)|  | [optional] 
 **category** | [**SupportCategory**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseSupportTicketSummary**](PageResponseSupportTicketSummary.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **closeSupportTicket**
> SupportTicketDetail closeSupportTicket(ticketId)

Ferme le ticket (le demandeur ou l'équipe)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSupportApi();
final String ticketId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.closeSupportTicket(ticketId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SupportApi->closeSupportTicket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ticketId** | **String**|  | 

### Return type

[**SupportTicketDetail**](SupportTicketDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mySupportTickets**
> PageResponseSupportTicketSummary mySupportTickets(status, page, size, sort)

Mes tickets, du plus récemment actif au plus ancien

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSupportApi();
final SupportStatus status = ; // SupportStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.mySupportTickets(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SupportApi->mySupportTickets: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**SupportStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseSupportTicketSummary**](PageResponseSupportTicketSummary.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **openSupportTicket**
> SupportTicketDetail openSupportTicket(supportTicketRequest)

Ouvre un ticket (une médiation exige une réservation dont on est participant ; 5 tickets ouverts au plus)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSupportApi();
final SupportTicketRequest supportTicketRequest = ; // SupportTicketRequest | 

try {
    final response = api.openSupportTicket(supportTicketRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SupportApi->openSupportTicket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **supportTicketRequest** | [**SupportTicketRequest**](SupportTicketRequest.md)|  | 

### Return type

[**SupportTicketDetail**](SupportTicketDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reopenSupportTicket**
> SupportTicketDetail reopenSupportTicket(ticketId)

Rouvre mon ticket fermé

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSupportApi();
final String ticketId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.reopenSupportTicket(ticketId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SupportApi->reopenSupportTicket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ticketId** | **String**|  | 

### Return type

[**SupportTicketDetail**](SupportTicketDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **replyToSupportTicket**
> SupportTicketDetail replyToSupportTicket(ticketId, supportReplyRequest)

Écrit dans le ticket (un message de l'équipe notifie le demandeur ; 409 SUPPORT_TICKET_CLOSED si fermé)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSupportApi();
final String ticketId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final SupportReplyRequest supportReplyRequest = ; // SupportReplyRequest | 

try {
    final response = api.replyToSupportTicket(ticketId, supportReplyRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SupportApi->replyToSupportTicket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ticketId** | **String**|  | 
 **supportReplyRequest** | [**SupportReplyRequest**](SupportReplyRequest.md)|  | 

### Return type

[**SupportTicketDetail**](SupportTicketDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **supportTicket**
> SupportTicketDetail supportTicket(ticketId)

Un ticket et son fil de messages (le mien, ou n'importe lequel pour l'équipe)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getSupportApi();
final String ticketId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.supportTicket(ticketId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling SupportApi->supportTicket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ticketId** | **String**|  | 

### Return type

[**SupportTicketDetail**](SupportTicketDetail.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

