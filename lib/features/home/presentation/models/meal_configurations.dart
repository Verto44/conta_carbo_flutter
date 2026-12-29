import 'dart:collection';

import 'meal_type.dart';

class MealConfigurations extends MapView<MealType, bool> {
  MealConfigurations([Map<MealType, bool> configurations = const {}])
    : super(Map<MealType, bool>.unmodifiable(configurations));

  @override
  bool operator [](Object? key) => super[key] ?? false;
}
