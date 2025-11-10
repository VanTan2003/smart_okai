import 'package:get/get.dart';

class TFirebaseAuthException implements Exception {
  final String code;

  TFirebaseAuthException(this.code);

  String get message {
    return _getTranslationKey(code).tr;
  }

  /// Phương thức private để lấy translation key từ mã lỗi.
  String _getTranslationKey(String code) {
    switch (code) {
      case 'too-many-requests':
        return 'tErrorTooManyRequests';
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
      case 'email-already-exists':
        return 'tErrorEmailAlreadyExists';
      case 'provider-already-linked':
        return 'tErrorProviderAlreadyLinked';
      case 'requires-recent-login':
        return 'tErrorRequiresRecentLogin';
      case 'credential-already-in-use':
        return 'tErrorCredentialAlreadyInUse';
      case 'user-mismatch':
        return 'tErrorUserMismatch';
      case 'account-exists-with-different-credential':
        return 'tErrorAccountExistsWithDifferentCredential';
      case 'operation-not-allowed':
        return 'tErrorOperationNotAllowed';
      case 'expired-action-code':
        return 'tErrorExpiredActionCode';
      case 'invalid-action-code':
        return 'tErrorInvalidActionCode';
      case 'missing-action-code':
        return 'tErrorMissingActionCode';
      case 'user-token-expired':
        return 'tErrorUserTokenExpired';
      case 'invalid-credential':
        return 'tErrorInvalidCredential';
      case 'user-token-revoked':
        return 'tErrorUserTokenRevoked';
      case 'invalid-message-payload':
        return 'tErrorInvalidMessagePayload';
      case 'invalid-sender':
        return 'tErrorInvalidSender';
      case 'invalid-recipient-email':
        return 'tErrorInvalidRecipientEmail';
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
      case 'invalid-app-credential':
        return 'tErrorInvalidAppCredential';
      case 'session-cookie-expired':
        return 'tErrorSessionCookieExpired';
      case 'uid-already-exists':
        return 'tErrorUidAlreadyExists';
      case 'invalid-cordova-configuration':
        return 'tErrorInvalidCordovaConfiguration';
      case 'app-deleted':
        return 'tErrorAppDeleted';
      case 'user-token-mismatch':
        return 'tErrorUserTokenMismatch';
      case 'web-storage-unsupported':
        return 'tErrorWebStorageUnsupported';
      case 'app-not-authorized':
        return 'tErrorAppNotAuthorized';
      case 'keychain-error':
        return 'tErrorKeychainError';
      case 'internal-error':
        return 'tErrorInternalError';
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'tErrorInvalidLoginCredentials';
      default:
        return 'tErrorUnexpected';
    }
  }
}