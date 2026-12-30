import '../controllers/reset_password_controller.dart';
import '../ui/pages/reset_password_page.dart';

class ResetPasswordDI {
  ResetPasswordPage getPage({String email = ''}) =>
      ResetPasswordPage(controller: ResetPasswordController(email: email));
}
