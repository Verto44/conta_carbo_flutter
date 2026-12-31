import 'package:material_ui/material_ui.dart';

abstract class PageDependency {
  static int _nextInstanceId = 0;

  Object? routeArguments;

  void init();
  StatefulWidget getPage();

  String getInstanceName() => 'con_${_nextInstanceId++}';
}
