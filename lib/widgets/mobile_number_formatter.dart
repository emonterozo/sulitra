import 'package:flutter/services.dart';

class MobileNumberFormatter extends TextInputFormatter {
  static const _length = 11;

  static String digitsOnly(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    return digits.startsWith('639') ? '0${digits.substring(2)}' : digits;
  }

  static String format(String digits) {
    return [
      digits.substring(0, digits.length.clamp(0, 4)),
      if (digits.length > 4) digits.substring(4, digits.length.clamp(4, 7)),
      if (digits.length > 7) digits.substring(7),
    ].join(' ');
  }

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = digitsOnly(newValue.text);
    final text = format(digits.substring(0, digits.length.clamp(0, _length)));
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
