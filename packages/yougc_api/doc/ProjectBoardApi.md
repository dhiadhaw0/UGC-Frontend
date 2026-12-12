# yougc_api.api.ProjectBoardApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**approveMilestone**](ProjectBoardApi.md#approvemilestone) | **POST** /api/v1/bookings/{bookingId}/project/milestones/{milestoneId}/approve | La marque approuve un jalon soumis : il est ensuite verrouillé
[**commentMilestone**](ProjectBoardApi.md#commentmilestone) | **POST** /api/v1/bookings/{bookingId}/project/milestones/{milestoneId}/comments | Ajoute un commentaire au fil d&#39;un jalon
[**createMilestone**](ProjectBoardApi.md#createmilestone) | **POST** /api/v1/bookings/{bookingId}/project/milestones | Crée un jalon (marque ; 30 au plus ; 409 PROJECT_CLOSED si la réservation est close)
[**createProjectTask**](ProjectBoardApi.md#createprojecttask) | **POST** /api/v1/bookings/{bookingId}/project/tasks | Crée une tâche (la marque l&#39;assigne à un membre de l&#39;équipe ; un créateur ne crée que les siennes ; 200 au plus)
[**deleteMilestone**](ProjectBoardApi.md#deletemilestone) | **DELETE** /api/v1/bookings/{bookingId}/project/milestones/{milestoneId} | Supprime un jalon non approuvé (ses tâches restent, détachées)
[**deleteProjectTask**](ProjectBoardApi.md#deleteprojecttask) | **DELETE** /api/v1/bookings/{bookingId}/project/tasks/{taskId} | Supprime une tâche (marque, ou créateur qui l&#39;a créée)
[**milestoneEvents**](ProjectBoardApi.md#milestoneevents) | **GET** /api/v1/bookings/{bookingId}/project/milestones/{milestoneId}/events | Fil de validation d&#39;un jalon : soumissions, décisions et commentaires, dans l&#39;ordre
[**projectBoard**](ProjectBoardApi.md#projectboard) | **GET** /api/v1/bookings/{bookingId}/project | Tableau de projet : jalons, tâches et si la réservation est encore modifiable (404 pour un tiers)
[**requestMilestoneChanges**](ProjectBoardApi.md#requestmilestonechanges) | **POST** /api/v1/bookings/{bookingId}/project/milestones/{milestoneId}/request-changes | La marque demande des changements sur un jalon soumis (message obligatoire)
[**setProjectTaskStatus**](ProjectBoardApi.md#setprojecttaskstatus) | **POST** /api/v1/bookings/{bookingId}/project/tasks/{taskId}/status | Change l&#39;état d&#39;une tâche (marque, ou créateur à qui elle est assignée)
[**startMilestone**](ProjectBoardApi.md#startmilestone) | **POST** /api/v1/bookings/{bookingId}/project/milestones/{milestoneId}/start | Démarre un jalon prévu (PLANNED → IN_PROGRESS)
[**submitMilestone**](ProjectBoardApi.md#submitmilestone) | **POST** /api/v1/bookings/{bookingId}/project/milestones/{milestoneId}/submit | Un créateur de l&#39;équipe soumet le jalon à la marque (message facultatif)
[**updateMilestone**](ProjectBoardApi.md#updatemilestone) | **PUT** /api/v1/bookings/{bookingId}/project/milestones/{milestoneId} | Modifie un jalon (marque ; 409 MILESTONE_LOCKED une fois approuvé)
[**updateProjectTask**](ProjectBoardApi.md#updateprojecttask) | **PUT** /api/v1/bookings/{bookingId}/project/tasks/{taskId} | Modifie une tâche (marque)


# **approveMilestone**
> MilestoneView approveMilestone(bookingId, milestoneId, milestoneNoteRequest)

La marque approuve un jalon soumis : il est ensuite verrouillé

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String milestoneId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MilestoneNoteRequest milestoneNoteRequest = ; // MilestoneNoteRequest | 

try {
    final response = api.approveMilestone(bookingId, milestoneId, milestoneNoteRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->approveMilestone: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **milestoneId** | **String**|  | 
 **milestoneNoteRequest** | [**MilestoneNoteRequest**](MilestoneNoteRequest.md)|  | [optional] 

### Return type

[**MilestoneView**](MilestoneView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commentMilestone**
> MilestoneEventView commentMilestone(bookingId, milestoneId, milestoneRequiredNoteRequest)

Ajoute un commentaire au fil d'un jalon

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String milestoneId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MilestoneRequiredNoteRequest milestoneRequiredNoteRequest = ; // MilestoneRequiredNoteRequest | 

try {
    final response = api.commentMilestone(bookingId, milestoneId, milestoneRequiredNoteRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->commentMilestone: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **milestoneId** | **String**|  | 
 **milestoneRequiredNoteRequest** | [**MilestoneRequiredNoteRequest**](MilestoneRequiredNoteRequest.md)|  | 

### Return type

[**MilestoneEventView**](MilestoneEventView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createMilestone**
> MilestoneView createMilestone(bookingId, milestoneRequest)

Crée un jalon (marque ; 30 au plus ; 409 PROJECT_CLOSED si la réservation est close)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MilestoneRequest milestoneRequest = ; // MilestoneRequest | 

try {
    final response = api.createMilestone(bookingId, milestoneRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->createMilestone: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **milestoneRequest** | [**MilestoneRequest**](MilestoneRequest.md)|  | 

### Return type

[**MilestoneView**](MilestoneView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createProjectTask**
> ProjectTaskView createProjectTask(bookingId, projectTaskRequest)

Crée une tâche (la marque l'assigne à un membre de l'équipe ; un créateur ne crée que les siennes ; 200 au plus)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ProjectTaskRequest projectTaskRequest = ; // ProjectTaskRequest | 

try {
    final response = api.createProjectTask(bookingId, projectTaskRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->createProjectTask: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **projectTaskRequest** | [**ProjectTaskRequest**](ProjectTaskRequest.md)|  | 

### Return type

[**ProjectTaskView**](ProjectTaskView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteMilestone**
> deleteMilestone(bookingId, milestoneId)

Supprime un jalon non approuvé (ses tâches restent, détachées)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String milestoneId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteMilestone(bookingId, milestoneId);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->deleteMilestone: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **milestoneId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteProjectTask**
> deleteProjectTask(bookingId, taskId)

Supprime une tâche (marque, ou créateur qui l'a créée)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String taskId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteProjectTask(bookingId, taskId);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->deleteProjectTask: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **taskId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **milestoneEvents**
> List<MilestoneEventView> milestoneEvents(bookingId, milestoneId)

Fil de validation d'un jalon : soumissions, décisions et commentaires, dans l'ordre

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String milestoneId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.milestoneEvents(bookingId, milestoneId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->milestoneEvents: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **milestoneId** | **String**|  | 

### Return type

[**List&lt;MilestoneEventView&gt;**](MilestoneEventView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectBoard**
> ProjectBoardView projectBoard(bookingId)

Tableau de projet : jalons, tâches et si la réservation est encore modifiable (404 pour un tiers)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.projectBoard(bookingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->projectBoard: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 

### Return type

[**ProjectBoardView**](ProjectBoardView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **requestMilestoneChanges**
> MilestoneView requestMilestoneChanges(bookingId, milestoneId, milestoneRequiredNoteRequest)

La marque demande des changements sur un jalon soumis (message obligatoire)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String milestoneId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MilestoneRequiredNoteRequest milestoneRequiredNoteRequest = ; // MilestoneRequiredNoteRequest | 

try {
    final response = api.requestMilestoneChanges(bookingId, milestoneId, milestoneRequiredNoteRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->requestMilestoneChanges: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **milestoneId** | **String**|  | 
 **milestoneRequiredNoteRequest** | [**MilestoneRequiredNoteRequest**](MilestoneRequiredNoteRequest.md)|  | 

### Return type

[**MilestoneView**](MilestoneView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setProjectTaskStatus**
> ProjectTaskView setProjectTaskStatus(bookingId, taskId, projectTaskStatusRequest)

Change l'état d'une tâche (marque, ou créateur à qui elle est assignée)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String taskId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ProjectTaskStatusRequest projectTaskStatusRequest = ; // ProjectTaskStatusRequest | 

try {
    final response = api.setProjectTaskStatus(bookingId, taskId, projectTaskStatusRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->setProjectTaskStatus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **taskId** | **String**|  | 
 **projectTaskStatusRequest** | [**ProjectTaskStatusRequest**](ProjectTaskStatusRequest.md)|  | 

### Return type

[**ProjectTaskView**](ProjectTaskView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startMilestone**
> MilestoneView startMilestone(bookingId, milestoneId)

Démarre un jalon prévu (PLANNED → IN_PROGRESS)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String milestoneId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.startMilestone(bookingId, milestoneId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->startMilestone: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **milestoneId** | **String**|  | 

### Return type

[**MilestoneView**](MilestoneView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **submitMilestone**
> MilestoneView submitMilestone(bookingId, milestoneId, milestoneNoteRequest)

Un créateur de l'équipe soumet le jalon à la marque (message facultatif)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String milestoneId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MilestoneNoteRequest milestoneNoteRequest = ; // MilestoneNoteRequest | 

try {
    final response = api.submitMilestone(bookingId, milestoneId, milestoneNoteRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->submitMilestone: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **milestoneId** | **String**|  | 
 **milestoneNoteRequest** | [**MilestoneNoteRequest**](MilestoneNoteRequest.md)|  | [optional] 

### Return type

[**MilestoneView**](MilestoneView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateMilestone**
> MilestoneView updateMilestone(bookingId, milestoneId, milestoneRequest)

Modifie un jalon (marque ; 409 MILESTONE_LOCKED une fois approuvé)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String milestoneId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MilestoneRequest milestoneRequest = ; // MilestoneRequest | 

try {
    final response = api.updateMilestone(bookingId, milestoneId, milestoneRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->updateMilestone: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **milestoneId** | **String**|  | 
 **milestoneRequest** | [**MilestoneRequest**](MilestoneRequest.md)|  | 

### Return type

[**MilestoneView**](MilestoneView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateProjectTask**
> ProjectTaskView updateProjectTask(bookingId, taskId, projectTaskRequest)

Modifie une tâche (marque)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectBoardApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String taskId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ProjectTaskRequest projectTaskRequest = ; // ProjectTaskRequest | 

try {
    final response = api.updateProjectTask(bookingId, taskId, projectTaskRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectBoardApi->updateProjectTask: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **taskId** | **String**|  | 
 **projectTaskRequest** | [**ProjectTaskRequest**](ProjectTaskRequest.md)|  | 

### Return type

[**ProjectTaskView**](ProjectTaskView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

