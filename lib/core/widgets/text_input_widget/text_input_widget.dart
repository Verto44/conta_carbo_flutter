import 'package:material_ui/material_ui.dart';

import '../../extensions/context_extensions.dart';
import '../../theme/app_icon_size.dart';
import '../../theme/app_spacing.dart';
import 'input_text_type.dart';

/// Adapted from Meta Treino: external label, filled outlined field,
/// password visibility and date picker, using ContaCarbo's theme.
class TextInputWidget extends StatefulWidget {
  const TextInputWidget({
    super.key,
    required this.label,
    required this.controller,
    this.hintText,
    this.inputTextType = InputTextType.text,
    this.textInputAction = TextInputAction.next,
    this.icon,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.autofillHints,
    this.isRequired = true,
    this.enabled = true,
    this.minPasswordLength = 0,
    this.dateValue,
    this.onDateChanged,
    this.firstDate,
    this.lastDate,
  });

  final String label;
  final TextEditingController controller;
  final String? hintText;
  final InputTextType inputTextType;
  final TextInputAction textInputAction;
  final IconData? icon;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final Iterable<String>? autofillHints;
  final bool isRequired;
  final bool enabled;
  final int minPasswordLength;
  final DateTime? dateValue;
  final ValueChanged<DateTime>? onDateChanged;
  final DateTime? firstDate;
  final DateTime? lastDate;

  @override
  State<TextInputWidget> createState() => _TextInputWidgetState();
}

class _TextInputWidgetState extends State<TextInputWidget> {
  bool _passwordVisible = false;
  bool get _isPassword => widget.inputTextType == InputTextType.password;
  bool get _isDate => widget.inputTextType == InputTextType.date;

  String? _validate(String? value) {
    final text = value ?? '';
    if (widget.isRequired && (_isPassword ? text.isEmpty : text.trim().isEmpty)) {
      return context.loc.form_required;
    }
    if (text.isEmpty) return widget.validator?.call(value);
    if (widget.inputTextType == InputTextType.email && !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(text.trim())) {
      return context.loc.form_invalid_email;
    }
    if (_isPassword && text.length < widget.minPasswordLength) {
      return context.loc.form_password_too_short;
    }
    return widget.validator?.call(value);
  }

  Future<void> _pickDate() async {
    final first = DateUtils.dateOnly(widget.firstDate ?? DateTime(1900));
    final last = DateUtils.dateOnly(widget.lastDate ?? DateTime.now());
    var initial = DateUtils.dateOnly(widget.dateValue ?? last);
    if (initial.isBefore(first)) initial = first;
    if (initial.isAfter(last)) initial = last;
    final picked = await showDatePicker(context: context, initialDate: initial, firstDate: first, lastDate: last);
    if (!mounted || picked == null) return;
    widget.controller.text = MaterialLocalizations.of(context).formatCompactDate(picked);
    widget.onDateChanged?.call(picked);
    widget.onChanged?.call(widget.controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.label, style: context.textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.space8),
        TextFormField(
          controller: widget.controller,
          enabled: widget.enabled,
          validator: _validate,
          onChanged: widget.onChanged,
          onFieldSubmitted: widget.onFieldSubmitted,
          textInputAction: widget.textInputAction,
          autofillHints: widget.autofillHints,
          readOnly: _isDate,
          onTap: _isDate ? _pickDate : null,
          obscureText: _isPassword && !_passwordVisible,
          autocorrect: !_isPassword && widget.inputTextType != InputTextType.email,
          enableSuggestions: !_isPassword && widget.inputTextType != InputTextType.email,
          textCapitalization: widget.inputTextType == InputTextType.name
              ? TextCapitalization.words
              : TextCapitalization.none,
          keyboardType: switch (widget.inputTextType) {
            InputTextType.email => TextInputType.emailAddress,
            InputTextType.name => TextInputType.name,
            InputTextType.password => TextInputType.visiblePassword,
            _ => TextInputType.text,
          },
          style: context.textTheme.bodyMedium,
          decoration: InputDecoration(
            hintText: widget.hintText,
            errorMaxLines: 3,
            prefixIcon: widget.icon == null ? null : Icon(widget.icon, size: AppIconSize.size24),
            suffixIcon: _isPassword
                ? IconButton(
                    tooltip: _passwordVisible ? context.loc.form_hide_password : context.loc.form_show_password,
                    icon: Icon(
                      _passwordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      size: AppIconSize.size24,
                    ),
                    onPressed: () => setState(() => _passwordVisible = !_passwordVisible),
                  )
                : _isDate
                ? IconButton(
                    tooltip: context.loc.form_select_date,
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_month_outlined, size: AppIconSize.size24),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
