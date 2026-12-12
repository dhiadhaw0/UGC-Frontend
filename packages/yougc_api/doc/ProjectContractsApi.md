# yougc_api.api.ProjectContractsApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createProjectContract**](ProjectContractsApi.md#createprojectcontract) | **POST** /api/v1/bookings/{bookingId}/project/contracts | Prépare un brouillon pour un créateur de l&#39;équipe, depuis un modèle actif (409 s&#39;il existe déjà un contrat vivant)
[**declineProjectContract**](ProjectContractsApi.md#declineprojectcontract) | **POST** /api/v1/bookings/{bookingId}/project/contracts/{contractId}/decline | Le créateur refuse son contrat avec un motif
[**deleteProjectContract**](ProjectContractsApi.md#deleteprojectcontract) | **DELETE** /api/v1/bookings/{bookingId}/project/contracts/{contractId} | Supprime un brouillon
[**projectContract**](ProjectContractsApi.md#projectcontract) | **GET** /api/v1/bookings/{bookingId}/project/contracts/{contractId} | Un contrat : texte, conditions, signatures et empreinte (404 pour le contrat d&#39;un autre créateur)
[**projectContractPdf**](ProjectContractsApi.md#projectcontractpdf) | **GET** /api/v1/bookings/{bookingId}/project/contracts/{contractId}/pdf | Le contrat en PDF (texte, signatures, empreinte)
[**projectContracts**](ProjectContractsApi.md#projectcontracts) | **GET** /api/v1/bookings/{bookingId}/project/contracts | Contrats de la réservation (un créateur ne voit que les siens)
[**proposeProjectContract**](ProjectContractsApi.md#proposeprojectcontract) | **POST** /api/v1/bookings/{bookingId}/project/contracts/{contractId}/propose | La marque signe et propose le contrat : le contenu est gelé avec son empreinte SHA-256
[**signProjectContract**](ProjectContractsApi.md#signprojectcontract) | **POST** /api/v1/bookings/{bookingId}/project/contracts/{contractId}/sign | Le créateur signe son contrat (nom saisi et acceptation explicite) ; 409 CONTRACT_TAMPERED si le contenu a changé
[**updateProjectContract**](ProjectContractsApi.md#updateprojectcontract) | **PUT** /api/v1/bookings/{bookingId}/project/contracts/{contractId} | Modifie les conditions d&#39;un brouillon (le texte est rendu à nouveau depuis le modèle)
[**withdrawProjectContract**](ProjectContractsApi.md#withdrawprojectcontract) | **POST** /api/v1/bookings/{bookingId}/project/contracts/{contractId}/withdraw | Retire une proposition non encore signée : on peut en préparer une nouvelle version


# **createProjectContract**
> ContractView createProjectContract(bookingId, contractCreateRequest)

Prépare un brouillon pour un créateur de l'équipe, depuis un modèle actif (409 s'il existe déjà un contrat vivant)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ContractCreateRequest contractCreateRequest = ; // ContractCreateRequest | 

try {
    final response = api.createProjectContract(bookingId, contractCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->createProjectContract: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **contractCreateRequest** | [**ContractCreateRequest**](ContractCreateRequest.md)|  | 

### Return type

[**ContractView**](ContractView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **declineProjectContract**
> ContractView declineProjectContract(bookingId, contractId, contractDeclineRequest)

Le créateur refuse son contrat avec un motif

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String contractId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ContractDeclineRequest contractDeclineRequest = ; // ContractDeclineRequest | 

try {
    final response = api.declineProjectContract(bookingId, contractId, contractDeclineRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->declineProjectContract: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **contractId** | **String**|  | 
 **contractDeclineRequest** | [**ContractDeclineRequest**](ContractDeclineRequest.md)|  | 

### Return type

[**ContractView**](ContractView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteProjectContract**
> deleteProjectContract(bookingId, contractId)

Supprime un brouillon

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String contractId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteProjectContract(bookingId, contractId);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->deleteProjectContract: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **contractId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectContract**
> ContractView projectContract(bookingId, contractId)

Un contrat : texte, conditions, signatures et empreinte (404 pour le contrat d'un autre créateur)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String contractId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.projectContract(bookingId, contractId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->projectContract: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **contractId** | **String**|  | 

### Return type

[**ContractView**](ContractView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectContractPdf**
> String projectContractPdf(bookingId, contractId)

Le contrat en PDF (texte, signatures, empreinte)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String contractId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.projectContractPdf(bookingId, contractId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->projectContractPdf: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **contractId** | **String**|  | 

### Return type

**String**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectContracts**
> List<ContractSummaryView> projectContracts(bookingId)

Contrats de la réservation (un créateur ne voit que les siens)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.projectContracts(bookingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->projectContracts: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 

### Return type

[**List&lt;ContractSummaryView&gt;**](ContractSummaryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **proposeProjectContract**
> ContractView proposeProjectContract(bookingId, contractId, contractSignRequest)

La marque signe et propose le contrat : le contenu est gelé avec son empreinte SHA-256

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String contractId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ContractSignRequest contractSignRequest = ; // ContractSignRequest | 

try {
    final response = api.proposeProjectContract(bookingId, contractId, contractSignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->proposeProjectContract: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **contractId** | **String**|  | 
 **contractSignRequest** | [**ContractSignRequest**](ContractSignRequest.md)|  | 

### Return type

[**ContractView**](ContractView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **signProjectContract**
> ContractView signProjectContract(bookingId, contractId, contractSignRequest)

Le créateur signe son contrat (nom saisi et acceptation explicite) ; 409 CONTRACT_TAMPERED si le contenu a changé

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String contractId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ContractSignRequest contractSignRequest = ; // ContractSignRequest | 

try {
    final response = api.signProjectContract(bookingId, contractId, contractSignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->signProjectContract: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **contractId** | **String**|  | 
 **contractSignRequest** | [**ContractSignRequest**](ContractSignRequest.md)|  | 

### Return type

[**ContractView**](ContractView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateProjectContract**
> ContractView updateProjectContract(bookingId, contractId, contractTerms)

Modifie les conditions d'un brouillon (le texte est rendu à nouveau depuis le modèle)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String contractId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ContractTerms contractTerms = ; // ContractTerms | 

try {
    final response = api.updateProjectContract(bookingId, contractId, contractTerms);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->updateProjectContract: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **contractId** | **String**|  | 
 **contractTerms** | [**ContractTerms**](ContractTerms.md)|  | 

### Return type

[**ContractView**](ContractView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **withdrawProjectContract**
> ContractView withdrawProjectContract(bookingId, contractId)

Retire une proposition non encore signée : on peut en préparer une nouvelle version

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectContractsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String contractId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.withdrawProjectContract(bookingId, contractId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectContractsApi->withdrawProjectContract: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **contractId** | **String**|  | 

### Return type

[**ContractView**](ContractView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

