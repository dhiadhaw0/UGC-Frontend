# yougc_api.api.DeliveryApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**approve1**](DeliveryApi.md#approve1) | **POST** /api/v1/deliveries/{id}/approve | La marque approuve : la part du créateur est libérée ; le booking passe COMPLETED quand tout est approuvé
[**list3**](DeliveryApi.md#list3) | **GET** /api/v1/bookings/{bookingId}/deliveries | Livraisons du booking (un créateur ne voit que la sienne ; les fichiers RAW restent cachés à la marque avant la libération du paiement)
[**presign3**](DeliveryApi.md#presign3) | **POST** /api/v1/bookings/{bookingId}/uploads/presign | URL pré-signée (type MIME et taille contrôlés) pour envoyer un livrable directement dans le stockage
[**requestRevision1**](DeliveryApi.md#requestrevision1) | **POST** /api/v1/deliveries/{id}/request-revision | Demande une révision (plafond max_revisions_per_deliverable, sinon 422 REVISION_LIMIT_REACHED)
[**submit2**](DeliveryApi.md#submit2) | **POST** /api/v1/bookings/{bookingId}/deliveries | Enregistre les fichiers envoyés et soumet la livraison (passe en revue chez la marque)


# **approve1**
> DeliveryView approve1(id)

La marque approuve : la part du créateur est libérée ; le booking passe COMPLETED quand tout est approuvé

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getDeliveryApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.approve1(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DeliveryApi->approve1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**DeliveryView**](DeliveryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list3**
> List<DeliveryView> list3(bookingId)

Livraisons du booking (un créateur ne voit que la sienne ; les fichiers RAW restent cachés à la marque avant la libération du paiement)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getDeliveryApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.list3(bookingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DeliveryApi->list3: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 

### Return type

[**List&lt;DeliveryView&gt;**](DeliveryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **presign3**
> PresignedUpload presign3(bookingId, presignRequest)

URL pré-signée (type MIME et taille contrôlés) pour envoyer un livrable directement dans le stockage

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getDeliveryApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PresignRequest presignRequest = ; // PresignRequest | 

try {
    final response = api.presign3(bookingId, presignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DeliveryApi->presign3: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **presignRequest** | [**PresignRequest**](PresignRequest.md)|  | 

### Return type

[**PresignedUpload**](PresignedUpload.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **requestRevision1**
> DeliveryView requestRevision1(id, revisionRequest)

Demande une révision (plafond max_revisions_per_deliverable, sinon 422 REVISION_LIMIT_REACHED)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getDeliveryApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final RevisionRequest revisionRequest = ; // RevisionRequest | 

try {
    final response = api.requestRevision1(id, revisionRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DeliveryApi->requestRevision1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **revisionRequest** | [**RevisionRequest**](RevisionRequest.md)|  | 

### Return type

[**DeliveryView**](DeliveryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **submit2**
> DeliveryView submit2(bookingId, submitDeliveryRequest)

Enregistre les fichiers envoyés et soumet la livraison (passe en revue chez la marque)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getDeliveryApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final SubmitDeliveryRequest submitDeliveryRequest = ; // SubmitDeliveryRequest | 

try {
    final response = api.submit2(bookingId, submitDeliveryRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DeliveryApi->submit2: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **submitDeliveryRequest** | [**SubmitDeliveryRequest**](SubmitDeliveryRequest.md)|  | 

### Return type

[**DeliveryView**](DeliveryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

