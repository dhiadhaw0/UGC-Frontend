# yougc_api.api.ContractTemplatesApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**activeContractTemplates**](ContractTemplatesApi.md#activecontracttemplates) | **GET** /api/v1/contract-templates | Modèles de contrat actifs (texte avec variables), par code et langue
[**adminContractTemplates**](ContractTemplatesApi.md#admincontracttemplates) | **GET** /api/v1/admin/contract-templates | Tous les modèles de contrat, actifs ou non
[**createContractTemplate**](ContractTemplatesApi.md#createcontracttemplate) | **POST** /api/v1/admin/contract-templates | Crée un modèle (422 TEMPLATE_UNKNOWN_VARIABLE si une variable {{...}} est inconnue)
[**deleteContractTemplate**](ContractTemplatesApi.md#deletecontracttemplate) | **DELETE** /api/v1/admin/contract-templates/{templateId} | Supprime un modèle (les contrats existants ne sont pas touchés)
[**updateContractTemplate**](ContractTemplatesApi.md#updatecontracttemplate) | **PUT** /api/v1/admin/contract-templates/{templateId} | Modifie un modèle : les contrats déjà proposés ou signés gardent leur texte gelé


# **activeContractTemplates**
> List<ContractTemplateView> activeContractTemplates()

Modèles de contrat actifs (texte avec variables), par code et langue

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContractTemplatesApi();

try {
    final response = api.activeContractTemplates();
    print(response);
} catch on DioException (e) {
    print('Exception when calling ContractTemplatesApi->activeContractTemplates: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;ContractTemplateView&gt;**](ContractTemplateView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminContractTemplates**
> List<ContractTemplateView> adminContractTemplates()

Tous les modèles de contrat, actifs ou non

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContractTemplatesApi();

try {
    final response = api.adminContractTemplates();
    print(response);
} catch on DioException (e) {
    print('Exception when calling ContractTemplatesApi->adminContractTemplates: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;ContractTemplateView&gt;**](ContractTemplateView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createContractTemplate**
> ContractTemplateView createContractTemplate(contractTemplateRequest)

Crée un modèle (422 TEMPLATE_UNKNOWN_VARIABLE si une variable {{...}} est inconnue)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContractTemplatesApi();
final ContractTemplateRequest contractTemplateRequest = ; // ContractTemplateRequest | 

try {
    final response = api.createContractTemplate(contractTemplateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ContractTemplatesApi->createContractTemplate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contractTemplateRequest** | [**ContractTemplateRequest**](ContractTemplateRequest.md)|  | 

### Return type

[**ContractTemplateView**](ContractTemplateView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteContractTemplate**
> deleteContractTemplate(templateId)

Supprime un modèle (les contrats existants ne sont pas touchés)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContractTemplatesApi();
final String templateId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteContractTemplate(templateId);
} catch on DioException (e) {
    print('Exception when calling ContractTemplatesApi->deleteContractTemplate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateContractTemplate**
> ContractTemplateView updateContractTemplate(templateId, contractTemplateRequest)

Modifie un modèle : les contrats déjà proposés ou signés gardent leur texte gelé

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContractTemplatesApi();
final String templateId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ContractTemplateRequest contractTemplateRequest = ; // ContractTemplateRequest | 

try {
    final response = api.updateContractTemplate(templateId, contractTemplateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ContractTemplatesApi->updateContractTemplate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateId** | **String**|  | 
 **contractTemplateRequest** | [**ContractTemplateRequest**](ContractTemplateRequest.md)|  | 

### Return type

[**ContractTemplateView**](ContractTemplateView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

