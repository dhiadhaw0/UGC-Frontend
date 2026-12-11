# yougc_api.api.AnalyticsApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**connect**](AnalyticsApi.md#connect) | **PUT** /api/v1/creators/me/social-connections/{platform} | Enregistre (ou remplace) le jeton obtenu avec le SDK du réseau : il est chiffré et jamais renvoyé
[**disconnect**](AnalyticsApi.md#disconnect) | **DELETE** /api/v1/creators/me/social-connections/{platform} | Révoque la connexion : le jeton est supprimé et les statistiques ne sont plus lues automatiquement
[**history**](AnalyticsApi.md#history) | **GET** /api/v1/ugc/campaign-creators/{id}/insights | Historique des instantanés d&#39;un contenu (le plus ancien d&#39;abord)
[**insights**](AnalyticsApi.md#insights) | **GET** /api/v1/ugc/campaigns/{id}/insights | Indicateurs de campagne (engagement, CPM, valeur média et ROI estimés) et classement des créateurs
[**mine1**](AnalyticsApi.md#mine1) | **GET** /api/v1/creators/me/social-connections | Mes connexions aux réseaux (état seulement, jamais de jeton)
[**record**](AnalyticsApi.md#record) | **POST** /api/v1/ugc/campaign-creators/{id}/insights | Saisit les performances d&#39;un contenu publié (vues, likes, commentaires, partages, saves) ; le FINAL doit être approuvé
[**report1**](AnalyticsApi.md#report1) | **GET** /api/v1/ugc/campaigns/{id}/report | Rapport de campagne à télécharger : format&#x3D;pdf ou format&#x3D;csv


# **connect**
> SocialConnectionView connect(platform, connectSocialRequest)

Enregistre (ou remplace) le jeton obtenu avec le SDK du réseau : il est chiffré et jamais renvoyé

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAnalyticsApi();
final SocialPlatform platform = ; // SocialPlatform | 
final ConnectSocialRequest connectSocialRequest = ; // ConnectSocialRequest | 

try {
    final response = api.connect(platform, connectSocialRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AnalyticsApi->connect: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **platform** | [**SocialPlatform**](.md)|  | 
 **connectSocialRequest** | [**ConnectSocialRequest**](ConnectSocialRequest.md)|  | 

### Return type

[**SocialConnectionView**](SocialConnectionView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **disconnect**
> disconnect(platform)

Révoque la connexion : le jeton est supprimé et les statistiques ne sont plus lues automatiquement

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAnalyticsApi();
final SocialPlatform platform = ; // SocialPlatform | 

try {
    api.disconnect(platform);
} catch on DioException (e) {
    print('Exception when calling AnalyticsApi->disconnect: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **platform** | [**SocialPlatform**](.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **history**
> List<InsightView> history(id)

Historique des instantanés d'un contenu (le plus ancien d'abord)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAnalyticsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.history(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AnalyticsApi->history: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**List&lt;InsightView&gt;**](InsightView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **insights**
> CampaignInsightsView insights(id)

Indicateurs de campagne (engagement, CPM, valeur média et ROI estimés) et classement des créateurs

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAnalyticsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.insights(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AnalyticsApi->insights: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**CampaignInsightsView**](CampaignInsightsView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mine1**
> List<SocialConnectionView> mine1()

Mes connexions aux réseaux (état seulement, jamais de jeton)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAnalyticsApi();

try {
    final response = api.mine1();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AnalyticsApi->mine1: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;SocialConnectionView&gt;**](SocialConnectionView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **record**
> InsightView record(id, insightRequest)

Saisit les performances d'un contenu publié (vues, likes, commentaires, partages, saves) ; le FINAL doit être approuvé

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAnalyticsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final InsightRequest insightRequest = ; // InsightRequest | 

try {
    final response = api.record(id, insightRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AnalyticsApi->record: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **insightRequest** | [**InsightRequest**](InsightRequest.md)|  | 

### Return type

[**InsightView**](InsightView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **report1**
> String report1(id, format)

Rapport de campagne à télécharger : format=pdf ou format=csv

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAnalyticsApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String format = format_example; // String | 

try {
    final response = api.report1(id, format);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AnalyticsApi->report1: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **format** | **String**|  | 

### Return type

**String**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

