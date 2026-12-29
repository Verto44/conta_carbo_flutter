import '../controllers/login_controller.dart';
import '../ui/pages/login_page.dart';

class LoginDI {
  LoginPage getPage() => LoginPage(controller: LoginController());
}
