import 'package:material_ui/material_ui.dart';

import '../models/gender.dart';

class CreateAccountController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final birthDateController = TextEditingController();
  final passwordController = TextEditingController();
  final repeatPasswordController = TextEditingController();

  DateTime? _birthDate;
  DateTime? get birthDate => _birthDate;
  Gender? _gender;
  Gender? get gender => _gender;

  void setBirthDate(DateTime value) {
    _birthDate = value;
    notifyListeners();
  }

  void setGender(Gender? value) {
    _gender = value;
    notifyListeners();
  }

  // UI validation only. No account is created or persisted in this step.
  bool validateCreateAccountForm() => formKey.currentState?.validate() ?? false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    birthDateController.dispose();
    passwordController.dispose();
    repeatPasswordController.dispose();
    super.dispose();
  }
}
