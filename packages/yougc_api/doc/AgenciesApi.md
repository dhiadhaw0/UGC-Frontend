# yougc_api.api.AgenciesApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**acceptAgencyInvitation**](AgenciesApi.md#acceptagencyinvitation) | **POST** /api/v1/agency-invitations/{id}/accept | Accepte une invitation : je rejoins l&#39;agence avec une part de 0 % jusqu&#39;à ce que le propriétaire la fixe
[**agencyInvitations**](AgenciesApi.md#agencyinvitations) | **GET** /api/v1/creators/me/agency-invitations | Mes invitations à rejoindre une agence
[**createAgency**](AgenciesApi.md#createagency) | **POST** /api/v1/agencies | Crée mon agence (je suis propriétaire, avec 100 % des revenus)
[**creatorAgency**](AgenciesApi.md#creatoragency) | **GET** /api/v1/creators/{creatorId}/agency | Profil public de l&#39;agence dont ce créateur est propriétaire (sans pourcentages) ; 404 sinon
[**declineAgencyInvitation**](AgenciesApi.md#declineagencyinvitation) | **POST** /api/v1/agency-invitations/{id}/decline | Refuse une invitation
[**inviteAgencyMember**](AgenciesApi.md#inviteagencymember) | **POST** /api/v1/agencies/me/members | Invite un créateur dans mon agence (propriétaire)
[**leaveAgency**](AgenciesApi.md#leaveagency) | **POST** /api/v1/agencies/me/leave | Quitte mon agence (impossible pour le propriétaire)
[**myAgency**](AgenciesApi.md#myagency) | **GET** /api/v1/agencies/me | Mon agence (propriétaire ou membre actif), parts comprises ; 404 si je n&#39;en ai pas
[**myAgencyPayouts**](AgenciesApi.md#myagencypayouts) | **GET** /api/v1/creators/me/agency-payouts | Ce que j&#39;ai reçu en tant que membre d&#39;une agence, part libérée par part libérée
[**removeAgencyMember**](AgenciesApi.md#removeagencymember) | **DELETE** /api/v1/agencies/me/members/{creatorId} | Retire un membre (ou annule son invitation) ; sa part revient au propriétaire
[**setAgencyShares**](AgenciesApi.md#setagencyshares) | **PUT** /api/v1/agencies/me/shares | Fixe la part de chaque membre actif (somme 100 %) ; n&#39;agit que sur les réservations futures
[**updateMyAgency**](AgenciesApi.md#updatemyagency) | **PUT** /api/v1/agencies/me | Modifie le profil de mon agence et son responsable de compte (propriétaire)


# **acceptAgencyInvitation**
> AgencyView acceptAgencyInvitation(id)

Accepte une invitation : je rejoins l'agence avec une part de 0 % jusqu'à ce que le propriétaire la fixe

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.acceptAgencyInvitation(id);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->acceptAgencyInvitation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**AgencyView**](AgencyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **agencyInvitations**
> List<AgencyInvitationView> agencyInvitations()

Mes invitations à rejoindre une agence

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();

try {
    final response = api.agencyInvitations();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->agencyInvitations: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;AgencyInvitationView&gt;**](AgencyInvitationView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAgency**
> AgencyView createAgency(agencyCreateRequest)

Crée mon agence (je suis propriétaire, avec 100 % des revenus)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();
final AgencyCreateRequest agencyCreateRequest = ; // AgencyCreateRequest | 

try {
    final response = api.createAgency(agencyCreateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->createAgency: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agencyCreateRequest** | [**AgencyCreateRequest**](AgencyCreateRequest.md)|  | 

### Return type

[**AgencyView**](AgencyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **creatorAgency**
> AgencyPublicView creatorAgency(creatorId)

Profil public de l'agence dont ce créateur est propriétaire (sans pourcentages) ; 404 sinon

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.creatorAgency(creatorId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->creatorAgency: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **creatorId** | **String**|  | 

### Return type

[**AgencyPublicView**](AgencyPublicView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **declineAgencyInvitation**
> declineAgencyInvitation(id)

Refuse une invitation

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();
final String id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.declineAgencyInvitation(id);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->declineAgencyInvitation: $e\n');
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

# **inviteAgencyMember**
> AgencyView inviteAgencyMember(agencyInviteRequest)

Invite un créateur dans mon agence (propriétaire)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();
final AgencyInviteRequest agencyInviteRequest = ; // AgencyInviteRequest | 

try {
    final response = api.inviteAgencyMember(agencyInviteRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->inviteAgencyMember: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agencyInviteRequest** | [**AgencyInviteRequest**](AgencyInviteRequest.md)|  | 

### Return type

[**AgencyView**](AgencyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **leaveAgency**
> leaveAgency()

Quitte mon agence (impossible pour le propriétaire)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();

try {
    api.leaveAgency();
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->leaveAgency: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myAgency**
> AgencyView myAgency()

Mon agence (propriétaire ou membre actif), parts comprises ; 404 si je n'en ai pas

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();

try {
    final response = api.myAgency();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->myAgency: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**AgencyView**](AgencyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **myAgencyPayouts**
> PageResponseAgencyPayoutView myAgencyPayouts(page, size, sort)

Ce que j'ai reçu en tant que membre d'une agence, part libérée par part libérée

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.myAgencyPayouts(page, size, sort);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->myAgencyPayouts: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**PageResponseAgencyPayoutView**](PageResponseAgencyPayoutView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **removeAgencyMember**
> AgencyView removeAgencyMember(creatorId)

Retire un membre (ou annule son invitation) ; sa part revient au propriétaire

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();
final String creatorId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.removeAgencyMember(creatorId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->removeAgencyMember: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **creatorId** | **String**|  | 

### Return type

[**AgencyView**](AgencyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setAgencyShares**
> AgencyView setAgencyShares(agencySharesRequest)

Fixe la part de chaque membre actif (somme 100 %) ; n'agit que sur les réservations futures

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();
final AgencySharesRequest agencySharesRequest = ; // AgencySharesRequest | 

try {
    final response = api.setAgencyShares(agencySharesRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->setAgencyShares: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agencySharesRequest** | [**AgencySharesRequest**](AgencySharesRequest.md)|  | 

### Return type

[**AgencyView**](AgencyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateMyAgency**
> AgencyView updateMyAgency(agencyUpdateRequest)

Modifie le profil de mon agence et son responsable de compte (propriétaire)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAgenciesApi();
final AgencyUpdateRequest agencyUpdateRequest = ; // AgencyUpdateRequest | 

try {
    final response = api.updateMyAgency(agencyUpdateRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AgenciesApi->updateMyAgency: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agencyUpdateRequest** | [**AgencyUpdateRequest**](AgencyUpdateRequest.md)|  | 

### Return type

[**AgencyView**](AgencyView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

