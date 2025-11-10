import 'package:get/get.dart';
import 'package:intl/intl.dart';
/// VALIDATION CLASS
class TValidator {
  /// Empty Text Validation
  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required.';
    }

    return null;
  }

  static String? validatePinCode(String? pinCode) {
    if (pinCode == null || pinCode.isEmpty) {
      return 'Pin Code is required.';
    }

    // Check for minimum pinCode length
    if (pinCode.length < 6) {
      return 'Pin Code must be 6 Digits.';
    }

    return null;
  }

  static String? validateAge(String? input) {
    if (input == null || input.isEmpty) {
      return 'Date of Birth is required.';
    }

    try {
      // Parse the input date in the 'dd-MMM-yyyy' format
      final DateFormat format = DateFormat('dd-MMM-yyyy');
      final DateTime dateOfBirth = format.parse(input);

      final DateTime today = DateTime.now();
      final int age =
          today.year - dateOfBirth.year - ((today.month < dateOfBirth.month || (today.month == dateOfBirth.month && today.day < dateOfBirth.day)) ? 1 : 0);

      if (age < 18) {
        return 'dateOfBirthError'.tr;
      }
    } catch (e) {
      return 'Invalid date format. Use dd-MMM-yyyy.';
    }

    return null;
  }

  /// Username Validation
  static String? validateUsername(String? username) {
    if (username == null || username.isEmpty) {
      return 'tTestUsername1'.tr;
    }

    // Define a regular expression pattern for the username.
    const pattern = r"^[a-zA-Zàáâãèéêìíòóôõùúýăđĩũơưạảấầẩẫậắằẳẵặẹẻẽếềểễệỉịọỏốồổỗộớờởỡợụủứừửữựỳỵỷỹý\s]+$";

    // Create a RegExp instance from the pattern.
    final regex = RegExp(pattern);

    // Use the hasMatch method to check if the username matches the pattern.
    bool isValid = regex.hasMatch(username);

    // Check if the username doesn't start or end with an underscore or hyphen.
    if (isValid) {
      isValid = !username.startsWith('_') && !username.startsWith('-') && !username.endsWith('_') && !username.endsWith('-');
    }

    if (!isValid) {
      return 'tTestUsername2'.tr;
    }

    return null;
  }

  /// Email Validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'tTestEmail1'.tr;
    }

    // Regular expression for email validation
    final emailRegExp = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegExp.hasMatch(value)) {
      return 'tTestEmail2'.tr;
    }

    return null;
  }
  static String? validateEmail1(String? value) {
    if (value == null || value.isEmpty) {
      return 'tTestEmail1'.tr;
    }

    return null;
  }

  static String? validatePassword1(String? value) {
    if (value == null || value.isEmpty) {
      return 'tTestPassword1'.tr;
    }

    return null;
  }
  /// Password Validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'tTestPassword1'.tr;
    }

    // Check for minimum password length
    if (value.length < 6) {
      return 'tTestPassword2'.tr;
    }

    // Check for uppercase letters
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'tTestPassword3'.tr;
    }

    // Check for numbers
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'tTestPassword4'.tr;
    }

    // Check for special characters
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'tTestPassword5'.tr;
    }

    return null;
  }

  /// Phone Number Validation
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'tTestPhoneNumber1'.tr;
    }

    final phoneRegExp = RegExp(r'^0\d{9}$');

    if (!phoneRegExp.hasMatch(value)) {
      return 'tTestPhoneNumber2'.tr;
    }

    return null;
  }

  static String? validatePhoneNumberFormat(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    final phoneRegExp = RegExp(r'^\d{10}$');

    if (!phoneRegExp.hasMatch(value)) {
      return 'tTestPhoneNumber1'.tr;
    }

    return null;
  }
}
