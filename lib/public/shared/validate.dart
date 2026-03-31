import 'messages.dart';

class Validate {
  // Validate if a field is not null or empty.
  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  // Phone number validator: check length and numeric format.
  static bool phone({required String? phone, int? min = 11, int? max = 11}) {
    if (!isNotEmpty(phone)) return false;
    // final phoneRegex = RegExp(r'^\d{"'$min','$max'"}$'); // Allows 10-15 digit numbers
    final phoneRegex = RegExp('^\\d{$min,$max}\$');
    // Allows min-max digit numbers
    return phoneRegex.hasMatch(phone!);
  }

  // Email validator: checks basic email format.
  static bool email(String? email) {
    if (!isNotEmpty(email)) return false;
    final emailRegex = RegExp(r'^[\w.-]+@[a-zA-Z\d.-]+\.[a-zA-Z]{2,4}$');
    return emailRegex.hasMatch(email!);
  }

  // Email validator: checks basic email format.
  static String password(String? pass) {
    if (!isNotEmpty(pass) || pass!.length < 8) return '';
    return Messages.passValidate;
  }

  /// Name validator: checks for length between 1-50 chars.
  static bool name(String? name, {int min = 1, int max = 50}) {
    if (!isNotEmpty(name)) return false;
    final length = name?.length ?? 0;
    return length >= min && length <= max;
    // final nameRegex =
    //     RegExp(r'^[a-zA-Z\s]{2,50}$'); // Allows spaces and 2-50 chars
    // return nameRegex.hasMatch(name!);
  }

  // Dropdown validator: checks if a dropdown value is selected.
  static bool dropdown(String? selectedValue) {
    return isNotEmpty(selectedValue);
  }

  // Price validator: checks if value is a positive number with up to two decimals.
  static bool price(String? price) {
    if (!isNotEmpty(price)) return false;
    final priceRegex = RegExp(
      r'^\d+(\.\d{1,2})?$',
    ); // Matches numbers with up to 2 decimals
    return priceRegex.hasMatch(price!) && double.parse(price) > 0;
  }

  // Receipt number validator: checks length and numeric format, similar to phone.
  //   static bool receiptValidator(String? receipt) {
  //     return phoneValidator(receipt);
  //   }

  // Postal code validator: checks length and format, allowing numeric or alphanumeric codes.
  static bool postalCode(String? postalCode) {
    if (!isNotEmpty(postalCode)) return false;
    final postalCodeRegex = RegExp(
      r'^[a-zA-Z0-9]{5,10}$',
    ); // 5-10 alphanumeric chars
    return postalCodeRegex.hasMatch(postalCode!);
  }

  // Address line validator: checks length.
  static bool address(String? address) {
    return isNotEmpty(address) && address!.length >= 5 && address.length <= 100;
  }

  // URL validator: checks format of a URL.
  static bool url(String? url) {
    if (!isNotEmpty(url)) return false;
    final urlRegex = RegExp(r'^(http|https)://[^\s$.?#].\S*$');
    return urlRegex.hasMatch(url!);
  }

  // Generic length validator for custom length requirements.
  static bool lengthValidator(String? value, {int? minLength, int? maxLength}) {
    if (!isNotEmpty(value)) return false;
    final length = value!.length;
    if (minLength != null && length < minLength) return false;
    if (maxLength != null && length > maxLength) return false;
    return true;
  }

  // Dropdown validator: checks if a dropdown value is selected.
  static bool dropdownValidator(String? selectedValue) {
    return isNotEmpty(selectedValue);
  }

  static String? textForm(String? selectedValue, {String? message}) {
    return isNotEmpty(selectedValue) ? null : message ?? Messages.missingData;
  }

  // Email validator: checks basic email format.
  static bool emailValidator(String? email) {
    if (!isNotEmpty(email)) return false;
    final emailRegex = RegExp(r'^[\w.-]+@[a-zA-Z\d.-]+\.[a-zA-Z]{2,4}$');
    return emailRegex.hasMatch(email!);
  }

  static String? passValidate(String password) {
    return isNotEmpty(password) && password.length >= 6
        ? null
        : Messages.passValidate;
  }

  // Phone number validator: check length and numeric format.
  static bool phoneValidator({
    required String? phone,
    int? min = 11,
    int? max = 11,
  }) {
    if (!isNotEmpty(phone)) return false;
    // final phoneRegex = RegExp(r'^\d{"'$min','$max'"}$'); // Allows 10-15 digit numbers
    final phoneRegex = RegExp('^\\d{$min,$max}\$');
    // Allows min-max digit numbers

    return phoneRegex.hasMatch(phone!);
  }

  // URL validator: checks format of a URL.
  static bool urlValidator(String? url) {
    if (!isNotEmpty(url)) return false;
    final urlRegex = RegExp(r'^(http|https)://[^\s$.?#].\S*$');
    return urlRegex.hasMatch(url!);
  }
}
