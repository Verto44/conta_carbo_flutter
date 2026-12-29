import '../controllers/home_controller.dart';
import '../ui/pages/home_page.dart';

class HomeDI {
  HomePage getPage() => HomePage(controller: HomeController());
}
