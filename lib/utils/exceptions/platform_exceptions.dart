import 'package:get/get.dart';

class TPlatformException implements Exception {
  final String code;

  TPlatformException(this.code);

  String get message {
    return _getTranslationKey(code).tr;
  }

  String _getTranslationKey(String code) {
    switch (code) {
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'tPlatformErrorInvalidLoginCredentials';
      case 'too-many-requests':
        return 'tErrorTooManyRequests';
      case 'invalid-argument':
        return 'tPlatformErrorInvalidArgument';
      case 'invalid-password':
        return 'tPlatformErrorInvalidPassword';
      case 'invalid-phone-number':
        return 'tPlatformErrorInvalidPhoneNumber';
      case 'operation-not-allowed':
        return 'tPlatformErrorOperationNotAllowed';
      case 'session-cookie-expired':
        return 'tErrorSessionCookieExpired';
      case 'uid-already-exists':
        return 'tErrorUidAlreadyExists';
      case 'sign_in_failed':
        return 'tPlatformErrorSignInFailed';
      case 'network-request-failed':
        return 'tErrorNetworkRequestFailed';
      case 'internal-error':
        return 'tErrorInternalError';
      case 'invalid-verification-code':
        return 'tErrorInvalidVerificationCode';
      case 'invalid-verification-id':
        return 'tErrorInvalidVerificationId';
      case 'quota-exceeded':
        return 'tErrorQuotaExceeded';
      default:
        return 'tPlatformErrorUnexpected';
    }
  }
}