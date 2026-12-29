import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_spacing.dart';

import 'package:conta_carbo/gen/assets.gen.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/widgets/base_page_widget.dart';
import '../../controllers/home_controller.dart';
import '../widgets/meal_grid_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.controller});
  final HomeController controller;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void dispose() {
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: widget.controller,
    builder: (context, _) {
      final state = widget.controller.state;
      return BasePageWidget(
        title: context.loc.app_name,
        automaticallyImplyLeading: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Assets.images.homeMealIllustration.image(
                height: context.isLargeText ? 88 : 112,
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
            const SizedBox(height: AppSpacing.space24),
            Text(
              state.firstName.isEmpty
                  ? context.loc.home_greeting
                  : context.loc.home_greeting_with_name(state.firstName),
              style: context.appTypography.bodyMuted,
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.space8,
                bottom: AppSpacing.space24,
              ),
              child: Text(
                context.loc.home_choose_meal,
                style: context.textTheme.headlineSmall,
              ),
            ),
            MealGridWidget(mealConfigurations: state.mealConfigurations),
          ],
        ),
      );
    },
  );
}
