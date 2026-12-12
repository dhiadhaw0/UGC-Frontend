# yougc_api.api.ContentApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminContentPages**](ContentApi.md#admincontentpages) | **GET** /api/v1/admin/content/pages | Toutes les pages de contenu, publiées ou non (filtrables par famille)
[**contentPage**](ContentApi.md#contentpage) | **GET** /api/v1/content/pages/{kind}/{slug} | Une page publiée (public) : langue demandée ou, à défaut, français ; 404 sinon
[**contentPages**](ContentApi.md#contentpages) | **GET** /api/v1/content/pages | Pages publiées d&#39;une famille (public) : langue demandée ou, à défaut, français
[**createContentPage**](ContentApi.md#createcontentpage) | **POST** /api/v1/admin/content/pages | Crée une page (409 CONTENT_ALREADY_EXISTS pour une même famille, un même identifiant et une même langue)
[**deleteContentPage**](ContentApi.md#deletecontentpage) | **DELETE** /api/v1/admin/content/pages/{pageId} | Supprime une page
[**updateContentPage**](ContentApi.md#updatecontentpage) | **PUT** /api/v1/admin/content/pages/{pageId} | Modifie une page (famille, identifiant et langue ne changent pas)


# **adminContentPages**
> List<ContentPageView> adminContentPages(kind)

Toutes les pages de contenu, publiées ou non (filtrables par famille)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContentApi();
final ContentKind kind = ; // ContentKind | 

try {
    final response = api.adminContentPages(kind);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ContentApi->adminContentPages: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kind** | [**ContentKind**](.md)|  | [optional] 

### Return type

[**List&lt;ContentPageView&gt;**](ContentPageView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contentPage**
> ContentPageView contentPage(kind, slug, language)

Une page publiée (public) : langue demandée ou, à défaut, français ; 404 sinon

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContentApi();
final ContentKind kind = ; // ContentKind | 
final String slug = slug_example; // String | 
final String language = language_example; // String | 

try {
    final response = api.contentPage(kind, slug, language);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ContentApi->contentPage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kind** | [**ContentKind**](.md)|  | 
 **slug** | **String**|  | 
 **language** | **String**|  | [optional] 

### Return type

[**ContentPageView**](ContentPageView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contentPages**
> List<ContentPageSummary> contentPages(kind, language, category)

Pages publiées d'une famille (public) : langue demandée ou, à défaut, français

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContentApi();
final ContentKind kind = ; // ContentKind | 
final String language = language_example; // String | 
final String category = category_example; // String | 

try {
    final response = api.contentPages(kind, language, category);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ContentApi->contentPages: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kind** | [**ContentKind**](.md)|  | 
 **language** | **String**|  | [optional] 
 **category** | **String**|  | [optional] 

### Return type

[**List&lt;ContentPageSummary&gt;**](ContentPageSummary.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createContentPage**
> ContentPageView createContentPage(contentPageRequest)

Crée une page (409 CONTENT_ALREADY_EXISTS pour une même famille, un même identifiant et une même langue)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContentApi();
final ContentPageRequest contentPageRequest = ; // ContentPageRequest | 

try {
    final response = api.createContentPage(contentPageRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ContentApi->createContentPage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contentPageRequest** | [**ContentPageRequest**](ContentPageRequest.md)|  | 

### Return type

[**ContentPageView**](ContentPageView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteContentPage**
> deleteContentPage(pageId)

Supprime une page

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContentApi();
final String pageId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteContentPage(pageId);
} catch on DioException (e) {
    print('Exception when calling ContentApi->deleteContentPage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **pageId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateContentPage**
> ContentPageView updateContentPage(pageId, contentPageRequest)

Modifie une page (famille, identifiant et langue ne changent pas)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getContentApi();
final String pageId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ContentPageRequest contentPageRequest = ; // ContentPageRequest | 

try {
    final response = api.updateContentPage(pageId, contentPageRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ContentApi->updateContentPage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **pageId** | **String**|  | 
 **contentPageRequest** | [**ContentPageRequest**](ContentPageRequest.md)|  | 

### Return type

[**ContentPageView**](ContentPageView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

