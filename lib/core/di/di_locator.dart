import 'i_di_container.dart';
import 'impl/get_it_container.dart';

abstract final class DiLocator {
  static final IDiContainer container = GetItContainer();
}
