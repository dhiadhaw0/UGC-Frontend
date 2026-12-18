# yougc_api.api.WalletApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminWithdrawals**](WalletApi.md#adminwithdrawals) | **GET** /api/v1/admin/withdrawals | File des retraits (les demandes ouvertes d&#39;abord) avec le compte bancaire en clair pour faire le virement
[**cancelWithdrawal**](WalletApi.md#cancelwithdrawal) | **POST** /api/v1/creators/me/wallet/withdrawals/{withdrawalId}/cancel | Retire ma demande tant qu&#39;elle n&#39;est pas traitée : le montant revient sur mon solde
[**exportWithdrawals**](WalletApi.md#exportwithdrawals) | **GET** /api/v1/admin/withdrawals/export | Export CSV des retraits (au plus 5 000 lignes, filtre status facultatif) ; le numéro de compte n&#39;y figure qu&#39;en 4 derniers caractères
[**markWithdrawalPaid**](WalletApi.md#markwithdrawalpaid) | **POST** /api/v1/admin/withdrawals/{withdrawalId}/paid | Le virement a été fait : le marque payé avec sa référence bancaire (audité)
[**myWallet**](WalletApi.md#mywallet) | **GET** /api/v1/creators/me/wallet | Mon portefeuille : mode de versement, soldes par devise, compte bancaire (4 derniers caractères), retrait ouvert
[**myWithdrawals**](WalletApi.md#mywithdrawals) | **GET** /api/v1/creators/me/wallet/withdrawals | Mes demandes de retrait, de la plus récente à la plus ancienne
[**rejectWithdrawal**](WalletApi.md#rejectwithdrawal) | **POST** /api/v1/admin/withdrawals/{withdrawalId}/reject | Refuse le retrait : le montant retourne au solde du créateur, qui reçoit le motif (audité)
[**requestWithdrawal**](WalletApi.md#requestwithdrawal) | **POST** /api/v1/creators/me/wallet/withdrawals | Demande un retrait (une seule demande ouverte à la fois ; le montant est retenu aussitôt) — Idempotency-Key obligatoire
[**saveWalletBankAccount**](WalletApi.md#savewalletbankaccount) | **PUT** /api/v1/creators/me/wallet/bank-account | Enregistre mon compte bancaire (RIB ou IBAN, chiffré ; seuls les 4 derniers caractères sont relus)
[**setPayoutMode**](WalletApi.md#setpayoutmode) | **PUT** /api/v1/creators/me/wallet/payout-mode | Choisit STRIPE (transfert automatique, exige un compte prêt) ou WALLET (portefeuille + retrait manuel)
[**walletEntries**](WalletApi.md#walletentries) | **GET** /api/v1/creators/me/wallet/entries | Le registre de mon solde (crédits, retraits retenus et rendus), du plus récent au plus ancien


# **adminWithdrawals**
> PageResponseWithdrawalView adminWithdrawals(status, page, size, sort)

File des retraits (les demandes ouvertes d'abord) avec le compte bancaire en clair pour faire le virement

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final WithdrawalStatus status = ; // WithdrawalStatus | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.adminWithdrawals(status, page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->adminWithdrawals: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**WithdrawalStatus**](.md)|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseWithdrawalView**](PageResponseWithdrawalView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **cancelWithdrawal**
> WithdrawalView cancelWithdrawal(withdrawalId)

Retire ma demande tant qu'elle n'est pas traitée : le montant revient sur mon solde

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final String withdrawalId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.cancelWithdrawal(withdrawalId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->cancelWithdrawal: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **withdrawalId** | **String**|  | 

### Return type

[**WithdrawalView**](WithdrawalView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **exportWithdrawals**
> String exportWithdrawals(status)

Export CSV des retraits (au plus 5 000 lignes, filtre status facultatif) ; le numéro de compte n'y figure qu'en 4 derniers caractères

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final WithdrawalStatus status = ; // WithdrawalStatus | 

try {
    final response = api.exportWithdrawals(status);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->exportWithdrawals: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**WithdrawalStatus**](.md)|  | [optional] 

### Return type

**String**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **markWithdrawalPaid**
> WithdrawalView markWithdrawalPaid(withdrawalId, withdrawalPaidRequest)

Le virement a été fait : le marque payé avec sa référence bancaire (audité)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final String withdrawalId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final WithdrawalPaidRequest withdrawalPaidRequest = ; // WithdrawalPaidRequest | 

try {
    final response = api.markWithdrawalPaid(withdrawalId, withdrawalPaidRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->markWithdrawalPaid: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **withdrawalId** | **String**|  | 
 **withdrawalPaidRequest** | [**WithdrawalPaidRequest**](WithdrawalPaidRequest.md)|  | 

### Return type

[**WithdrawalView**](WithdrawalView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myWallet**
> WalletView myWallet()

Mon portefeuille : mode de versement, soldes par devise, compte bancaire (4 derniers caractères), retrait ouvert

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();

try {
    final response = api.myWallet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->myWallet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**WalletView**](WalletView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myWithdrawals**
> PageResponseWithdrawalView myWithdrawals(page, size, sort)

Mes demandes de retrait, de la plus récente à la plus ancienne

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myWithdrawals(page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->myWithdrawals: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseWithdrawalView**](PageResponseWithdrawalView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rejectWithdrawal**
> WithdrawalView rejectWithdrawal(withdrawalId, withdrawalRejectRequest)

Refuse le retrait : le montant retourne au solde du créateur, qui reçoit le motif (audité)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final String withdrawalId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final WithdrawalRejectRequest withdrawalRejectRequest = ; // WithdrawalRejectRequest | 

try {
    final response = api.rejectWithdrawal(withdrawalId, withdrawalRejectRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->rejectWithdrawal: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **withdrawalId** | **String**|  | 
 **withdrawalRejectRequest** | [**WithdrawalRejectRequest**](WithdrawalRejectRequest.md)|  | 

### Return type

[**WithdrawalView**](WithdrawalView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **requestWithdrawal**
> WithdrawalView requestWithdrawal(withdrawalCreateRequest, idempotencyKey)

Demande un retrait (une seule demande ouverte à la fois ; le montant est retenu aussitôt) — Idempotency-Key obligatoire

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final WithdrawalCreateRequest withdrawalCreateRequest = ; // WithdrawalCreateRequest | 
final String idempotencyKey = idempotencyKey_example; // String | 

try {
    final response = api.requestWithdrawal(withdrawalCreateRequest, idempotencyKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->requestWithdrawal: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **withdrawalCreateRequest** | [**WithdrawalCreateRequest**](WithdrawalCreateRequest.md)|  | 
 **idempotencyKey** | **String**|  | [optional] 

### Return type

[**WithdrawalView**](WithdrawalView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveWalletBankAccount**
> WalletView saveWalletBankAccount(walletBankAccountRequest)

Enregistre mon compte bancaire (RIB ou IBAN, chiffré ; seuls les 4 derniers caractères sont relus)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final WalletBankAccountRequest walletBankAccountRequest = ; // WalletBankAccountRequest | 

try {
    final response = api.saveWalletBankAccount(walletBankAccountRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->saveWalletBankAccount: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **walletBankAccountRequest** | [**WalletBankAccountRequest**](WalletBankAccountRequest.md)|  | 

### Return type

[**WalletView**](WalletView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setPayoutMode**
> WalletView setPayoutMode(payoutModeRequest)

Choisit STRIPE (transfert automatique, exige un compte prêt) ou WALLET (portefeuille + retrait manuel)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final PayoutModeRequest payoutModeRequest = ; // PayoutModeRequest | 

try {
    final response = api.setPayoutMode(payoutModeRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->setPayoutMode: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **payoutModeRequest** | [**PayoutModeRequest**](PayoutModeRequest.md)|  | 

### Return type

[**WalletView**](WalletView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **walletEntries**
> PageResponseWalletEntryView walletEntries(page, size, sort)

Le registre de mon solde (crédits, retraits retenus et rendus), du plus récent au plus ancien

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getWalletApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.walletEntries(page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling WalletApi->walletEntries: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseWalletEntryView**](PageResponseWalletEntryView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

