import 'package:get/get.dart';

class TFirebaseException implements Exception {
  final String code;

  TFirebaseException(this.code);

  String get message {
    return _getTranslationKey(code).tr;
  }
  String _getTranslationKey(String code) {
    switch (code) {
      case 'unknown':
        return 'tErrorFirebaseUnknown';
      case 'invalid-custom-token':
        return 'tErrorInvalidCustomToken';
      case 'custom-token-mismatch':
        return 'tErrorCustomTokenMismatch';
      case 'user-disabled':
        return 'tErrorUserDisabled';
      case 'user-not-found':
        return 'tErrorUserNotFound';
      case 'invalid-email':
        return 'tErrorInvalidEmail';
      case 'email-already-in-use':
        return 'tErrorEmailAlreadyInUse';
      case 'wrong-password':
        return 'tErrorWrongPassword';
      case 'weak-password':
        return 'tErrorWeakPassword';
      case 'provider-already-linked':
        return 'tErrorProviderAlreadyLinked';
      case 'operation-not-allowed':
        return 'tErrorOperationNotAllowed';
      case 'invalid-credential':
        return 'tErrorInvalidCredential';
      case 'invalid-verification-code':
        return 'tErrorInvalidVerificationCode';
      case 'invalid-verification-id':
        return 'tErrorInvalidVerificationId';
      case 'captcha-check-failed':
        return 'tErrorCaptchaCheckFailed';
      case 'app-not-authorized':
        return 'tErrorAppNotAuthorized';
      case 'keychain-error':
        return 'tErrorKeychainError';
      case 'internal-error':
        return 'tErrorInternalError';
      case 'invalid-app-credential':
        return 'tErrorInvalidAppCredential';
      case 'user-mismatch':
        return 'tErrorUserMismatch';
      case 'requires-recent-login':
        return 'tErrorRequiresRecentLogin';
      case 'quota-exceeded':
        return 'tErrorQuotaExceeded';
      case 'account-exists-with-different-credential':
        return 'tErrorAccountExistsWithDifferentCredential';
      case 'missing-iframe-start':
        return 'tErrorMissingIframeStart';
      case 'missing-iframe-end':
        return 'tErrorMissingIframeEnd';
      case 'missing-iframe-dashboard':
        return 'tErrorMissingIframeDashboard';
      case 'auth-domain-config-required':
        return 'tErrorAuthDomainConfigRequired';
      case 'missing-app-credential':
        return 'tErrorMissingAppCredential';
      case 'session-cookie-expired':
        return 'tErrorSessionCookieExpired';
      case 'uid-already-exists':
        return 'tErrorUidAlreadyExists';
      case 'web-storage-unsupported':
        return 'tErrorWebStorageUnsupported';
      case 'app-deleted':
        return 'tErrorAppDeleted';
      case 'user-token-mismatch':
        return 'tErrorUserTokenMismatch';
      case 'invalid-message-payload':
        return 'tErrorInvalidMessagePayload';
      case 'invalid-sender':
        return 'tErrorInvalidSender';
      case 'invalid-recipient-email':
        return 'tErrorInvalidRecipientEmail';
      case 'missing-action-code':
        return 'tErrorMissingActionCode';
      case 'user-token-expired':
        return 'tErrorUserTokenExpired';
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'tErrorInvalidLoginCredentials';
      case 'expired-action-code':
        return 'tErrorExpiredActionCode';
      case 'invalid-action-code':
        return 'tErrorInvalidActionCode';
      case 'credential-already-in-use':
        return 'tErrorCredentialAlreadyInUse';
      default:
        return 'tErrorFirebaseUnexpected';
    }
  }
}