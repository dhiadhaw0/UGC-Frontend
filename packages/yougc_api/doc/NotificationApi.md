# yougc_api.api.NotificationApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**list4**](NotificationApi.md#list4) | **GET** /api/v1/notifications | Mes notifications in-app, les plus récentes d&#39;abord (unreadOnly&#x3D;true pour les non lues)
[**markAllRead**](NotificationApi.md#markallread) | **POST** /api/v1/notifications/read-all | Marque toutes mes notifications comme lues
[**markRead**](NotificationApi.md#markread) | **POST** /api/v1/notifications/{id}/read | Marque une notification comme lue
[**preferences**](NotificationApi.md#preferences) | **GET** /api/v1/notifications/preferences | Langue et préférences par canal (IN_APP, EMAIL, PUSH) et type de notification
[**registerDevice**](NotificationApi.md#registerdevice) | **POST** /api/v1/devices | Enregistre le jeton push (FCM) de l&#39;appareil courant
[**unreadCount**](NotificationApi.md#unreadcount) | **GET** /api/v1/notifications/unread-count | Nombre de notifications non lues
[**updatePreferences**](NotificationApi.md#updatepreferences) | **PUT** /api/v1/notifications/preferences | Met à jour la langue (fr / en) et/ou les préférences par canal et type


# **list4**
> PageResponseNotificationView list4(unreadOnly, page, size, sort)

Mes notifications in-app, les plus récentes d'abord (unreadOnly=true pour les non lues)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getNotificationApi();
final bool unreadOnly = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.list4(unreadOnly, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling NotificationApi->list4: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **unreadOnly** | **bool**|  | [optional] [default to false]
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseNotificationView**](PageResponseNotificationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **markAllRead**
> UnreadCountView markAllRead()

Marque toutes mes notifications comme lues

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getNotificationApi();

try {
    final response = api.markAllRead();
    print(response);
} catch on DioException (e) {
    print('Exception when calling NotificationApi->markAllRead: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**UnreadCountView**](UnreadCountView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **markRead**
> markRead(id)

Marque une notification comme lue

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getNotificationApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.markRead(id);
} catch on DioException (e) {
    print('Exception when calling NotificationApi->markRead: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **preferences**
> PreferencesView preferences()

Langue et préférences par canal (IN_APP, EMAIL, PUSH) et type de notification

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getNotificationApi();

try {
    final response = api.preferences();
    print(response);
} catch on DioException (e) {
    print('Exception when calling NotificationApi->preferences: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**PreferencesView**](PreferencesView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **registerDevice**
> registerDevice(registerDeviceRequest)

Enregistre le jeton push (FCM) de l'appareil courant

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getNotificationApi();
final RegisterDeviceRequest registerDeviceRequest = ; // RegisterDeviceRequest | 

try {
    api.registerDevice(registerDeviceRequest);
} catch on DioException (e) {
    print('Exception when calling NotificationApi->registerDevice: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **registerDeviceRequest** | [**RegisterDeviceRequest**](RegisterDeviceRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unreadCount**
> UnreadCountView unreadCount()

Nombre de notifications non lues

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getNotificationApi();

try {
    final response = api.unreadCount();
    print(response);
} catch on DioException (e) {
    print('Exception when calling NotificationApi->unreadCount: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**UnreadCountView**](UnreadCountView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updatePreferences**
> PreferencesView updatePreferences(preferencesUpdate)

Met à jour la langue (fr / en) et/ou les préférences par canal et type

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getNotificationApi();
final PreferencesUpdate preferencesUpdate = ; // PreferencesUpdate | 

try {
    final response = api.updatePreferences(preferencesUpdate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling NotificationApi->updatePreferences: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **preferencesUpdate** | [**PreferencesUpdate**](PreferencesUpdate.md)|  | 

### Return type

[**PreferencesView**](PreferencesView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

