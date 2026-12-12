# yougc_api.api.ProjectMeetingsApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cancelProjectMeeting**](ProjectMeetingsApi.md#cancelprojectmeeting) | **POST** /api/v1/bookings/{bookingId}/project/meetings/{meetingId}/cancel | Annule un rendez-vous (organisateur ou marque) ; les invités sont prévenus
[**createProjectMeeting**](ProjectMeetingsApi.md#createprojectmeeting) | **POST** /api/v1/bookings/{bookingId}/project/meetings | Planifie un rendez-vous (la marque est toujours invitée) ; sans lien fourni, une salle de visio est générée
[**myCalendar**](ProjectMeetingsApi.md#mycalendar) | **GET** /api/v1/calendar | Mon agenda sur [from, to[ (62 jours au plus), tous projets confondus
[**projectCalendar**](ProjectMeetingsApi.md#projectcalendar) | **GET** /api/v1/bookings/{bookingId}/project/calendar | Calendrier du projet sur [from, to[ (62 jours au plus) : rendez-vous, échéances de jalons et de tâches, tournage ; tzOffsetMinutes &#x3D; décalage du fuseau de l&#39;utilisateur par rapport à UTC
[**projectMeetingIcs**](ProjectMeetingsApi.md#projectmeetingics) | **GET** /api/v1/bookings/{bookingId}/project/meetings/{meetingId}/ics | Le rendez-vous au format iCalendar (.ics), à ajouter à l&#39;agenda du téléphone
[**projectMeetings**](ProjectMeetingsApi.md#projectmeetings) | **GET** /api/v1/bookings/{bookingId}/project/meetings | Rendez-vous du projet, par date (un créateur ne voit que ceux où il est invité)
[**respondToProjectMeeting**](ProjectMeetingsApi.md#respondtoprojectmeeting) | **POST** /api/v1/bookings/{bookingId}/project/meetings/{meetingId}/respond | Accepte ou refuse un rendez-vous auquel on est invité
[**updateProjectMeeting**](ProjectMeetingsApi.md#updateprojectmeeting) | **PUT** /api/v1/bookings/{bookingId}/project/meetings/{meetingId} | Modifie un rendez-vous (organisateur ou marque) ; un nouvel horaire redemande la réponse de chacun


# **cancelProjectMeeting**
> MeetingView cancelProjectMeeting(bookingId, meetingId)

Annule un rendez-vous (organisateur ou marque) ; les invités sont prévenus

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectMeetingsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String meetingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.cancelProjectMeeting(bookingId, meetingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectMeetingsApi->cancelProjectMeeting: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **meetingId** | **String**|  | 

### Return type

[**MeetingView**](MeetingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createProjectMeeting**
> MeetingView createProjectMeeting(bookingId, meetingRequest)

Planifie un rendez-vous (la marque est toujours invitée) ; sans lien fourni, une salle de visio est générée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectMeetingsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MeetingRequest meetingRequest = ; // MeetingRequest | 

try {
    final response = api.createProjectMeeting(bookingId, meetingRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectMeetingsApi->createProjectMeeting: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **meetingRequest** | [**MeetingRequest**](MeetingRequest.md)|  | 

### Return type

[**MeetingView**](MeetingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myCalendar**
> List<CalendarItemView> myCalendar(from, to, tzOffsetMinutes)

Mon agenda sur [from, to[ (62 jours au plus), tous projets confondus

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectMeetingsApi();
final DateTime from = 2013-10-20; // DateTime | 
final DateTime to = 2013-10-20; // DateTime | 
final int tzOffsetMinutes = 56; // int | 

try {
    final response = api.myCalendar(from, to, tzOffsetMinutes);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectMeetingsApi->myCalendar: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **from** | **DateTime**|  | 
 **to** | **DateTime**|  | 
 **tzOffsetMinutes** | **int**|  | [optional] [default to 0]

### Return type

[**List&lt;CalendarItemView&gt;**](CalendarItemView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectCalendar**
> List<CalendarItemView> projectCalendar(bookingId, from, to, tzOffsetMinutes)

Calendrier du projet sur [from, to[ (62 jours au plus) : rendez-vous, échéances de jalons et de tâches, tournage ; tzOffsetMinutes = décalage du fuseau de l'utilisateur par rapport à UTC

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectMeetingsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final DateTime from = 2013-10-20; // DateTime | 
final DateTime to = 2013-10-20; // DateTime | 
final int tzOffsetMinutes = 56; // int | 

try {
    final response = api.projectCalendar(bookingId, from, to, tzOffsetMinutes);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectMeetingsApi->projectCalendar: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **from** | **DateTime**|  | 
 **to** | **DateTime**|  | 
 **tzOffsetMinutes** | **int**|  | [optional] [default to 0]

### Return type

[**List&lt;CalendarItemView&gt;**](CalendarItemView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectMeetingIcs**
> String projectMeetingIcs(bookingId, meetingId)

Le rendez-vous au format iCalendar (.ics), à ajouter à l'agenda du téléphone

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectMeetingsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String meetingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.projectMeetingIcs(bookingId, meetingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectMeetingsApi->projectMeetingIcs: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **meetingId** | **String**|  | 

### Return type

**String**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectMeetings**
> List<MeetingView> projectMeetings(bookingId)

Rendez-vous du projet, par date (un créateur ne voit que ceux où il est invité)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectMeetingsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.projectMeetings(bookingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectMeetingsApi->projectMeetings: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 

### Return type

[**List&lt;MeetingView&gt;**](MeetingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **respondToProjectMeeting**
> MeetingView respondToProjectMeeting(bookingId, meetingId, meetingResponseRequest)

Accepte ou refuse un rendez-vous auquel on est invité

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectMeetingsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String meetingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MeetingResponseRequest meetingResponseRequest = ; // MeetingResponseRequest | 

try {
    final response = api.respondToProjectMeeting(bookingId, meetingId, meetingResponseRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectMeetingsApi->respondToProjectMeeting: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **meetingId** | **String**|  | 
 **meetingResponseRequest** | [**MeetingResponseRequest**](MeetingResponseRequest.md)|  | 

### Return type

[**MeetingView**](MeetingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateProjectMeeting**
> MeetingView updateProjectMeeting(bookingId, meetingId, meetingRequest)

Modifie un rendez-vous (organisateur ou marque) ; un nouvel horaire redemande la réponse de chacun

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectMeetingsApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String meetingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MeetingRequest meetingRequest = ; // MeetingRequest | 

try {
    final response = api.updateProjectMeeting(bookingId, meetingId, meetingRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectMeetingsApi->updateProjectMeeting: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **meetingId** | **String**|  | 
 **meetingRequest** | [**MeetingRequest**](MeetingRequest.md)|  | 

### Return type

[**MeetingView**](MeetingView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

