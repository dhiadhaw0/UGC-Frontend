# yougc_api.api.ModerationApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**mine**](ModerationApi.md#mine) | **GET** /api/v1/reports/mine | Mes signalements et leur état
[**report**](ModerationApi.md#report) | **POST** /api/v1/reports | Signale un message de mes conversations ou un élément de portfolio


# **mine**
> List<ReportView> mine()

Mes signalements et leur état

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getModerationApi();

try {
    final response = api.mine();
    print(response);
} catch on DioException (e) {
    print('Exception when calling ModerationApi->mine: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;ReportView&gt;**](ReportView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **report**
> ReportView report(reportRequest)

Signale un message de mes conversations ou un élément de portfolio

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getModerationApi();
final ReportRequest reportRequest = ; // ReportRequest | 

try {
    final response = api.report(reportRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ModerationApi->report: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **reportRequest** | [**ReportRequest**](ReportRequest.md)|  | 

### Return type

[**ReportView**](ReportView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

