import 'package:material_ui/material_ui.dart';

import '../../extensions/context_extensions.dart';
import '../../theme/app_radius.dart';
import '../../theme/app_spacing.dart';

enum AppButtonType { filled, outlined }

class AppButtonWidget extends StatelessWidget {
  const AppButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = AppButtonType.filled,
  });

  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;

  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(0, 56)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(
          horizontal: AppSpacing.space16,
          vertical: AppSpacing.space16,
        ),
      ),
      textStyle: WidgetStatePropertyAll(context.textTheme.labelLarge),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.radius12),
        ),
      ),
    );
    final label = Text(text, textAlign: TextAlign.center);
    return SizedBox(
      width: double.infinity,
      child: type == AppButtonType.filled
          ? FilledButton(style: style, onPressed: onPressed, child: label)
          : OutlinedButton(style: style, onPressed: onPressed, child: label),
    );
  }
}
