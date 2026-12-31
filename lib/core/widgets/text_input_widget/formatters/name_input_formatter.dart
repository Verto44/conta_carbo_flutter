import 'package:flutter/services.dart';

class NameInputFormatter extends TextInputFormatter {
  static const _particles = {'de', 'da', 'do', 'das', 'dos', 'e'};

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (!newValue.composing.isCollapsed) return newValue;
    var isFirstWord = true;
    final formatted = newValue.text.replaceAllMapped(RegExp(r'\S+'), (match) {
      final word = match.group(0)!.toLowerCase();
      final keepLowercase = !isFirstWord && _particles.contains(word);
      isFirstWord = false;
      if (keepLowercase) return word;
      return word.replaceAllMapped(
        RegExp(r'(^|[-’\x27])(\p{L})', unicode: true),
        (part) => '${part.group(1)}${part.group(2)!.toUpperCase()}',
      );
    });
    return newValue.copyWith(
      text: formatted,
      selection: newValue.selection.isValid
          ? TextSelection(
              baseOffset: newValue.selection.baseOffset.clamp(0, formatted.length),
              extentOffset: newValue.selection.extentOffset.clamp(0, formatted.length),
              affinity: newValue.selection.affinity,
              isDirectional: newValue.selection.isDirectional,
            )
          : newValue.selection,
    );
  }
}
