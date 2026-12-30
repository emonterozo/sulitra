abstract final class Validators {
  static const minPasswordLength = 8;

  static final _email = RegExp(r'^[^@\s]+@[^@\s.]+(\.[^@\s.]+)+$');
  static final _mobile = RegExp(r'^09\d{9}$');

  static bool isEmail(String value) => _email.hasMatch(value.trim());

  static bool isMobile(String value) => _mobile.hasMatch(value);

  static bool isPassword(String value) => value.length >= minPasswordLength;
}

String digitsOnly(String value) {
  final digits = value.replaceAll(RegExp(r'\D'), '');
  return digits.startsWith('639') ? '0${digits.substring(2)}' : digits;
}

String formatMobile(String digits) {
  return [
    digits.substring(0, digits.length.clamp(0, 4)),
    if (digits.length > 4) digits.substring(4, digits.length.clamp(4, 7)),
    if (digits.length > 7) digits.substring(7),
  ].join(' ');
}
