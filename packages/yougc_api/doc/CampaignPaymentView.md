# yougc_api.model.CampaignPaymentView

## Load the model package
```dart
import 'package:yougc_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**campaignId** | **String** |  | [optional] 
**amount** | **num** |  | [optional] 
**platformFee** | **num** |  | [optional] 
**currency** | **String** |  | [optional] 
**status** | [**PaymentStatus**](PaymentStatus.md) |  | [optional] 
**paidAt** | [**DateTime**](DateTime.md) |  | [optional] 
**escrowBalance** | **num** |  | [optional] 
**splits** | [**List&lt;CampaignSplitView&gt;**](CampaignSplitView.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


