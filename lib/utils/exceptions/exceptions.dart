import 'package:get/get.dart';

class TExceptions implements Exception {
  final String message;

  const TExceptions([this.message = 'tErrorUnexpected']);

  factory TExceptions.fromCode(String code) {
    return TExceptions(_getTranslationKey(code));
  }

  String get formattedMessage => message.tr;

  static String _getTranslationKey(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'tErrorEmailAlreadyInUse';
      case 'invalid-email':
        return 'tErrorInvalidEmail';
      case 'weak-password':
        return 'tErrorWeakPassword';
      case 'user-disabled':
        return 'tErrorUserDisabled';
      case 'user-not-found':
        return 'tErrorUserNotFound';
      case 'wrong-password':
        return 'tErrorWrongPassword';
      case 'invalid-verification-code':
        return 'tErrorInvalidVerificationCode';
      case 'invalid-verification-id':
        return 'tErrorInvalidVerificationId';
      case 'quota-exceeded':
        return 'tErrorQuotaExceeded';
      case 'uid-already-exists':
        return 'tErrorUidAlreadyExists';
      case 'session-cookie-expired':
        return 'tErrorSessionCookieExpired';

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
      case 'sign_in_failed':
        return 'tPlatformErrorSignInFailed';
      case 'network-request-failed':
        return 'tErrorNetworkRequestFailed';
      case 'internal-error':
        return 'tErrorInternalError';
      default:
        return 'tErrorUnexpected';
    }
  }
}