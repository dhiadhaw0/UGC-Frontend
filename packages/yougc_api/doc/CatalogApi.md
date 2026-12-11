# yougc_api.api.CatalogApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**campaignSizes**](CatalogApi.md#campaignsizes) | **GET** /api/v1/campaign-sizes | Tailles de campagne S / M / L : budget, volumes de livrables et rôles prédéfinis
[**productionType**](CatalogApi.md#productiontype) | **GET** /api/v1/production-types/{id} | Détail d&#39;un type de production
[**productionTypes**](CatalogApi.md#productiontypes) | **GET** /api/v1/production-types | Types de production actifs (filtrables par catégorie) avec modes de réservation et rôles par défaut
[**rateRanges1**](CatalogApi.md#rateranges1) | **GET** /api/v1/rate-ranges | Fourchettes de tarifs par rôle et par palier (filtrables)


# **campaignSizes**
> List<CampaignSizeView> campaignSizes()

Tailles de campagne S / M / L : budget, volumes de livrables et rôles prédéfinis

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCatalogApi();

try {
    final response = api.campaignSizes();
    print(response);
} catch on DioException (e) {
    print('Exception when calling CatalogApi->campaignSizes: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;CampaignSizeView&gt;**](CampaignSizeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **productionType**
> ProductionTypeView productionType(id)

Détail d'un type de production

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCatalogApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.productionType(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CatalogApi->productionType: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**ProductionTypeView**](ProductionTypeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **productionTypes**
> List<ProductionTypeView> productionTypes(category)

Types de production actifs (filtrables par catégorie) avec modes de réservation et rôles par défaut

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCatalogApi();
final ProductionCategory category = ; // ProductionCategory | 

try {
    final response = api.productionTypes(category);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CatalogApi->productionTypes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **category** | [**ProductionCategory**](.md)|  | [optional] 

### Return type

[**List&lt;ProductionTypeView&gt;**](ProductionTypeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rateRanges1**
> List<RateRangeView> rateRanges1(role, budgetTier)

Fourchettes de tarifs par rôle et par palier (filtrables)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getCatalogApi();
final CreativeRole role = ; // CreativeRole | 
final BudgetTier budgetTier = ; // BudgetTier | 

try {
    final response = api.rateRanges1(role, budgetTier);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CatalogApi->rateRanges1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **role** | [**CreativeRole**](.md)|  | [optional] 
 **budgetTier** | [**BudgetTier**](.md)|  | [optional] 

### Return type

[**List&lt;RateRangeView&gt;**](RateRangeView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

