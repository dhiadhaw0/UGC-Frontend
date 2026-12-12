# yougc_api.model.MeetingView

## Load the model package
```dart
import 'package:yougc_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**bookingId** | **String** |  | [optional] 
**title** | **String** |  | [optional] 
**description** | **String** |  | [optional] 
**startsAt** | [**DateTime**](DateTime.md) |  | [optional] 
**endsAt** | [**DateTime**](DateTime.md) |  | [optional] 
**durationMinutes** | **int** |  | [optional] 
**meetingUrl** | **String** |  | [optional] 
**status** | [**MeetingStatus**](MeetingStatus.md) |  | [optional] 
**organizerName** | **String** |  | [optional] 
**organizerRole** | **String** |  | [optional] 
**attendees** | [**List&lt;MeetingAttendeeView&gt;**](MeetingAttendeeView.md) |  | [optional] 
**myResponse** | [**MeetingResponse**](MeetingResponse.md) |  | [optional] 
**canManage** | **bool** |  | [optional] 
**conflicts** | **List&lt;String&gt;** |  | [optional] 
**createdAt** | [**DateTime**](DateTime.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


