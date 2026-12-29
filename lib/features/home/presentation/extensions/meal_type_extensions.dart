import 'package:flutter/widgets.dart';
import 'package:conta_carbo/core/extensions/context_extensions.dart';

import '../models/meal_type.dart';

extension MealTypeX on MealType {
  String label(BuildContext context) => switch (this) {
    MealType.breakfast => context.loc.meal_breakfast,
    MealType.lunch => context.loc.meal_lunch,
    MealType.dinner => context.loc.meal_dinner,
    MealType.snack => context.loc.meal_snack,
  };
}
