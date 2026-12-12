# yougc_api.model.ContractView

## Load the model package
```dart
import 'package:yougc_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**bookingId** | **String** |  | [optional] 
**creatorId** | **String** |  | [optional] 
**creatorName** | **String** |  | [optional] 
**templateId** | **String** |  | [optional] 
**language** | **String** |  | [optional] 
**title** | **String** |  | [optional] 
**body** | **String** |  | [optional] 
**usageScopes** | [**List&lt;UsageScope&gt;**](UsageScope.md) |  | [optional] 
**territoryCodes** | **List&lt;String&gt;** |  | [optional] 
**worldwide** | **bool** |  | [optional] 
**perpetual** | **bool** |  | [optional] 
**usageMonths** | **int** |  | [optional] 
**exclusivityMonths** | **int** |  | [optional] 
**exclusivityNote** | **String** |  | [optional] 
**fee** | **num** |  | [optional] 
**currency** | **String** |  | [optional] 
**status** | [**ContractStatus**](ContractStatus.md) |  | [optional] 
**version** | **int** |  | [optional] 
**contentHash** | **String** |  | [optional] 
**proposedAt** | [**DateTime**](DateTime.md) |  | [optional] 
**declineReason** | **String** |  | [optional] 
**declinedAt** | [**DateTime**](DateTime.md) |  | [optional] 
**signatures** | [**List&lt;ContractSignatureView&gt;**](ContractSignatureView.md) |  | [optional] 
**createdAt** | [**DateTime**](DateTime.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


