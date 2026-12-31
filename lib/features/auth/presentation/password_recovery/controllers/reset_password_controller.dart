import '../../../domain/repositories/i_auth_repository.dart';

import '../../../../../core/controllers/async_controller.dart';

import 'package:material_ui/material_ui.dart';

class ResetPasswordController extends AsyncController<ResetPasswordController> {
  ResetPasswordController({required this.repository, super.instanceName, String email = ''}) {
    emailController.text = email;
  }

  final IAuthRepository repository;

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  bool validatePasswordRecoveryForm() => formKey.currentState?.validate() ?? false;

  Future<bool> resetPassword() => executeAsyncOperation(
    () => repository.resetPassword(emailController.text),
    validate: validatePasswordRecoveryForm,
  );

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
