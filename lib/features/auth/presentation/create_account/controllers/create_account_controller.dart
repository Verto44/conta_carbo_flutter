import '../../../domain/repositories/i_auth_repository.dart';

import '../../../../../core/controllers/async_controller.dart';

import 'package:material_ui/material_ui.dart';

import '../models/gender.dart';

class CreateAccountController extends AsyncController<CreateAccountController> {
  CreateAccountController({required this.repository, super.instanceName});
  final IAuthRepository repository;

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

  void setBirthDate(DateTime? value) {
    _birthDate = value;
    notifyListeners();
  }

  void setGender(Gender? value) {
    _gender = value;
    notifyListeners();
  }

  bool validateCreateAccountForm() => formKey.currentState?.validate() ?? false;

  Future<bool> createAccount() => executeAsyncOperation(
    () => repository.createAccount(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
      birthDate: birthDate!,
      gender: gender!.name,
    ),
    validate: validateCreateAccountForm,
  );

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
