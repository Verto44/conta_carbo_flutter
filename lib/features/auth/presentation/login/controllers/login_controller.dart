import '../../../domain/repositories/i_auth_repository.dart';

import '../../../../../core/controllers/async_controller.dart';

import 'package:material_ui/material_ui.dart';

class LoginController extends AsyncController<LoginController> {
  LoginController({required this.repository, super.instanceName});
  final IAuthRepository repository;

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool validateLoginForm() => formKey.currentState?.validate() ?? false;

  Future<bool> login() => executeAsyncOperation(
    () => repository.login(email: emailController.text, password: passwordController.text),
    validate: validateLoginForm,
  );

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
