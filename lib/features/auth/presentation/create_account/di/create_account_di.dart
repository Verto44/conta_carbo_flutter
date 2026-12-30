import '../controllers/create_account_controller.dart';
import '../ui/pages/create_account_page.dart';

class CreateAccountDI {
  CreateAccountPage getPage() =>
      CreateAccountPage(controller: CreateAccountController());
}
