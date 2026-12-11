# yougc_api.api.JobsApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**acceptJobApplication**](JobsApi.md#acceptjobapplication) | **POST** /api/v1/job-applications/{id}/accept | Retient une candidature : crée la réservation directe, ferme la mission, refuse les autres (en-tête Idempotency-Key obligatoire)
[**applyToJob**](JobsApi.md#applytojob) | **POST** /api/v1/jobs/{id}/applications | Postule à une mission avec un prix, un délai et un message (créateur vérifié)
[**cancelJob**](JobsApi.md#canceljob) | **POST** /api/v1/jobs/{id}/cancel | Annule la mission : les candidatures en cours sont refusées
[**closeJob**](JobsApi.md#closejob) | **POST** /api/v1/jobs/{id}/close | Ferme les candidatures (on peut encore retenir un candidat déjà reçu)
[**createJob**](JobsApi.md#createjob) | **POST** /api/v1/jobs | Publie une mission ouverte aux candidatures des créateurs vérifiés
[**getJob**](JobsApi.md#getjob) | **GET** /api/v1/jobs/{id} | Détail d&#39;une mission : la marque propriétaire, un créateur (mission ouverte ou déjà candidat) ou l&#39;admin
[**listJobApplications**](JobsApi.md#listjobapplications) | **GET** /api/v1/jobs/{id}/applications | Candidatures reçues par une de mes missions
[**myJobApplications**](JobsApi.md#myjobapplications) | **GET** /api/v1/creators/me/job-applications | Mes candidatures (créateur), avec le titre et l&#39;état de la mission
[**myJobs**](JobsApi.md#myjobs) | **GET** /api/v1/jobs/mine | Mes missions (marque), avec le nombre de candidatures
[**rejectJobApplication**](JobsApi.md#rejectjobapplication) | **POST** /api/v1/job-applications/{id}/reject | Refuse une candidature (le créateur est prévenu)
[**reopenJob**](JobsApi.md#reopenjob) | **POST** /api/v1/jobs/{id}/reopen | Rouvre les candidatures d&#39;une mission fermée
[**searchJobs**](JobsApi.md#searchjobs) | **GET** /api/v1/jobs | Missions ouvertes (filtres : rôle, catégorie, texte, budget maximum au moins égal)
[**shortlistJobApplication**](JobsApi.md#shortlistjobapplication) | **POST** /api/v1/job-applications/{id}/shortlist | Présélectionne une candidature
[**updateJob**](JobsApi.md#updatejob) | **PUT** /api/v1/jobs/{id} | Modifie une mission ouverte ou fermée
[**withdrawJobApplication**](JobsApi.md#withdrawjobapplication) | **POST** /api/v1/job-applications/{id}/withdraw | Retire ma candidature


# **acceptJobApplication**
> ApplicationView acceptJobApplication(id, idempotencyKey)

Retient une candidature : crée la réservation directe, ferme la mission, refuse les autres (en-tête Idempotency-Key obligatoire)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.acceptJobApplication(id, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->acceptJobApplication: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**ApplicationView**](ApplicationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **applyToJob**
> ApplicationView applyToJob(id, applyRequest)

Postule à une mission avec un prix, un délai et un message (créateur vérifié)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ApplyRequest applyRequest = ; // ApplyRequest | 

try {
    final response = api.applyToJob(id, applyRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->applyToJob: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **applyRequest** | [**ApplyRequest**](ApplyRequest.md)|  | 

### Return type

[**ApplicationView**](ApplicationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **cancelJob**
> JobView cancelJob(id)

Annule la mission : les candidatures en cours sont refusées

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.cancelJob(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->cancelJob: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**JobView**](JobView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **closeJob**
> JobView closeJob(id)

Ferme les candidatures (on peut encore retenir un candidat déjà reçu)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.closeJob(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->closeJob: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**JobView**](JobView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createJob**
> JobView createJob(jobRequest)

Publie une mission ouverte aux candidatures des créateurs vérifiés

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final JobRequest jobRequest = ; // JobRequest | 

try {
    final response = api.createJob(jobRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->createJob: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **jobRequest** | [**JobRequest**](JobRequest.md)|  | 

### Return type

[**JobView**](JobView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getJob**
> JobView getJob(id)

Détail d'une mission : la marque propriétaire, un créateur (mission ouverte ou déjà candidat) ou l'admin

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.getJob(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->getJob: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**JobView**](JobView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listJobApplications**
> List<ApplicationView> listJobApplications(id)

Candidatures reçues par une de mes missions

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.listJobApplications(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->listJobApplications: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**List&lt;ApplicationView&gt;**](ApplicationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myJobApplications**
> PageResponseApplicationView myJobApplications(status, page, size, sort)

Mes candidatures (créateur), avec le titre et l'état de la mission

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final ApplicationStatus status = ; // ApplicationStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myJobApplications(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->myJobApplications: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**ApplicationStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseApplicationView**](PageResponseApplicationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myJobs**
> PageResponseJobView myJobs(status, page, size, sort)

Mes missions (marque), avec le nombre de candidatures

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final JobStatus status = ; // JobStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myJobs(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->myJobs: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**JobStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseJobView**](PageResponseJobView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rejectJobApplication**
> ApplicationView rejectJobApplication(id)

Refuse une candidature (le créateur est prévenu)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.rejectJobApplication(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->rejectJobApplication: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**ApplicationView**](ApplicationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reopenJob**
> JobView reopenJob(id)

Rouvre les candidatures d'une mission fermée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.reopenJob(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->reopenJob: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**JobView**](JobView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchJobs**
> PageResponseJobView searchJobs(role, category, q, minBudget, page, size, sort)

Missions ouvertes (filtres : rôle, catégorie, texte, budget maximum au moins égal)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final CreativeRole role = ; // CreativeRole | 
final ProductionCategory category = ; // ProductionCategory | 
final String q = q_example; // String | 
final num minBudget = 8.14; // num | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.searchJobs(role, category, q, minBudget, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->searchJobs: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **role** | [**CreativeRole**](.md)|  | [optional] 
 **category** | [**ProductionCategory**](.md)|  | [optional] 
 **q** | **String**|  | [optional] 
 **minBudget** | **num**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseJobView**](PageResponseJobView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **shortlistJobApplication**
> ApplicationView shortlistJobApplication(id)

Présélectionne une candidature

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.shortlistJobApplication(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->shortlistJobApplication: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**ApplicationView**](ApplicationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateJob**
> JobView updateJob(id, jobRequest)

Modifie une mission ouverte ou fermée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final JobRequest jobRequest = ; // JobRequest | 

try {
    final response = api.updateJob(id, jobRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->updateJob: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **jobRequest** | [**JobRequest**](JobRequest.md)|  | 

### Return type

[**JobView**](JobView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **withdrawJobApplication**
> ApplicationView withdrawJobApplication(id)

Retire ma candidature

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getJobsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.withdrawJobApplication(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling JobsApi->withdrawJobApplication: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**ApplicationView**](ApplicationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

