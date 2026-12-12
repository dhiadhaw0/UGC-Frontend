# yougc_api.api.ProjectFilesApi

## Load the API package
```dart
import 'package:yougc_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**addProjectFileVersion**](ProjectFilesApi.md#addprojectfileversion) | **POST** /api/v1/bookings/{bookingId}/project/files/{fileId}/versions | Dépose une nouvelle version d&#39;un fichier (50 au plus) ; les anciennes restent consultables
[**commentFileVersion**](ProjectFilesApi.md#commentfileversion) | **POST** /api/v1/bookings/{bookingId}/project/files/{fileId}/versions/{versionId}/comments | Commente une version, avec une position : milliseconde d&#39;une vidéo ou d&#39;un son, page d&#39;un PDF, ou point d&#39;une image (une seule ; 422 *_NOT_APPLICABLE sinon)
[**createProjectFile**](ProjectFilesApi.md#createprojectfile) | **POST** /api/v1/bookings/{bookingId}/project/files | Crée un fichier de projet (version 1) ; 409 PROJECT_FILE_NAME_TAKEN si le nom existe : ajouter une version
[**deleteFileComment**](ProjectFilesApi.md#deletefilecomment) | **DELETE** /api/v1/bookings/{bookingId}/project/files/{fileId}/versions/{versionId}/comments/{commentId} | Supprime un commentaire (la marque, ou son auteur)
[**deleteProjectFile**](ProjectFilesApi.md#deleteprojectfile) | **DELETE** /api/v1/bookings/{bookingId}/project/files/{fileId} | Supprime un fichier de projet avec ses versions et commentaires (la marque, ou son auteur)
[**deleteProjectFileVersion**](ProjectFilesApi.md#deleteprojectfileversion) | **DELETE** /api/v1/bookings/{bookingId}/project/files/{fileId}/versions/{versionId} | Supprime une version et ses commentaires (la marque, ou celui qui l&#39;a déposée) ; 409 LAST_VERSION pour la dernière
[**fileVersionComments**](ProjectFilesApi.md#fileversioncomments) | **GET** /api/v1/bookings/{bookingId}/project/files/{fileId}/versions/{versionId}/comments | Commentaires d&#39;une version, dans l&#39;ordre de lecture (position dans la vidéo, puis date)
[**presignProjectUpload**](ProjectFilesApi.md#presignprojectupload) | **POST** /api/v1/bookings/{bookingId}/project/files/presign | URL pré-signée pour envoyer un fichier du projet directement dans le stockage
[**projectFileVersions**](ProjectFilesApi.md#projectfileversions) | **GET** /api/v1/bookings/{bookingId}/project/files/{fileId}/versions | Historique des versions d&#39;un fichier, de la plus récente à la plus ancienne
[**projectFiles**](ProjectFilesApi.md#projectfiles) | **GET** /api/v1/bookings/{bookingId}/project/files | Fichiers du projet avec leur version courante (lien de téléchargement seulement si l&#39;analyse antivirus est saine)
[**reopenFileComment**](ProjectFilesApi.md#reopenfilecomment) | **POST** /api/v1/bookings/{bookingId}/project/files/{fileId}/versions/{versionId}/comments/{commentId}/reopen | Rouvre un commentaire résolu
[**resolveFileComment**](ProjectFilesApi.md#resolvefilecomment) | **POST** /api/v1/bookings/{bookingId}/project/files/{fileId}/versions/{versionId}/comments/{commentId}/resolve | Marque un commentaire comme résolu


# **addProjectFileVersion**
> ProjectFileVersionView addProjectFileVersion(bookingId, fileId, projectFileVersionRequest)

Dépose une nouvelle version d'un fichier (50 au plus) ; les anciennes restent consultables

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ProjectFileVersionRequest projectFileVersionRequest = ; // ProjectFileVersionRequest | 

try {
    final response = api.addProjectFileVersion(bookingId, fileId, projectFileVersionRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->addProjectFileVersion: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **fileId** | **String**|  | 
 **projectFileVersionRequest** | [**ProjectFileVersionRequest**](ProjectFileVersionRequest.md)|  | 

### Return type

[**ProjectFileVersionView**](ProjectFileVersionView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commentFileVersion**
> FileCommentView commentFileVersion(bookingId, fileId, versionId, fileCommentRequest)

Commente une version, avec une position : milliseconde d'une vidéo ou d'un son, page d'un PDF, ou point d'une image (une seule ; 422 *_NOT_APPLICABLE sinon)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String versionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final FileCommentRequest fileCommentRequest = ; // FileCommentRequest | 

try {
    final response = api.commentFileVersion(bookingId, fileId, versionId, fileCommentRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->commentFileVersion: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **fileId** | **String**|  | 
 **versionId** | **String**|  | 
 **fileCommentRequest** | [**FileCommentRequest**](FileCommentRequest.md)|  | 

### Return type

[**FileCommentView**](FileCommentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createProjectFile**
> ProjectFileView createProjectFile(bookingId, projectFileRequest)

Crée un fichier de projet (version 1) ; 409 PROJECT_FILE_NAME_TAKEN si le nom existe : ajouter une version

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final ProjectFileRequest projectFileRequest = ; // ProjectFileRequest | 

try {
    final response = api.createProjectFile(bookingId, projectFileRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->createProjectFile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **projectFileRequest** | [**ProjectFileRequest**](ProjectFileRequest.md)|  | 

### Return type

[**ProjectFileView**](ProjectFileView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteFileComment**
> deleteFileComment(bookingId, fileId, versionId, commentId)

Supprime un commentaire (la marque, ou son auteur)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String versionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String commentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteFileComment(bookingId, fileId, versionId, commentId);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->deleteFileComment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **fileId** | **String**|  | 
 **versionId** | **String**|  | 
 **commentId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteProjectFile**
> deleteProjectFile(bookingId, fileId)

Supprime un fichier de projet avec ses versions et commentaires (la marque, ou son auteur)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteProjectFile(bookingId, fileId);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->deleteProjectFile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **fileId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteProjectFileVersion**
> deleteProjectFileVersion(bookingId, fileId, versionId)

Supprime une version et ses commentaires (la marque, ou celui qui l'a déposée) ; 409 LAST_VERSION pour la dernière

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String versionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.deleteProjectFileVersion(bookingId, fileId, versionId);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->deleteProjectFileVersion: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **fileId** | **String**|  | 
 **versionId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **fileVersionComments**
> List<FileCommentView> fileVersionComments(bookingId, fileId, versionId)

Commentaires d'une version, dans l'ordre de lecture (position dans la vidéo, puis date)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String versionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.fileVersionComments(bookingId, fileId, versionId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->fileVersionComments: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **fileId** | **String**|  | 
 **versionId** | **String**|  | 

### Return type

[**List&lt;FileCommentView&gt;**](FileCommentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **presignProjectUpload**
> PresignedUpload presignProjectUpload(bookingId, presignRequest)

URL pré-signée pour envoyer un fichier du projet directement dans le stockage

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final PresignRequest presignRequest = ; // PresignRequest | 

try {
    final response = api.presignProjectUpload(bookingId, presignRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->presignProjectUpload: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **presignRequest** | [**PresignRequest**](PresignRequest.md)|  | 

### Return type

[**PresignedUpload**](PresignedUpload.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectFileVersions**
> List<ProjectFileVersionView> projectFileVersions(bookingId, fileId)

Historique des versions d'un fichier, de la plus récente à la plus ancienne

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.projectFileVersions(bookingId, fileId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->projectFileVersions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **fileId** | **String**|  | 

### Return type

[**List&lt;ProjectFileVersionView&gt;**](ProjectFileVersionView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **projectFiles**
> List<ProjectFileView> projectFiles(bookingId)

Fichiers du projet avec leur version courante (lien de téléchargement seulement si l'analyse antivirus est saine)

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.projectFiles(bookingId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->projectFiles: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 

### Return type

[**List&lt;ProjectFileView&gt;**](ProjectFileView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reopenFileComment**
> FileCommentView reopenFileComment(bookingId, fileId, versionId, commentId)

Rouvre un commentaire résolu

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String versionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String commentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.reopenFileComment(bookingId, fileId, versionId, commentId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->reopenFileComment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **fileId** | **String**|  | 
 **versionId** | **String**|  | 
 **commentId** | **String**|  | 

### Return type

[**FileCommentView**](FileCommentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resolveFileComment**
> FileCommentView resolveFileComment(bookingId, fileId, versionId, commentId)

Marque un commentaire comme résolu

### Example
```dart
import 'package:yougc_api/api.dart';

final api = YougcApi().getProjectFilesApi();
final String bookingId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String fileId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String versionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String commentId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.resolveFileComment(bookingId, fileId, versionId, commentId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectFilesApi->resolveFileComment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bookingId** | **String**|  | 
 **fileId** | **String**|  | 
 **versionId** | **String**|  | 
 **commentId** | **String**|  | 

### Return type

[**FileCommentView**](FileCommentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

