# yougc_api.api.InvoicesApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminInvoices**](InvoicesApi.md#admininvoices) | **GET** /api/v1/admin/invoices | Tous les documents émis, filtrés par type et par année
[**invoicePdf**](InvoicesApi.md#invoicepdf) | **GET** /api/v1/invoices/{invoiceId}/pdf | Un document en PDF (destinataire ou admin ; 404 pour un tiers)
[**myBillingProfile**](InvoicesApi.md#mybillingprofile) | **GET** /api/v1/me/billing-profile | Mon identité de facturation (nom légal, matricule fiscal, adresse) ; 404 tant qu&#39;elle n&#39;est pas saisie
[**myInvoices**](InvoicesApi.md#myinvoices) | **GET** /api/v1/invoices | Mes factures de commission et relevés de paiement (du plus récent au plus ancien)
[**saveBillingProfile**](InvoicesApi.md#savebillingprofile) | **PUT** /api/v1/me/billing-profile | Enregistre mon identité de facturation (copiée sur les prochains documents ; les anciens ne changent pas)


# **adminInvoices**
> PageResponseInvoiceView adminInvoices(kind, year, page, size, sort)

Tous les documents émis, filtrés par type et par année

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getInvoicesApi();
final InvoiceKind kind = ; // InvoiceKind | 
final int year = 56; // int | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.adminInvoices(kind, year, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InvoicesApi->adminInvoices: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kind** | [**InvoiceKind**](.md)|  | [optional] 
 **year** | **int**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseInvoiceView**](PageResponseInvoiceView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **invoicePdf**
> String invoicePdf(invoiceId)

Un document en PDF (destinataire ou admin ; 404 pour un tiers)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getInvoicesApi();
final String invoiceId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.invoicePdf(invoiceId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InvoicesApi->invoicePdf: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **invoiceId** | **String**|  | 

### Return type

**String**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myBillingProfile**
> BillingProfileView myBillingProfile()

Mon identité de facturation (nom légal, matricule fiscal, adresse) ; 404 tant qu'elle n'est pas saisie

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getInvoicesApi();

try {
    final response = api.myBillingProfile();
    print(response);
} catch on DioException (e) {
    print('Exception when calling InvoicesApi->myBillingProfile: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BillingProfileView**](BillingProfileView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myInvoices**
> PageResponseInvoiceView myInvoices(kind, page, size, sort)

Mes factures de commission et relevés de paiement (du plus récent au plus ancien)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getInvoicesApi();
final InvoiceKind kind = ; // InvoiceKind | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myInvoices(kind, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InvoicesApi->myInvoices: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kind** | [**InvoiceKind**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseInvoiceView**](PageResponseInvoiceView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveBillingProfile**
> BillingProfileView saveBillingProfile(billingProfileRequest)

Enregistre mon identité de facturation (copiée sur les prochains documents ; les anciens ne changent pas)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getInvoicesApi();
final BillingProfileRequest billingProfileRequest = ; // BillingProfileRequest | 

try {
    final response = api.saveBillingProfile(billingProfileRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InvoicesApi->saveBillingProfile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **billingProfileRequest** | [**BillingProfileRequest**](BillingProfileRequest.md)|  | 

### Return type

[**BillingProfileView**](BillingProfileView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

