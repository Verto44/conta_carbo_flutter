import 'package:material_ui/material_ui.dart';
import 'package:conta_carbo/gen/assets.gen.dart';
import 'package:conta_carbo/core/extensions/context_extensions.dart';
import 'package:conta_carbo/core/theme/app_spacing.dart';
import 'package:conta_carbo/core/theme/app_radius.dart';

class AuthFormWidget extends StatelessWidget {
  const AuthFormWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.showBrand = false,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final bool showBrand;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (showBrand) ...[
        Center(
          child: Assets.images.homeMealIllustration.image(
            height: context.isLargeText ? 88 : 112,
            fit: BoxFit.contain,
            excludeFromSemantics: true,
          ),
        ),
        const SizedBox(height: AppSpacing.space8),
        Text(
          context.loc.app_name,
          textAlign: TextAlign.center,
          style: context.textTheme.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.space32),
      ],
      Container(
        padding: const EdgeInsets.all(AppSpacing.space24),
        decoration: BoxDecoration(
          color: context.appColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.radius24),
          border: Border.all(color: context.appColors.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textTheme.headlineSmall,
            ),
            const SizedBox(height: AppSpacing.space8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: context.appTypography.bodyMuted,
            ),
            const SizedBox(height: AppSpacing.space24),
            child,
          ],
        ),
      ),
    ],
  );
}
