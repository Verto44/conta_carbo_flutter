import 'page_dependency.dart';

class AppPage {
  const AppPage({required this.route, required this.createDependency});

  final String route;
  final PageDependency Function() createDependency;
}
