import 'package:flutter/foundation.dart';

import '../models/home_ui_state.dart';
import '../models/meal_type.dart';

class HomeController extends ChangeNotifier {
  HomeUiState _state = HomeUiState();
  HomeUiState get state => _state;

  void updateMealConfiguration(MealType meal, {required bool isConfigured}) {
    updateState(
      HomeUiState(
        name: _state.name,
        mealConfigurations: {..._state.mealConfigurations, meal: isConfigured},
      ),
    );
  }

  void updateState(HomeUiState state) {
    _state = state;
    notifyListeners();
  }
}
