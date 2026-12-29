import 'meal_type.dart';
import 'meal_configurations.dart';

class HomeUiState {
  HomeUiState({
    this.name = '',
    Map<MealType, bool> mealConfigurations = const {},
  }) : mealConfigurations = MealConfigurations(mealConfigurations);

  final String name;
  final MealConfigurations mealConfigurations;

  bool isConfigured(MealType meal) => mealConfigurations[meal];

  String get firstName => name.trim().split(RegExp(r"\s+")).first;
}
