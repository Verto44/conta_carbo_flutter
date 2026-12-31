import 'package:material_ui/material_ui.dart';

Future<T?> callBottomSheet<T>(BuildContext context, Widget child) =>
    showModalBottomSheet<T>(context: context, isScrollControlled: true, showDragHandle: true, builder: (_) => child);
