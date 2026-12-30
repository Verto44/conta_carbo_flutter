import 'package:material_ui/material_ui.dart';

class ResetPasswordController {
  ResetPasswordController({String email = ''}) {
    emailController.text = email;
  }

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  // UI validation only. No recovery email is sent.
  bool validatePasswordRecoveryForm() =>
      formKey.currentState?.validate() ?? false;

  void dispose() => emailController.dispose();
}
