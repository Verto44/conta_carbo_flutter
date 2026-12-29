import 'package:material_ui/material_ui.dart';

import '../../../../../core/extensions/context_extensions.dart';

import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/theme/app_icon_size.dart';

import '../../../../../core/utils/text_measurement_helper.dart';
import '../../models/meal_type.dart';
import '../../extensions/meal_type_extensions.dart';
import '../../models/meal_configurations.dart';
import 'meal_card_widget.dart';

class MealGridWidget extends StatelessWidget {
  const MealGridWidget({super.key, required this.mealConfigurations});

  final MealConfigurations mealConfigurations;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - AppSpacing.space12) / 2;
        final textWidth = cardWidth - AppSpacing.space16 * 2;
        final titleHeight = TextMeasurementHelper.maxHeight(
          context: context,
          texts: MealType.values.map((meal) => meal.label(context)),
          style: context.appTypography.bodyStrong,
          maxWidth: textWidth,
        );
        final actionHeight = TextMeasurementHelper.maxHeight(
          context: context,
          texts: [
            context.loc.meal_start_counting,
            context.loc.meal_configure_calculation,
          ],
          style: context.appTypography.action,
          maxWidth: textWidth,
        );

        // Icon, card padding, gaps and a small rounding allowance.
        final cardHeight =
            titleHeight +
            actionHeight +
            AppIconSize.size28 +
            AppSpacing.space16 * 3 +
            AppSpacing.space4 * 2;

        return GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: AppSpacing.space12,
          mainAxisSpacing: AppSpacing.space12,
          childAspectRatio: cardWidth / cardHeight,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            MealCardWidget(
              meal: MealType.breakfast,
              isConfigured: mealConfigurations[MealType.breakfast],
              onTap: () {},
            ),
            MealCardWidget(
              meal: MealType.lunch,
              isConfigured: mealConfigurations[MealType.lunch],
              onTap: () {},
            ),
            MealCardWidget(
              meal: MealType.dinner,
              isConfigured: mealConfigurations[MealType.dinner],
              onTap: () {},
            ),
            MealCardWidget(
              meal: MealType.snack,
              isConfigured: mealConfigurations[MealType.snack],
              onTap: () {},
            ),
          ],
        );
      },
    );
  }
}
