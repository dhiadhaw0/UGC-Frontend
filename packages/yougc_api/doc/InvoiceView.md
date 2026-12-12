# yougc_api.model.InvoiceView

## Load the model package
```dart
import 'package:yougc_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**number** | **String** |  | [optional] 
**kind** | [**InvoiceKind**](InvoiceKind.md) |  | [optional] 
**issuedAt** | [**DateTime**](DateTime.md) |  | [optional] 
**currency** | **String** |  | [optional] 
**gross** | **num** |  | [optional] 
**commissionTtc** | **num** |  | [optional] 
**commissionHt** | **num** |  | [optional] 
**vatPercent** | **num** |  | [optional] 
**vatAmount** | **num** |  | [optional] 
**netPaid** | **num** |  | [optional] 
**withholdingPercent** | **num** |  | [optional] 
**withholdingAmount** | **num** |  | [optional] 
**description** | **String** |  | [optional] 
**issuerName** | **String** |  | [optional] 
**issuerTaxId** | **String** |  | [optional] 
**recipientName** | **String** |  | [optional] 
**recipientTaxId** | **String** |  | [optional] 
**recipientAddress** | **String** |  | [optional] 
**bookingId** | **String** |  | [optional] 
**ugcCampaignId** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


