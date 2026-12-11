# yougc_api.api.AuthApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**forgotPassword**](AuthApi.md#forgotpassword) | **POST** /api/v1/auth/forgot-password | Demande de réinitialisation du mot de passe (réponse identique que le compte existe ou non)
[**login**](AuthApi.md#login) | **POST** /api/v1/auth/login | Connexion : JWT d&#39;accès (15 min) + refresh token
[**logout**](AuthApi.md#logout) | **POST** /api/v1/auth/logout | Déconnexion : révoque le refresh token
[**refresh**](AuthApi.md#refresh) | **POST** /api/v1/auth/refresh | Rotation du refresh token (l&#39;ancien est révoqué)
[**register**](AuthApi.md#register) | **POST** /api/v1/auth/register | Inscription d&#39;une marque ou d&#39;un créateur (e-mail de vérification envoyé)
[**resendVerification**](AuthApi.md#resendverification) | **POST** /api/v1/auth/resend-verification | Renvoie l&#39;e-mail de vérification (réponse identique que le compte existe ou non)
[**resetPassword**](AuthApi.md#resetpassword) | **POST** /api/v1/auth/reset-password | Définit un nouveau mot de passe avec le jeton reçu par e-mail (révoque toutes les sessions)
[**verifyEmail**](AuthApi.md#verifyemail) | **POST** /api/v1/auth/verify-email | Valide l&#39;adresse e-mail avec le jeton reçu par e-mail


# **forgotPassword**
> forgotPassword(emailRequest)

Demande de réinitialisation du mot de passe (réponse identique que le compte existe ou non)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAuthApi();
final EmailRequest emailRequest = ; // EmailRequest | 

try {
    api.forgotPassword(emailRequest);
} catch on DioException (e) {
    print('Exception when calling AuthApi->forgotPassword: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailRequest** | [**EmailRequest**](EmailRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **login**
> TokenResponse login(loginRequest)

Connexion : JWT d'accès (15 min) + refresh token

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAuthApi();
final LoginRequest loginRequest = ; // LoginRequest | 

try {
    final response = api.login(loginRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->login: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **loginRequest** | [**LoginRequest**](LoginRequest.md)|  | 

### Return type

[**TokenResponse**](TokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **logout**
> logout(logoutRequest)

Déconnexion : révoque le refresh token

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAuthApi();
final LogoutRequest logoutRequest = ; // LogoutRequest | 

try {
    api.logout(logoutRequest);
} catch on DioException (e) {
    print('Exception when calling AuthApi->logout: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **logoutRequest** | [**LogoutRequest**](LogoutRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **refresh**
> TokenResponse refresh(refreshRequest)

Rotation du refresh token (l'ancien est révoqué)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAuthApi();
final RefreshRequest refreshRequest = ; // RefreshRequest | 

try {
    final response = api.refresh(refreshRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->refresh: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refreshRequest** | [**RefreshRequest**](RefreshRequest.md)|  | 

### Return type

[**TokenResponse**](TokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **register**
> RegisterResponse register(registerRequest)

Inscription d'une marque ou d'un créateur (e-mail de vérification envoyé)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAuthApi();
final RegisterRequest registerRequest = ; // RegisterRequest | 

try {
    final response = api.register(registerRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->register: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **registerRequest** | [**RegisterRequest**](RegisterRequest.md)|  | 

### Return type

[**RegisterResponse**](RegisterResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resendVerification**
> resendVerification(emailRequest)

Renvoie l'e-mail de vérification (réponse identique que le compte existe ou non)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAuthApi();
final EmailRequest emailRequest = ; // EmailRequest | 

try {
    api.resendVerification(emailRequest);
} catch on DioException (e) {
    print('Exception when calling AuthApi->resendVerification: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailRequest** | [**EmailRequest**](EmailRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resetPassword**
> resetPassword(resetPasswordRequest)

Définit un nouveau mot de passe avec le jeton reçu par e-mail (révoque toutes les sessions)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAuthApi();
final ResetPasswordRequest resetPasswordRequest = ; // ResetPasswordRequest | 

try {
    api.resetPassword(resetPasswordRequest);
} catch on DioException (e) {
    print('Exception when calling AuthApi->resetPassword: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **resetPasswordRequest** | [**ResetPasswordRequest**](ResetPasswordRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **verifyEmail**
> verifyEmail(verifyEmailRequest)

Valide l'adresse e-mail avec le jeton reçu par e-mail

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getAuthApi();
final VerifyEmailRequest verifyEmailRequest = ; // VerifyEmailRequest | 

try {
    api.verifyEmail(verifyEmailRequest);
} catch on DioException (e) {
    print('Exception when calling AuthApi->verifyEmail: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **verifyEmailRequest** | [**VerifyEmailRequest**](VerifyEmailRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

