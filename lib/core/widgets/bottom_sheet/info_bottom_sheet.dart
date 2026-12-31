import 'package:material_ui/material_ui.dart';

import '../../extensions/context_extensions.dart';
import '../../theme/app_spacing.dart';
import '../buttons/app_button_widget.dart';

class InfoBottomSheet extends StatelessWidget {
  const InfoBottomSheet({
    super.key,
    required this.title,
    this.subtitle,
    this.primaryButtonText,
    this.secondaryButtonText,
    this.onPrimaryPressed,
    this.onSecondaryPressed,
  });

  final String title;
  final String? subtitle;
  final String? primaryButtonText;
  final String? secondaryButtonText;
  final VoidCallback? onPrimaryPressed;
  final VoidCallback? onSecondaryPressed;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space16,
        AppSpacing.space24,
        AppSpacing.space16,
        AppSpacing.space16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, textAlign: TextAlign.center, style: context.textTheme.titleMedium),
          if (subtitle != null) ...[
            const SizedBox(height: AppSpacing.space8),
            Text(subtitle!, textAlign: TextAlign.center, style: context.appTypography.bodyMuted),
          ],
          const SizedBox(height: AppSpacing.space24),
          AppButtonWidget(
            text: primaryButtonText ?? context.loc.common_ok,
            onPressed: onPrimaryPressed ?? () => Navigator.of(context).pop(),
          ),
          if (secondaryButtonText != null) ...[
            const SizedBox(height: AppSpacing.space8),
            AppButtonWidget(
              text: secondaryButtonText!,
              type: AppButtonType.outlined,
              onPressed: onSecondaryPressed ?? () => Navigator.of(context).pop(),
            ),
          ],
        ],
      ),
    ),
  );
}
