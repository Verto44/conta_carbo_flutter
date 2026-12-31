import '../../../../core/controllers/base_controller.dart';

import '../models/home_ui_state.dart';
import '../models/meal_type.dart';

class HomeController extends BaseController<HomeController> {
  HomeController({String name = '', super.instanceName}) : _state = HomeUiState(name: name);

  HomeUiState _state;
  HomeUiState get state => _state;

  void updateMealConfiguration(MealType meal, {required bool isConfigured}) {
    updateState(HomeUiState(name: _state.name, mealConfigurations: {..._state.mealConfigurations, meal: isConfigured}));
  }

  void updateState(HomeUiState state) {
    _state = state;
    notifyListeners();
  }
}
