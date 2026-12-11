# yougc_api.model.BookingView

## Load the model package
```dart
import 'package:yougc_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**briefId** | **String** |  | [optional] 
**brandId** | **String** |  | [optional] 
**suggestedTeamId** | **String** |  | [optional] 
**campaignProposalId** | **String** |  | [optional] 
**bookingMode** | [**BookingMode**](BookingMode.md) |  | [optional] 
**status** | [**BookingStatus**](BookingStatus.md) |  | [optional] 
**totalCost** | **num** |  | [optional] 
**currency** | **String** |  | [optional] 
**platformFee** | **num** |  | [optional] 
**shootDate** | [**DateTime**](DateTime.md) |  | [optional] 
**shootLocation** | **String** |  | [optional] 
**members** | [**List&lt;BookingMemberView&gt;**](BookingMemberView.md) |  | [optional] 
**unfilledRoles** | [**List&lt;CreativeRole&gt;**](CreativeRole.md) |  | [optional] 
**createdAt** | [**DateTime**](DateTime.md) |  | [optional] 
**title** | **String** |  | [optional] 
**deliveryDays** | **int** |  | [optional] 
**sourceType** | [**BookingSource**](BookingSource.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


