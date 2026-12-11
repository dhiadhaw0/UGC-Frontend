# yougc_api.model.PaymentView

## Load the model package
```dart
import 'package:yougc_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**bookingId** | **String** |  | [optional] 
**amount** | **num** |  | [optional] 
**platformFee** | **num** |  | [optional] 
**currency** | **String** |  | [optional] 
**status** | [**PaymentStatus**](PaymentStatus.md) |  | [optional] 
**paidAt** | [**DateTime**](DateTime.md) |  | [optional] 
**escrowBalance** | **num** |  | [optional] 
**splits** | [**List&lt;SplitView&gt;**](SplitView.md) |  | [optional] 
**refunds** | [**List&lt;RefundView&gt;**](RefundView.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


