# yougc_api.api.CreatorEnrichmentApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**addCaseStudy**](CreatorEnrichmentApi.md#addcasestudy) | **POST** /api/v1/creators/me/case-studies | Ajoute une étude de cas (10 au plus ; 422 CASE_STUDY_LIMIT_REACHED ensuite)
[**addCertification**](CreatorEnrichmentApi.md#addcertification) | **POST** /api/v1/creators/me/certifications | Ajoute une certification (10 au plus ; 422 CERTIFICATION_LIMIT_REACHED ensuite)
[**creatorEnrichment**](CreatorEnrichmentApi.md#creatorenrichment) | **GET** /api/v1/creators/{creatorId}/enrichment | Profil enrichi d&#39;un créateur (compétences, langues, certifications, études de cas) avec taux de réussite, temps de réponse et badges calculés par le serveur ; profil visible seulement
[**deleteCaseStudy**](CreatorEnrichmentApi.md#deletecasestudy) | **DELETE** /api/v1/creators/me/case-studies/{caseStudyId} | Retire une de mes études de cas (404 si elle n&#39;est pas à moi)
[**deleteCertification**](CreatorEnrichmentApi.md#deletecertification) | **DELETE** /api/v1/creators/me/certifications/{certificationId} | Retire une de mes certifications (404 si elle n&#39;est pas à moi)
[**updateCaseStudy**](CreatorEnrichmentApi.md#updatecasestudy) | **PUT** /api/v1/creators/me/case-studies/{caseStudyId} | Modifie une de mes études de cas (404 si elle n&#39;est pas à moi)
[**updateEnrichment**](CreatorEnrichmentApi.md#updateenrichment) | **PUT** /api/v1/creators/me/enrichment | Remplace compétences, langues, secteurs, vidéo de présentation et délai habituel


# **addCaseStudy**
> CaseStudyView addCaseStudy(caseStudyRequest)

Ajoute une étude de cas (10 au plus ; 422 CASE_STUDY_LIMIT_REACHED ensuite)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorEnrichmentApi();
final CaseStudyRequest caseStudyRequest = ; // CaseStudyRequest | 

try {
    final response = api.addCaseStudy(caseStudyRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorEnrichmentApi->addCaseStudy: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **caseStudyRequest** | [**CaseStudyRequest**](CaseStudyRequest.md)|  | 

### Return type

[**CaseStudyView**](CaseStudyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **addCertification**
> CertificationView addCertification(certificationRequest)

Ajoute une certification (10 au plus ; 422 CERTIFICATION_LIMIT_REACHED ensuite)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorEnrichmentApi();
final CertificationRequest certificationRequest = ; // CertificationRequest | 

try {
    final response = api.addCertification(certificationRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorEnrichmentApi->addCertification: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **certificationRequest** | [**CertificationRequest**](CertificationRequest.md)|  | 

### Return type

[**CertificationView**](CertificationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **creatorEnrichment**
> CreatorEnrichmentView creatorEnrichment(creatorId)

Profil enrichi d'un créateur (compétences, langues, certifications, études de cas) avec taux de réussite, temps de réponse et badges calculés par le serveur ; profil visible seulement

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorEnrichmentApi();
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.creatorEnrichment(creatorId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorEnrichmentApi->creatorEnrichment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **creatorId** | **String**|  | 

### Return type

[**CreatorEnrichmentView**](CreatorEnrichmentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteCaseStudy**
> deleteCaseStudy(caseStudyId)

Retire une de mes études de cas (404 si elle n'est pas à moi)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorEnrichmentApi();
final String caseStudyId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteCaseStudy(caseStudyId);
} catch on DioException (e) {
    print('Exception when calling CreatorEnrichmentApi->deleteCaseStudy: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **caseStudyId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteCertification**
> deleteCertification(certificationId)

Retire une de mes certifications (404 si elle n'est pas à moi)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorEnrichmentApi();
final String certificationId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteCertification(certificationId);
} catch on DioException (e) {
    print('Exception when calling CreatorEnrichmentApi->deleteCertification: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **certificationId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateCaseStudy**
> CaseStudyView updateCaseStudy(caseStudyId, caseStudyRequest)

Modifie une de mes études de cas (404 si elle n'est pas à moi)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorEnrichmentApi();
final String caseStudyId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final CaseStudyRequest caseStudyRequest = ; // CaseStudyRequest | 

try {
    final response = api.updateCaseStudy(caseStudyId, caseStudyRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorEnrichmentApi->updateCaseStudy: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **caseStudyId** | **String**|  | 
 **caseStudyRequest** | [**CaseStudyRequest**](CaseStudyRequest.md)|  | 

### Return type

[**CaseStudyView**](CaseStudyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateEnrichment**
> CreatorEnrichmentView updateEnrichment(enrichmentUpdate)

Remplace compétences, langues, secteurs, vidéo de présentation et délai habituel

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCreatorEnrichmentApi();
final EnrichmentUpdate enrichmentUpdate = ; // EnrichmentUpdate | 

try {
    final response = api.updateEnrichment(enrichmentUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CreatorEnrichmentApi->updateEnrichment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **enrichmentUpdate** | [**EnrichmentUpdate**](EnrichmentUpdate.md)|  | 

### Return type

[**CreatorEnrichmentView**](CreatorEnrichmentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

