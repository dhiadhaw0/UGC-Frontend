# yougc_api.api.MatchingApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**basket**](MatchingApi.md#basket) | **POST** /api/v1/briefs/{briefId}/team | BUILD : enregistre le panier d&#39;équipe et renvoie le total en direct face au budget
[**campaignProposals**](MatchingApi.md#campaignproposals) | **GET** /api/v1/briefs/{briefId}/campaign-proposals | Propositions de campagne S/M/L (2 à 3) avec budget et livrables
[**select**](MatchingApi.md#select) | **POST** /api/v1/briefs/{briefId}/suggested-teams/{teamId}/select | Choisit une équipe (les autres sont rejetées) ; déclenche la création du booking
[**selectCampaign**](MatchingApi.md#selectcampaign) | **POST** /api/v1/briefs/{briefId}/campaign-proposals/{proposalId}/select | Choisit une proposition de campagne (les autres sont rejetées)
[**suggestedTeams**](MatchingApi.md#suggestedteams) | **GET** /api/v1/briefs/{briefId}/suggested-teams | Équipes proposées pour le brief (3 par règles en SUGGEST, sur mesure en CURATED, panier en BUILD)


# **basket**
> BasketView basket(briefId, basketRequest)

BUILD : enregistre le panier d'équipe et renvoie le total en direct face au budget

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getMatchingApi();
final String briefId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final BasketRequest basketRequest = ; // BasketRequest | 

try {
    final response = api.basket(briefId, basketRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MatchingApi->basket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **briefId** | **String**|  | 
 **basketRequest** | [**BasketRequest**](BasketRequest.md)|  | 

### Return type

[**BasketView**](BasketView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **campaignProposals**
> List<CampaignProposalView> campaignProposals(briefId)

Propositions de campagne S/M/L (2 à 3) avec budget et livrables

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getMatchingApi();
final String briefId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.campaignProposals(briefId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MatchingApi->campaignProposals: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **briefId** | **String**|  | 

### Return type

[**List&lt;CampaignProposalView&gt;**](CampaignProposalView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **select**
> TeamView select(briefId, teamId)

Choisit une équipe (les autres sont rejetées) ; déclenche la création du booking

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getMatchingApi();
final String briefId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String teamId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.select(briefId, teamId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MatchingApi->select: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **briefId** | **String**|  | 
 **teamId** | **String**|  | 

### Return type

[**TeamView**](TeamView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **selectCampaign**
> CampaignProposalView selectCampaign(briefId, proposalId)

Choisit une proposition de campagne (les autres sont rejetées)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getMatchingApi();
final String briefId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String proposalId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.selectCampaign(briefId, proposalId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MatchingApi->selectCampaign: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **briefId** | **String**|  | 
 **proposalId** | **String**|  | 

### Return type

[**CampaignProposalView**](CampaignProposalView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **suggestedTeams**
> List<TeamView> suggestedTeams(briefId)

Équipes proposées pour le brief (3 par règles en SUGGEST, sur mesure en CURATED, panier en BUILD)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getMatchingApi();
final String briefId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.suggestedTeams(briefId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MatchingApi->suggestedTeams: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **briefId** | **String**|  | 

### Return type

[**List&lt;TeamView&gt;**](TeamView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

