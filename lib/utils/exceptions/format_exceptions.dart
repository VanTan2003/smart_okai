import 'package:get/get.dart';

class TFormatException implements Exception {
  final String message;

  const TFormatException([this.message = 'tFormatErrorUnexpected']);

  factory TFormatException.fromCode(String code) {
    return TFormatException(_getTranslationKey(code));
  }


  String get formattedMessage => message.tr;

  static String _getTranslationKey(String code) {
    switch (code) {
      case 'invalid-email-format':
        return 'tFormatErrorInvalidEmail';
      case 'invalid-phone-number-format':
        return 'tFormatErrorInvalidPhoneNumber';
      case 'invalid-date-format':
        return 'tFormatErrorInvalidDate';
      case 'invalid-url-format':
        return 'tFormatErrorInvalidUrl';
      case 'invalid-credit-card-format':
        return 'tFormatErrorInvalidCreditCard';
      case 'invalid-numeric-format':
        return 'tFormatErrorInvalidNumeric';
      default:
        return 'tFormatErrorUnexpected';
    }
  }
}