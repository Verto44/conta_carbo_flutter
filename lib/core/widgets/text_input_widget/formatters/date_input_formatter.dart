import 'package:flutter/services.dart';

class DateInputFormatter extends TextInputFormatter {
  DateInputFormatter({this.separator = '/'});

  final String separator;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.length > 8) return oldValue;
    final digits = newValue.text;
    final formatted = StringBuffer();
    var cursorOffset = newValue.selection.extentOffset;
    for (var index = 0; index < digits.length; index++) {
      if (index == 2 || index == 4) {
        formatted.write(separator);
        if (newValue.selection.extentOffset > index) {
          cursorOffset += separator.length;
        }
      }
      formatted.write(digits[index]);
    }
    return TextEditingValue(
      text: formatted.toString(),
      selection: TextSelection.collapsed(offset: cursorOffset.clamp(0, formatted.length)),
    );
  }
}
