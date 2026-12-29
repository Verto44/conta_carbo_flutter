import 'package:material_ui/material_ui.dart';

import '../../../../../core/extensions/context_extensions.dart';

import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/theme/app_icon_size.dart';
import '../../../../../core/theme/app_radius.dart';

import '../../models/meal_type.dart';
import '../../extensions/meal_type_extensions.dart';

class MealCardWidget extends StatelessWidget {
  const MealCardWidget({
    super.key,
    required this.meal,
    required this.isConfigured,
    required this.onTap,
  });
  final MealType meal;
  final bool isConfigured;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.appColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.radius20),
        side: BorderSide(color: context.appColors.outline, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                switch (meal) {
                  MealType.breakfast => Icons.coffee_outlined,
                  MealType.lunch => Icons.restaurant_outlined,
                  MealType.dinner => Icons.dinner_dining_outlined,
                  MealType.snack => Icons.bakery_dining_outlined,
                },
                size: AppIconSize.size28,
                color: isConfigured
                    ? context.appColors.primary
                    : context.appColors.onSurfaceVariant,
              ),
              const SizedBox(height: AppSpacing.space16),
              Text(
                meal.label(context),
                textAlign: TextAlign.start,
                style: context.appTypography.bodyStrong,
              ),
              const SizedBox(height: AppSpacing.space4),
              Text(
                isConfigured
                    ? context.loc.meal_start_counting
                    : context.loc.meal_configure_calculation,
                textAlign: TextAlign.start,
                style: isConfigured
                    ? context.appTypography.action
                    : context.appTypography.actionMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
